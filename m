From: "Florian RICHER" <florian.richer@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/nextcloud: Add enableTaskprocessingWorker option
Date: Tue, 29 Sep 2026 19:01:26 +0000
Message-ID: <568349.patch.25bac275eede@nixpkgs.nixlore.dev>
In-Reply-To: <568349@nixpkgs.nixlore.dev>
References: <568349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568349/commits/25bac275eede0e3e754b7d213d559c02f0f40a70
X-GitHub-Login: mrdev023
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 34 +++++++++++++++++++
 nixos/tests/nextcloud/default.nix             |  1 +
 .../nextcloud/with-taskprocessing-worker.nix  | 33 ++++++++++++++++++
 3 files changed, 68 insertions(+)
 create mode 100644 nixos/tests/nextcloud/with-taskprocessing-worker.nix

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 81384a9b1b13..f1dedd07f95c 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -860,6 +860,16 @@ in
       '';
     };
 
+    enableTaskprocessingWorker = lib.mkOption {
+      type = lib.types.bool;
+      default = false;
+      description = ''
+        Whether to run a dedicated `occ taskprocessing:worker` service which continuously
+        processes queued TaskProcessing tasks instead of waiting for background jobs.
+        See the [upstream documentation](https://docs.nextcloud.com/server/stable/admin_manual/occ_system.html#task-processing).
+      '';
+    };
+
     settings = lib.mkOption {
       type = lib.types.submodule {
         freeformType = jsonFormat.type;
@@ -1447,6 +1457,30 @@ in
             };
             startAt = cfg.autoUpdateApps.startAt;
           };
+          nextcloud-taskprocessing-worker = lib.mkIf cfg.enableTaskprocessingWorker {
+            description = "Nextcloud TaskProcessing worker";
+            after = [
+              "nextcloud-setup.service"
+            ]
+            ++ lib.optional mysqlLocal "mysql.service"
+            ++ lib.optional pgsqlLocal "postgresql.target";
+            wants = [ "nextcloud-setup.service" ];
+            wantedBy = [ "multi-user.target" ];
+            restartTriggers = [
+              webroot
+              overrideConfig
+            ];
+            startLimitIntervalSec = 60;
+            startLimitBurst = 20;
+            serviceConfig = {
+              Type = "simple";
+              User = "nextcloud";
+              ExecStart = "${lib.getExe occ} taskprocessing:worker -v";
+              Restart = "on-failure";
+              RestartSec = 2;
+              LoadCredential = runtimeSystemdCredentials;
+            };
+          };
           nextcloud-update-db = {
             after = [ "nextcloud-setup.service" ];
             script = ''
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 293b8e221dab..be9b8568c00d 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -143,6 +143,7 @@ let
       ./with-postgresql-and-redis.nix
       ./with-objectstore.nix
       ./with-mail.nix
+      ./with-taskprocessing-worker.nix
     ];
 in
 listToAttrs (
diff --git a/nixos/tests/nextcloud/with-taskprocessing-worker.nix b/nixos/tests/nextcloud/with-taskprocessing-worker.nix
new file mode 100644
index 000000000000..cbd6b64fa179
--- /dev/null
+++ b/nixos/tests/nextcloud/with-taskprocessing-worker.nix
@@ -0,0 +1,33 @@
+{
+  name,
+  pkgs,
+  testBase,
+  system,
+  ...
+}:
+
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+runTest (
+  { config, lib, ... }:
+  {
+    inherit name;
+    meta.maintainers = lib.teams.nextcloud.members;
+
+    imports = [ testBase ];
+
+    nodes = {
+      nextcloud = {
+        services.nextcloud = {
+          config.dbtype = "pgsql";
+          enableTaskprocessingWorker = true;
+        };
+      };
+    };
+
+    test-helpers.extraTests = ''
+      with subtest("TaskProcessing worker is running"):
+          nextcloud.wait_for_unit("nextcloud-taskprocessing-worker.service")
+          nextcloud.succeed("pgrep -u nextcloud -f 'taskprocessing:worker'")
+    '';
+  }
+)
