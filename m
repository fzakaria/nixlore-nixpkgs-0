From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] nixos/nextcloud: add version 34.0.0
Date: Wed, 10 Jun 2026 09:22:39 +0000
Message-ID: <530277.patch.b8d55b25c045@nixpkgs.nixlore.dev>
In-Reply-To: <530277@nixpkgs.nixlore.dev>
References: <530277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530277/commits/b8d55b25c045f05807f535d653f450fb12de1dfb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/nextcloud.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/web-apps/nextcloud.nix b/nixos/modules/services/web-apps/nextcloud.nix
index a35f32f594ef..24419afcd09c 100644
--- a/nixos/modules/services/web-apps/nextcloud.nix
+++ b/nixos/modules/services/web-apps/nextcloud.nix
@@ -1195,7 +1195,7 @@ in
       {
         warnings =
           let
-            latest = 33;
+            latest = 34;
             upgradeWarning = major: nixos: ''
               A legacy Nextcloud install (from before NixOS ${nixos}) may be installed.
 
@@ -1229,6 +1229,7 @@ in
           ++ (lib.optional (lib.versionOlder cfg.package.version "31") (upgradeWarning 30 "25.05"))
           ++ (lib.optional (lib.versionOlder cfg.package.version "32") (upgradeWarning 31 "25.11"))
           ++ (lib.optional (lib.versionOlder cfg.package.version "33") (upgradeWarning 32 "26.05"));
+          ++ (lib.optional (lib.versionOlder cfg.package.version "34") (upgradeWarning 33 "26.11"));
 
         services.nextcloud.package = lib.mkDefault (
           if pkgs ? nextcloud then
@@ -1241,8 +1242,10 @@ in
             pkgs.nextcloud31
           else if lib.versionOlder stateVersion "26.05" then
             pkgs.nextcloud32
-          else
+          else if lib.versionOlder stateVersion "26.11" then
             pkgs.nextcloud33
+          else
+            pkgs.nextcloud34
         );
 
         services.nextcloud.phpOptions = lib.mkMerge [
