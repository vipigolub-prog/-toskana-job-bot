FROM python:3.12-slim

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1

WORKDIR /app
COPY Toscana_Job_Bot.zip /tmp/Toscana_Job_Bot.zip
RUN python -c "import zipfile; zipfile.ZipFile('/tmp/Toscana_Job_Bot.zip').extractall('/app')" \
    && pip install --no-cache-dir -r /app/toscana_job_bot/requirements.txt \
    && mkdir -p /app/data \
    && rm /tmp/Toscana_Job_Bot.zip

WORKDIR /app/toscana_job_bot
CMD ["python", "-m", "bot.main"]

