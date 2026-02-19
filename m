From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] nixos/nextcloud: init 33
Date: Thu, 19 Feb 2026 15:45:34 +0000
Message-ID: <492137.patch.7161f7a6fe03@nixpkgs.nixlore.dev>
In-Reply-To: <492137@nixpkgs.nixlore.dev>
References: <492137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492137/commits/7161f7a6fe03b38fc084faa1a6a2e0bde6cbe61d
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index beb628c42214..198db07a617d 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -466,6 +466,7 @@ in
       relatedPackages = [
         "nextcloud31"
         "nextcloud32"
+        "nextcloud33"
       ];
     };
     phpPackage = lib.mkPackageOption pkgs "php" {
@@ -1194,7 +1195,7 @@ in
       {
         warnings =
           let
-            latest = 32;
+            latest = 33;
             upgradeWarning = major: nixos: ''
               A legacy Nextcloud install (from before NixOS ${nixos}) may be installed.
 
@@ -1226,7 +1227,8 @@ in
           ++ (lib.optional (lib.versionOlder cfg.package.version "29") (upgradeWarning 28 "24.11"))
           ++ (lib.optional (lib.versionOlder cfg.package.version "30") (upgradeWarning 29 "24.11"))
           ++ (lib.optional (lib.versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"))
-          ++ (lib.optional (lib.versionOlder cfg.package.version "32") (upgradeWarning 31 "25.11"));
+          ++ (lib.optional (lib.versionOlder cfg.package.version "32") (upgradeWarning 31 "25.11"))
+          ++ (lib.optional (lib.versionOlder cfg.package.version "33") (upgradeWarning 32 "26.05"));
 
         services.nextcloud.package = lib.mkDefault (
           if pkgs ? nextcloud then
@@ -1235,12 +1237,12 @@ in
               nextcloud defined in an overlay, please set `services.nextcloud.package` to
               `pkgs.nextcloud`.
             ''
-          else if lib.versionOlder stateVersion "25.05" then
-            pkgs.nextcloud30
           else if lib.versionOlder stateVersion "25.11" then
             pkgs.nextcloud31
-          else
+          else if lib.versionOlder stateVersion "26.05" then
             pkgs.nextcloud32
+          else
+            pkgs.nextcloud33
         );
 
         services.nextcloud.phpOptions = lib.mkMerge [
