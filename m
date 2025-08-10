From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/16] nextcloud: use file backup contract
Date: Sun, 10 Aug 2025 13:48:13 +0000
Message-ID: <432529.patch.83cff0602c1c@nixpkgs.nixlore.dev>
In-Reply-To: <432529@nixpkgs.nixlore.dev>
References: <432529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/432529/commits/83cff0602c1cc4649c176b82ba14d013ef7ac834
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 16 ++++++++++++++
 nixos/tests/nextcloud/default.nix             | 22 +++++++++++++++++--
 2 files changed, 36 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 6e50d5e517a1..2bc8db41c88a 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1188,6 +1188,10 @@ in
     };
 
     imaginary.enable = lib.mkEnableOption "Imaginary";
+
+    fileBackup = lib.mkOption {
+      type = config.contracts.fileBackup.consumer;
+    };
   };
 
   config = lib.mkIf cfg.enable (
@@ -1785,6 +1789,18 @@ in
           settings.return-size = true;
         };
       }
+
+      {
+        services.nextcloud.fileBackup.input = {
+          user = "nextcloud";
+          sourceDirectories = [
+            cfg.datadir
+          ];
+          excludePatterns = [
+            ".rnd"
+          ];
+        };
+      }
     ]
   );
 
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 72f7a28070b5..a3961ad2e0c5 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -54,7 +54,10 @@ let
       nodes = {
         client = { ... }: { };
         nextcloud =
-          { lib, ... }:
+          let
+            topLevelConfig = config;
+          in
+          { lib, config, ... }:
           {
             networking.firewall.allowedTCPPorts = [ 80 ];
             services.nextcloud = {
@@ -63,8 +66,20 @@ let
               https = false;
               database.createLocally = lib.mkDefault true;
               config = {
-                adminpassFile = "${pkgs.writeText "adminpass" config.adminpass}"; # Don't try this at home!
+                adminpassFile = "${pkgs.writeText "adminpass" topLevelConfig.adminpass}"; # Don't try this at home!
               };
+              fileBackup.provider = config.services.restic.backups.nextcloud.fileBackup;
+            };
+
+            systemd.tmpfiles.rules = [
+              "d '/var/lib/backups/nextcloud' 0750 nextcloud root - -"
+            ];
+            services.restic.backups.nextcloud = {
+              repository = "/var/lib/backups/nextcloud";
+              passwordFile = toString (pkgs.writeText "password" "password");
+              initialize = true;
+
+              fileBackup.consumer = config.services.nextcloud.fileBackup;
             };
           };
       };
@@ -93,6 +108,9 @@ let
                   "${test-helpers.rclone} ${test-helpers.check-sample}"
               )
 
+          with subtest("Backup using file backup contract"):
+              nextcloud.succeed("systemctl start ${nodes.nextcloud.services.nextcloud.fileBackup.output.backupService}")
+
           ${
             if pkgs.lib.isFunction test-helpers.extraTests then
               test-helpers.extraTests args
