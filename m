From: "krishnans2006" <krishnans2006@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python313Packages.torchWithRocm / rocmPackages.miopen: ROCm training fails with MIOpen SQLite schema mismatch ("table config has no column named mode")
Date: Tue, 07 Apr 2026 18:09:09 +0000
Message-ID: <498893.c4201213557@nixpkgs.nixlore.dev>
In-Reply-To: <498893@nixpkgs.nixlore.dev>
References: <498893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498893#issuecomment-4201213557
X-GitHub-Login: krishnans2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My fix was a bit more involved. I needed to add 4 columns to a table in `batchnorm_gfx1030_16_1.1.0.udb`/`gfx1030_36.db`: `mode`, `resultsave`, `resultrunning`, and `useSaved`. Since this needs to be done on the system db (which is read-only), it needs to be copied to a local directory, and the `MIOPEN_SYSTEM_DB_PATH` environment variable needs to be set. There might be a simpler solution, but this one worked for me (at least temporarily until this gets fixed).

AI wrote me a shell script for it, I'll send it here in case it helps anyone:
```sh
#!/usr/bin/env bash
set -euo pipefail

MIOPEN_DIR="${HOME}/.config/miopen"
SYSTEM_DB_OVERRIDE_DIR="${MIOPEN_DIR}/systemdb"
USER_BATCHNORM_DB="${MIOPEN_DIR}/batchnorm_gfx1030_16_1.1.0.udb"
SYSTEM_DB_NAME="${SYSTEM_DB_NAME:-gfx1030_36.db}"
SYSTEM_DB_SRC="${SYSTEM_DB_SRC:-}"
SYSTEM_DB_DST="${SYSTEM_DB_OVERRIDE_DIR}/${SYSTEM_DB_NAME}"
MIOPEN_SYSTEM_DB_PATH_VALUE="${SYSTEM_DB_OVERRIDE_DIR}"

if command -v sqlite3 >/dev/null 2>&1; then
    SQL_CMD=(sqlite3)
elif command -v , >/dev/null 2>&1; then
    SQL_CMD=(, sqlite3)
else
    echo "Error: sqlite3 not found. Use your preferred package manager to install it." >&2
    exit 1
fi

find_system_db_src() {
    if [[ -n "${SYSTEM_DB_SRC}" ]]; then
        echo "${SYSTEM_DB_SRC}"
        return
    fi

    local candidate
    candidate="$(find /nix/store -path "*/share/miopen/db/${SYSTEM_DB_NAME}" -print 2>/dev/null | head -n 1 || true)"
    if [[ -n "${candidate}" ]]; then
        echo "${candidate}"
        return
    fi

    echo ""
}

has_column() {
    local db="$1"
    local table="$2"
    local column="$3"
    "${SQL_CMD[@]}" "$db" "PRAGMA table_info(${table});" | awk -F'|' -v col="$column" '$2==col{found=1} END{exit found?0:1}'
}

add_column_if_missing() {
    local db="$1"
    local table="$2"
    local column="$3"
    local ddl="$4"

    if has_column "$db" "$table" "$column"; then
        echo "[skip] ${db}: ${table}.${column} already exists"
    else
        echo "[add ] ${db}: adding ${table}.${column}"
        "${SQL_CMD[@]}" "$db" "ALTER TABLE ${table} ADD COLUMN ${ddl};"
    fi
}

patch_config_schema() {
    local db="$1"
    if [[ ! -f "$db" ]]; then
        echo "[skip] DB not found: $db"
        return
    fi

    add_column_if_missing "$db" config mode "mode TEXT NOT NULL DEFAULT '1'"
    add_column_if_missing "$db" config resultsave "resultsave INT NOT NULL DEFAULT 0"
    add_column_if_missing "$db" config resultrunning "resultrunning INT NOT NULL DEFAULT 0"
    add_column_if_missing "$db" config useSaved "useSaved INT NOT NULL DEFAULT 0"

    echo "[check] integrity: $db"
    "${SQL_CMD[@]}" "$db" "PRAGMA integrity_check;"
}

echo "[info] Using sqlite command: ${SQL_CMD[*]}"
mkdir -p "${SYSTEM_DB_OVERRIDE_DIR}"

SYSTEM_DB_SRC_RESOLVED="$(find_system_db_src)"
if [[ -z "${SYSTEM_DB_SRC_RESOLVED}" ]]; then
    echo "[warn] Could not auto-find system DB ${SYSTEM_DB_NAME} under /nix/store"
    echo "       Set SYSTEM_DB_SRC=/path/to/${SYSTEM_DB_NAME} and rerun."
else
    cp -f "${SYSTEM_DB_SRC_RESOLVED}" "${SYSTEM_DB_DST}"
    chmod u+w "${SYSTEM_DB_DST}"
    echo "[ok  ] Copied system DB to ${SYSTEM_DB_DST}"
    patch_config_schema "${SYSTEM_DB_DST}"
fi

patch_config_schema "${USER_BATCHNORM_DB}"

echo
cat <<EOF
Done.

Run with:
  MIOPEN_SYSTEM_DB_PATH=${MIOPEN_SYSTEM_DB_PATH_VALUE}
EOF
```
