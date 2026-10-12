From: "archandanime" <archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/vaultwarden: handle backup errors and empty attachment globs
Date: Mon, 12 Oct 2026 06:00:59 +0000
Message-ID: <573075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573075
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently in `nixos/modules/services/security/vaultwarden/backup.sh`, there are a few issues:

1. **Silent database backup failure:** `backup.sh` does not check the exit code of `sqlite3 .backup`. If sqlite3 fails (e.g., database locked, corrupted DB, or out of disk space), the script ignores the error and continues copying other files. If `cp` succeeds, the whole script exits with `0`, making systemd report that the backup was successful even though the password database was never backed up.

2. **Crash on vaults without attachments or extra files:** `shopt -s extglob` is enabled, but `nullglob` is not. On a minimal vault where only `db.sqlite3` exists (no attachments, icons, or extra files yet), `!(db.*)` doesn't match anything and expands to the literal string `!(db.*)`. This causes `cp` to crash with:

```text
cp: cannot stat '.../!(db.*)': No such file or directory
```

3. **Check order:** `if [[ -f "$DATA_FOLDER"/db.sqlite3 ]]` runs before checking `if [ ! -d "$DATA_FOLDER" ]`. We should check if the directory exists first before checking files inside it.

**Changes:**

- Add an explicit check for `sqlite3 .backup` to print an error and exit with `1` if the database backup fails
- Enable `nullglob` and use an array (`extra_files=("$DATA_FOLDER"/!(db.*))`) to copy files only when non-database files actually exist
- Move the `$DATA_FOLDER` existence check before attempting to read files inside it

**Testing:**

I tested the changes against 4 cases:

1. **Normal vault (database + attachments):**
   - Database backed up cleanly, attachments copied. Exit code: `0`
2. **Minimal vault (only `db.sqlite3`, no attachments):**
   - Database backed up, skips `cp` cleanly without the old `cannot stat` error. Exit code: `0`
3. **Corrupted / failing SQLite database:**
   - Properly catches the failure, logs the error, and exits with `1` (previously exited `0`)
4. **First launch (`$DATA_FOLDER` does not exist yet):**
   - Exits `0` with the notice message as expected

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [ ] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

---
GitHub: https://github.com/NixOS/nixpkgs/pull/573075
base-commit: d4f25161491708853942360d00bf0d39c599321e
