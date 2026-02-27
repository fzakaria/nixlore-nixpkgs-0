From: "efficacy38" <efficacy38@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/27] nixos/kopia: configure service cache and log directories
Date: Fri, 27 Feb 2026 16:46:37 +0000
Message-ID: <494870.patch.1d23deeaa38b@nixpkgs.nixlore.dev>
In-Reply-To: <494870@nixpkgs.nixlore.dev>
References: <494870@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494870/commits/1d23deeaa38b26a8df15557c3727e8ceaa1392b7
X-GitHub-Login: efficacy38
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/services/backup/kopia/policy-service.nix |  9 +++++----
 .../services/backup/kopia/repository-service.nix     | 12 ++++++++----
 .../services/backup/kopia/snapshot-service.nix       | 12 ++++++++----
 nixos/modules/services/backup/kopia/web-service.nix  | 11 +++++++----
 4 files changed, 28 insertions(+), 16 deletions(-)

diff --git a/nixos/modules/services/backup/kopia/policy-service.nix b/nixos/modules/services/backup/kopia/policy-service.nix
index bd762d51a131..aede1eb485be 100644
--- a/nixos/modules/services/backup/kopia/policy-service.nix
+++ b/nixos/modules/services/backup/kopia/policy-service.nix
@@ -122,13 +122,14 @@ in
             RemainAfterExit = true;
             User = backup.user;
             StateDirectory = "kopia/${name}";
+            CacheDirectory = "kopia/${name}";
+            LogsDirectory = "kopia/${name}";
             PrivateTmp = true;
             NoNewPrivileges = true;
             ProtectSystem = "strict";
-            ReadWritePaths = [
-              "/var/lib/kopia/${name}"
-            ]
-            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+            ReadWritePaths = lib.optionals (backup.repository ? filesystem) [
+              backup.repository.filesystem.path
+            ];
           };
           script = ''
             set -euo pipefail
diff --git a/nixos/modules/services/backup/kopia/repository-service.nix b/nixos/modules/services/backup/kopia/repository-service.nix
index 98b4547103d0..59e4e62f1ab6 100644
--- a/nixos/modules/services/backup/kopia/repository-service.nix
+++ b/nixos/modules/services/backup/kopia/repository-service.nix
@@ -514,18 +514,22 @@ in
           after = lib.mkIf needsNetwork [ "network-online.target" ];
           environment = {
             KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+            KOPIA_CACHE_DIRECTORY = "/var/cache/kopia/${name}";
+            KOPIA_LOG_DIR = "/var/log/kopia/${name}";
+            KOPIA_CHECK_FOR_UPDATES = "false";
           };
           serviceConfig = {
             Type = "oneshot";
             User = backup.user;
             StateDirectory = "kopia/${name}";
+            CacheDirectory = "kopia/${name}";
+            LogsDirectory = "kopia/${name}";
             PrivateTmp = true;
             NoNewPrivileges = true;
             ProtectSystem = "strict";
-            ReadWritePaths = [
-              "/var/lib/kopia/${name}"
-            ]
-            ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+            ReadWritePaths = lib.optionals (backup.repository ? filesystem) [
+              backup.repository.filesystem.path
+            ];
             RequiresMountsFor = lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
             RemainAfterExit = true;
             ExecStart = startScript;
diff --git a/nixos/modules/services/backup/kopia/snapshot-service.nix b/nixos/modules/services/backup/kopia/snapshot-service.nix
index 9e5ab664bdde..955e9330ed61 100644
--- a/nixos/modules/services/backup/kopia/snapshot-service.nix
+++ b/nixos/modules/services/backup/kopia/snapshot-service.nix
@@ -225,6 +225,9 @@ in
             ];
             environment = {
               KOPIA_CONFIG_PATH = "/var/lib/kopia/${backupName}/repository.config";
+              KOPIA_CACHE_DIRECTORY = "/var/cache/kopia/${backupName}";
+              KOPIA_LOG_DIR = "/var/log/kopia/${backupName}";
+              KOPIA_CHECK_FOR_UPDATES = "false";
             };
             restartIfChanged = false;
             preStart = lib.mkIf (snapshot.backupPrepareCommand != null) snapshot.backupPrepareCommand;
@@ -238,13 +241,14 @@ in
               Type = "oneshot";
               User = user;
               StateDirectory = "kopia/${backupName}";
+              CacheDirectory = "kopia/${backupName}";
+              LogsDirectory = "kopia/${backupName}";
               PrivateTmp = true;
               NoNewPrivileges = true;
               ProtectSystem = "strict";
-              ReadWritePaths = [
-                "/var/lib/kopia/${backupName}"
-              ]
-              ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+              ReadWritePaths = lib.optionals (backup.repository ? filesystem) [
+                backup.repository.filesystem.path
+              ];
             }
             // snapshot.extraServiceConfig;
           };
diff --git a/nixos/modules/services/backup/kopia/web-service.nix b/nixos/modules/services/backup/kopia/web-service.nix
index 1a2338e9e694..3c1986d300de 100644
--- a/nixos/modules/services/backup/kopia/web-service.nix
+++ b/nixos/modules/services/backup/kopia/web-service.nix
@@ -133,18 +133,21 @@ in
         wantedBy = [ "multi-user.target" ];
         environment = {
           KOPIA_CONFIG_PATH = "/var/lib/kopia/${name}/repository.config";
+          KOPIA_CACHE_DIRECTORY = "/var/cache/kopia/${name}";
+          KOPIA_LOG_DIR = "/var/log/kopia/${name}";
         };
         serviceConfig = {
           Type = "simple";
           User = backup.user;
           StateDirectory = "kopia/${name}";
+          CacheDirectory = "kopia/${name}";
+          LogsDirectory = "kopia/${name}";
           PrivateTmp = true;
           NoNewPrivileges = true;
           ProtectSystem = "strict";
-          ReadWritePaths = [
-            "/var/lib/kopia/${name}"
-          ]
-          ++ lib.optional (backup.repository ? filesystem) backup.repository.filesystem.path;
+          ReadWritePaths = lib.optionals (backup.repository ? filesystem) [
+            backup.repository.filesystem.path
+          ];
           Restart = "on-failure";
           RestartSec = 30;
           ExecStart = webScript;
