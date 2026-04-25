From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/movim: add public/images
Date: Sat, 25 Apr 2026 06:05:51 +0000
Message-ID: <513278.patch.1f7fcca8b19c@nixpkgs.nixlore.dev>
In-Reply-To: <513278@nixpkgs.nixlore.dev>
References: <513278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513278/commits/1f7fcca8b19c90a86e6f1474cae2b2ab449c406d
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/movim.nix | 10 ++++++++--
 pkgs/by-name/mo/movim/package.nix         | 13 +++++++++----
 2 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/movim.nix b/nixos/modules/services/web-apps/movim.nix
index 8ba9c66c6750..ad2f1977ad81 100644
--- a/nixos/modules/services/web-apps/movim.nix
+++ b/nixos/modules/services/web-apps/movim.nix
@@ -71,9 +71,10 @@ let
         stateDirectories = # sh
           ''
             # Symlinking in our state directories
-            rm -rf $out/{.env,cache} ${appDir}/{log,public/cache}
+            rm -rf $out/{.env,cache} ${appDir}/{log,public/cache,public/images}
             ln -s ${cfg.dataDir}/.env ${appDir}/.env
             ln -s ${cfg.dataDir}/public/cache ${appDir}/public/cache
+            ln -s ${cfg.dataDir}/public/images ${appDir}/public/images
             ln -s ${cfg.logDir} ${appDir}/log
             ln -s ${cfg.runtimeDir}/cache ${appDir}/cache
           '';
@@ -867,8 +868,9 @@ in
           fi
 
           # Caches, logs
-          mkdir -p ${cfg.dataDir}/public/cache ${cfg.logDir} ${cfg.runtimeDir}/cache
+          mkdir -p ${cfg.dataDir}/public/{cache,images} ${cfg.logDir} ${cfg.runtimeDir}/cache
           chmod -R ug+rw ${cfg.dataDir}/public/cache
+          chmod -R ug+rw ${cfg.dataDir}/public/images
           chmod -R ug+rw ${cfg.logDir}
           chmod -R ug+rwx ${cfg.runtimeDir}/cache
 
@@ -946,6 +948,10 @@ in
           inherit user group;
           mode = "0750";
         };
+        "${dataDir}/public/images".d = {
+          inherit user group;
+          mode = "0750";
+        };
         "${runtimeDir}".d = {
           inherit user group;
           mode = "0700";
diff --git a/pkgs/by-name/mo/movim/package.nix b/pkgs/by-name/mo/movim/package.nix
index ad0fa8877c16..066e3dba1e06 100644
--- a/pkgs/by-name/mo/movim/package.nix
+++ b/pkgs/by-name/mo/movim/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   fetchFromGitHub,
+  fetchpatch2,
   writeShellScript,
   dash,
   php,
@@ -53,6 +54,14 @@ php.buildComposerProject2 (finalAttrs: {
     hash = "sha256-TQ8PLmz9hn+OFfIF5cckv5gGhID7vuA5O1xVJ6PSPVA=";
   };
 
+  patches = [
+    # Removes debug var_dump that was accidentally left in
+    (fetchpatch2 {
+      url = "https://github.com/movim/movim/commit/239bd099711d196df574106155374f301f2c9531.patch";
+      hash = "sha256-tLWUOKTJDFE9obrnghG/S8FHJY0rcWlueWncHVdi0Jk=";
+    })
+  ];
+
   php = php.buildEnv (
     {
       extensions = (
@@ -110,10 +119,6 @@ php.buildComposerProject2 (finalAttrs: {
     substituteInPlace src/Movim/Image.php \
       --replace-fail "Imagick::ALPHACHANNEL_REMOVE" "Imagick::ALPHACHANNEL_OFF" \
       --replace-fail "Imagick::ALPHACHANNEL_ACTIVATE" "Imagick::ALPHACHANNEL_ON"
-
-    # Remove debug var_dump that was accidentally left in
-    substituteInPlace src/Movim/i18n/Locale.php \
-      --replace-fail "var_dump(LOCALES_PATH . \$language . '.po');" ""
   '';
 
   preBuild =
