FROM ghcr.io/astral-sh/uv:0.13.12-trixie-slim

RUN /usr/sbin/useradd --create-home --shell /bin/bash --user-group python
USER python

WORKDIR /app
COPY --chown=python:python .python-version pyproject.toml uv.lock ./
RUN uv sync --frozen

ENV APP_VERSION="2022.1" \
    AWS_ACCESS_KEY_ID="" \
    AWS_SECRET_ACCESS_KEY="" \
    DRY_RUN="True" \
    IP_LIST_FORMAT="plain" \
    IP_LIST_SOURCE="" \
    LOG_FORMAT="%(levelname)s [%(name)s] %(message)s" \
    LOG_LEVEL="INFO" \
    OTHER_LOG_LEVELS="" \
    PATH="/app/.venv/bin:${PATH}" \
    PYTHONUNBUFFERED="1" \
    SECURITY_GROUP_IDS="" \
    TZ="Etc/UTC"

ENTRYPOINT ["uv", "run", "--no-sync", "sync-security-groups.py"]

LABEL org.opencontainers.image.authors="William Jackson <william@subtlecoolness.com>" \
      org.opencontainers.image.source="https://github.com/williamjacksn/sync-security-groups" \
      org.opencontainers.image.version="${APP_VERSION}"

COPY --chown=python:python sync-security-groups.py ./
