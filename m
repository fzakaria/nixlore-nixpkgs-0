From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] nixos/pihole-ftl: replace systemd `script` with `ExecStart` for log remover service
Date: Mon, 19 Jan 2026 14:25:55 +0000
Message-ID: <481641.patch.77b0c5aa5512@nixpkgs.nixlore.dev>
In-Reply-To: <481641@nixpkgs.nixlore.dev>
References: <481641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481641/commits/77b0c5aa55123bb4e6377fc4abd86093febd17f7
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/networking/pihole-ftl.nix        | 28 ++++++++-----------
 1 file changed, 12 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/networking/pihole-ftl.nix b/nixos/modules/services/networking/pihole-ftl.nix
index 2280ff4231f5..2af8d3e5401e 100644
--- a/nixos/modules/services/networking/pihole-ftl.nix
+++ b/nixos/modules/services/networking/pihole-ftl.nix
@@ -9,6 +9,7 @@ with {
   inherit (lib)
     elemAt
     getExe
+    getExe'
     hasAttrByPath
     mkEnableOption
     mkIf
@@ -409,6 +410,17 @@ in
           Type = "oneshot";
           User = cfg.user;
           Group = cfg.group;
+          # Avoid creating an empty database file if it doesn't yet exist
+          ConditionFileNotEmpty = cfg.settings.files.database;
+          ExecStart =
+            let
+              days = toString cfg.queryLogDeleter.age;
+              database = cfg.settings.files.database;
+            in
+            [
+              "${getExe' pkgs.coreutils "echo"} 'Deleting query logs older than ${days} days'"
+              "${getExe cfg.package} sqlite3 '${database}' 'DELETE FROM query_storage WHERE timestamp <= CAST(strftime('%s', date('now', '-${days} day')) AS INT); select changes() from query_storage limit 1'"
+            ];
           # Hardening
           NoNewPrivileges = true;
           PrivateTmp = true;
@@ -427,22 +439,6 @@ in
           MemoryDenyWriteExecute = true;
           LockPersonality = true;
         };
-        script =
-          let
-            days = toString cfg.queryLogDeleter.age;
-            database = cfg.settings.files.database;
-          in
-          ''
-            set -euo pipefail
-
-            # Avoid creating an empty database file if it doesn't yet exist
-            if [ ! -f "${database}" ]; then
-              exit 0;
-            fi
-
-            echo "Deleting query logs older than ${days} days"
-            ${getExe cfg.package} sqlite3 "${database}" "DELETE FROM query_storage WHERE timestamp <= CAST(strftime('%s', date('now', '-${days} day')) AS INT); select changes() from query_storage limit 1"
-          '';
       };
     };
 
