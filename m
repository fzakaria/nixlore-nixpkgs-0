From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] pixelfed: 1.12.9 -> 1.15.2
Date: Wed, 11 Nov 2026 09:35:58 +0000
Message-ID: <586637.patch.ac490341f343@nixpkgs.nixlore.dev>
In-Reply-To: <586637@nixpkgs.nixlore.dev>
References: <586637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586637/commits/ac490341f3439db5e9ebbb2929fccfc3947d0517
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 9cab3ac92b2db80c480746620fedede66d6b7455)
---
 nixos/modules/services/web-apps/pixelfed.nix | 14 ++++++++++----
 pkgs/by-name/pi/pixelfed/package.nix         |  6 +++---
 2 files changed, 13 insertions(+), 7 deletions(-)

diff --git a/nixos/modules/services/web-apps/pixelfed.nix b/nixos/modules/services/web-apps/pixelfed.nix
index 769fc869b846..01da948b3edf 100644
--- a/nixos/modules/services/web-apps/pixelfed.nix
+++ b/nixos/modules/services/web-apps/pixelfed.nix
@@ -270,6 +270,7 @@ in
         REDIS_SCHEME = "unix";
         REDIS_HOST = config.services.redis.servers.pixelfed.unixSocket;
         REDIS_PATH = config.services.redis.servers.pixelfed.unixSocket;
+        REDIS_PORT = 0;
       })
       (mkIf (cfg.database.createLocally) {
         DB_CONNECTION = cfg.database.type;
@@ -402,8 +403,12 @@ in
     systemd.services.pixelfed-data-setup = {
       description = "Pixelfed setup: migrations, environment file update, cache reload, data changes";
       wantedBy = [ "multi-user.target" ];
-      after = lib.optional cfg.database.createLocally dbUnit;
-      requires = lib.optional cfg.database.createLocally dbUnit;
+      after =
+        (lib.optional cfg.database.createLocally dbUnit)
+        ++ (lib.optional cfg.redis.createLocally redisService);
+      requires =
+        (lib.optional cfg.database.createLocally dbUnit)
+        ++ (lib.optional cfg.redis.createLocally redisService);
       path =
         with pkgs;
         [
@@ -426,7 +431,7 @@ in
         # Before running any PHP program, cleanup the code cache.
         # It's necessary if you upgrade the application otherwise you might
         # try to import non-existent modules.
-        rm -f ${cfg.runtimeDir}/app.php
+        rm -f ${cfg.runtimeDir}/{app,providers}.php
         rm -rf ${cfg.runtimeDir}/cache/*
 
         # Concatenate non-secret .env and secret .env
@@ -444,9 +449,10 @@ in
         chmod g+x ${cfg.dataDir}/storage ${cfg.dataDir}/storage/app
         chmod -R g+rX ${cfg.dataDir}/storage/app/public
 
-        # Link the app.php in the runtime folder.
+        # Link the bootstrap files in the runtime folder.
         # We cannot link the cache folder only because bootstrap folder needs to be writeable.
         ln -sf ${pixelfed}/bootstrap-static/app.php ${cfg.runtimeDir}/app.php
+        ln -sf ${pixelfed}/bootstrap-static/providers.php ${cfg.runtimeDir}/providers.php
 
         # https://laravel.com/docs/10.x/filesystem#the-public-disk
         # Creating the public/storage → storage/app/public link
diff --git a/pkgs/by-name/pi/pixelfed/package.nix b/pkgs/by-name/pi/pixelfed/package.nix
index e2603e3c08d5..14de4d72b8c0 100644
--- a/pkgs/by-name/pi/pixelfed/package.nix
+++ b/pkgs/by-name/pi/pixelfed/package.nix
@@ -30,16 +30,16 @@ let
 in
 phpPackage.buildComposerProject2 (finalAttrs: {
   pname = "pixelfed";
-  version = "0.12.9";
+  version = "0.15.2";
 
   src = fetchFromGitHub {
     owner = "pixelfed";
     repo = "pixelfed";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eWNpoCyKK7vDx4kCKsZhieMyZhTDC9FS6gVqLKPzviQ=";
+    hash = "sha256-50SjsCPCNmErBfAe0dYl0bpaWoJ3v2qikABcpCgEkmQ=";
   };
 
-  vendorHash = "sha256-A7uHuE+9tfNMxtHhZL5+hsnW3qkJaPeKW119xB32qRM=";
+  vendorHash = "sha256-QCfbArftb6+SZXsvaDET/IyyyaSV+HosU9ckBrnnm3s=";
 
   postInstall = ''
     chmod -R u+w $out/share
