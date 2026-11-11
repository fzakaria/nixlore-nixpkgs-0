From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pixelfed: consolidate php env
Date: Wed, 11 Nov 2026 09:35:57 +0000
Message-ID: <586637.patch.f2e4123cd4a4@nixpkgs.nixlore.dev>
In-Reply-To: <586637@nixpkgs.nixlore.dev>
References: <586637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586637/commits/f2e4123cd4a4f8eca602bb10e18f6c08c1cd60e3
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit f7e1e6afa6888e757d32d933b9839e9ce9589612)
---
 nixos/modules/services/web-apps/pixelfed.nix | 25 ++++++--------------
 pkgs/by-name/pi/pixelfed/package.nix         | 23 ++++++++++++++++--
 2 files changed, 28 insertions(+), 20 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 4ab7c4992a2a..769fc869b846 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -20,23 +20,7 @@ let
     gifsicle
     ffmpeg-headless
   ];
-  # Ensure PHP extensions: https://github.com/pixelfed/pixelfed/blob/dev/app/Console/Commands/Installer.php#L135-L147
-  phpPackage = cfg.phpPackage.buildEnv {
-    extensions =
-      { enabled, all }:
-      enabled
-      ++ (with all; [
-        bcmath
-        ctype
-        curl
-        mbstring
-        gd
-        intl
-        zip
-        redis
-        imagick
-      ]);
-  };
+  phpPackage = cfg.phpPackage;
   configFile = pkgs.writeText "pixelfed-env" (lib.generators.toKeyValue { } cfg.settings);
   # Management script
   pixelfed-manage = pkgs.writeShellScriptBin "pixelfed-manage" ''
@@ -66,7 +50,12 @@ in
     pixelfed = {
       enable = mkEnableOption "a Pixelfed instance";
       package = mkPackageOption pkgs "pixelfed" { };
-      phpPackage = mkPackageOption pkgs "php83" { };
+      phpPackage = mkOption {
+        type = types.package;
+        default = cfg.package.phpPackage;
+        defaultText = lib.literalExpression "config.services.pixelfed.package.phpPackage";
+        description = "The PHP package to use for Pixelfed.";
+      };
 
       user = mkOption {
         type = types.str;
diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index b679fd10951d..e2603e3c08d5 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -8,9 +8,27 @@
   runtimeDir ? "/run/pixelfed",
 }:
 let
-  php' = php.withExtensions ({ enabled, all }: enabled ++ (with all; [ ffi ]));
+  # Ensure php extensions
+  # https://github.com/pixelfed/pixelfed/blob/dev/app/Console/Commands/Installer.php#L135-L147
+  phpPackage = php.buildEnv {
+    extensions =
+      { enabled, all }:
+      enabled
+      ++ (with all; [
+        bcmath
+        ctype
+        curl
+        mbstring
+        gd
+        intl
+        zip
+        redis
+        imagick
+        ffi
+      ]);
+  };
 in
-php'.buildComposerProject2 (finalAttrs: {
+phpPackage.buildComposerProject2 (finalAttrs: {
   pname = "pixelfed";
   version = "0.12.9";
 
@@ -38,6 +56,7 @@ php'.buildComposerProject2 (finalAttrs: {
   '';
 
   passthru = {
+    inherit phpPackage;
     tests = { inherit (nixosTests.pixelfed) standard; };
     updateScript = nix-update-script { };
   };
