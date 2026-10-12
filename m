From: "archandanime" <36922812+archandanime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/vaultwarden: handle backup errors and empty attachment globs
Date: Mon, 12 Oct 2026 06:01:00 +0000
Message-ID: <573075.patch.f20fed2fd0a4@nixpkgs.nixlore.dev>
In-Reply-To: <573075@nixpkgs.nixlore.dev>
References: <573075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573075/commits/f20fed2fd0a462171c4450184f58a7277ea9ffe9
X-GitHub-Login: archandanime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Vaultwarden backup script previously ignored the exit code of
sqlite3, causing failed database backups to exit 0 and falsely report
success to systemd if subsequent file copies succeeded.

Additionally, when no non-database files existed in $DATA_FOLDER, the
!(db.*) glob expanded literally because nullglob was unset, causing
cp to fail with an error on minimal vaults.

- Abort with exit 1 if sqlite3 .backup fails
- Enable nullglob and check matching files before running cp
- Reorder the $DATA_FOLDER existence check before reading files
---
 .../services/security/vaultwarden/backup.sh   | 20 ++++++++++++-------
 1 file changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/security/vaultwarden/backup.sh b/nixos/modules/services/security/vaultwarden/backup.sh
index 0c1cd3aa544f..357c015ec93d 100644
--- a/nixos/modules/services/security/vaultwarden/backup.sh
+++ b/nixos/modules/services/security/vaultwarden/backup.sh
@@ -1,7 +1,7 @@
 #!/usr/bin/env bash
 
-# Allow use of !() when copying to not copy certain files
-shopt -s extglob
+# Allow use of !() and ensure unmatched globs expand to empty
+shopt -s extglob nullglob
 
 # Based on: https://github.com/dani-garcia/vaultwarden/wiki/Backing-up-your-vault
 if [ ! -d "$BACKUP_FOLDER" ]; then
@@ -9,13 +9,19 @@ if [ ! -d "$BACKUP_FOLDER" ]; then
   exit 1
 fi
 
-if [[ -f "$DATA_FOLDER"/db.sqlite3 ]]; then
-  sqlite3 "$DATA_FOLDER"/db.sqlite3 ".backup '$BACKUP_FOLDER/db.sqlite3'"
-fi
-
 if [ ! -d "$DATA_FOLDER" ]; then
   echo "No data folder (yet). This will happen on first launch if backup is triggered before vaultwarden has started."
   exit 0
 fi
 
-cp -r "$DATA_FOLDER"/!(db.*) "$BACKUP_FOLDER"/
+if [[ -f "$DATA_FOLDER"/db.sqlite3 ]]; then
+  if ! sqlite3 "$DATA_FOLDER"/db.sqlite3 ".backup '$BACKUP_FOLDER/db.sqlite3'"; then
+    echo "Failed to backup Vaultwarden SQLite database" >&2
+    exit 1
+  fi
+fi
+
+extra_files=("$DATA_FOLDER"/!(db.*))
+if [ ${#extra_files[@]} -gt 0 ]; then
+  cp -r "${extra_files[@]}" "$BACKUP_FOLDER"/
+fi
