FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PYTHONUTF8=1 \
    ONDA_DATA_DIR=/data \
    ONDA_QUIET=1 \
    PORT=8080

WORKDIR /app

RUN pip install --no-cache-dir "Pillow>=10.0,<13"

COPY onda-app.tar.gz /tmp/onda-app.tar.gz
RUN tar -xzf /tmp/onda-app.tar.gz -C /app \
    && rm /tmp/onda-app.tar.gz \
    && mkdir -p /data/uploads /data/tmp

VOLUME ["/data"]
EXPOSE 8080

HEALTHCHECK --interval=30s --timeout=5s --start-period=12s --retries=3 \
  CMD python -c "import os,urllib.request; urllib.request.urlopen('http://127.0.0.1:'+os.environ.get('PORT','8080')+'/api/health', timeout=3)"

CMD ["sh", "-c", "python server.py --host 0.0.0.0 --port ${PORT:-8080}"]
