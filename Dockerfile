FROM ghcr.io/paperless-ngx/paperless-ngx:latest

USER root
RUN apt-get update \
 && apt-get install -y --no-install-recommends tesseract-ocr-swe \
 && rm -rf /var/lib/apt/lists/*

USER paperless
