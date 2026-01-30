From: "ibizaman" <ibizaman@tiserbox.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] nextcloud: use file backup contract
Date: Fri, 30 Jan 2026 20:04:58 +0000
Message-ID: <485453.patch.68983f4f11a8@nixpkgs.nixlore.dev>
In-Reply-To: <485453@nixpkgs.nixlore.dev>
References: <485453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485453/commits/68983f4f11a86ed225b93348c535c89688b466d1
X-GitHub-Login: ibizaman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 22 ++++++++++++++++++
 nixos/tests/nextcloud/default.nix             | 23 +++++++++++++++++--
 2 files changed, 43 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index 6e50d5e517a1..c82cf0a10468 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1188,6 +1188,28 @@ in
     };
 
     imaginary.enable = lib.mkEnableOption "Imaginary";
+
+    fileBackup = lib.mkOption {
+      description = ''
+        Description of files to be backed up.
+
+        Is a consumer of the [filebackup](#opt-contracts.filebackup) contract.
+      '';
+      type = lib.types.submodule {
+        options = lib.contracts.filebackup.mkConsumer {
+          user = "nextcloud";
+          sourceDirectories = [
+            cfg.datadir
+          ];
+          sourceDirectoriesText = [
+            "services.nextcloud.datadir"
+          ];
+          excludePatterns = [
+            ".rnd"
+          ];
+        };
+      };
+    };
   };
 
   config = lib.mkIf cfg.enable (
diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 72f7a28070b5..7c1743ed9bbe 100644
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
@@ -63,7 +66,20 @@ let
               https = false;
               database.createLocally = lib.mkDefault true;
               config = {
-                adminpassFile = "${pkgs.writeText "adminpass" config.adminpass}"; # Don't try this at home!
+                adminpassFile = "${pkgs.writeText "adminpass" topLevelConfig.adminpass}"; # Don't try this at home!
+              };
+              fileBackup.output = config.services.restic.fileBackups.nextcloud.output;
+            };
+
+            systemd.tmpfiles.rules = [
+              "d '/var/lib/backups/nextcloud' 0750 nextcloud root - -"
+            ];
+            services.restic.fileBackups.nextcloud = {
+              input = config.services.nextcloud.fileBackup.input;
+              providerOptions = {
+                repository = "/var/lib/backups/nextcloud";
+                passwordFile = toString (pkgs.writeText "password" "password");
+                initialize = true;
               };
             };
           };
@@ -93,6 +109,9 @@ let
                   "${test-helpers.rclone} ${test-helpers.check-sample}"
               )
 
+          with subtest("Backup using file backup contract"):
+              nextcloud.succeed("systemctl start ${nodes.nextcloud.services.nextcloud.fileBackup.output.backupService}")
+
           ${
             if pkgs.lib.isFunction test-helpers.extraTests then
               test-helpers.extraTests args
