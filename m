From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nixos/paperless-ngx: add support for loading plugins
Date: Sat, 17 Oct 2026 01:48:20 +0000
Message-ID: <575078.patch.7e7d239cd346@nixpkgs.nixlore.dev>
In-Reply-To: <575078@nixpkgs.nixlore.dev>
References: <575078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575078/commits/7e7d239cd34683e1a6792f82d7cb6bfb1f82882c
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/paperless.nix | 30 ++++++++++++++++++++---
 pkgs/by-name/pa/paperless-ngx/package.nix |  2 +-
 2 files changed, 27 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/misc/paperless.nix b/nixos/modules/services/misc/paperless.nix
index d6238cffcbbf..c2ae78bec77e 100644
--- a/nixos/modules/services/misc/paperless.nix
+++ b/nixos/modules/services/misc/paperless.nix
@@ -8,7 +8,7 @@
 let
   cfg = config.services.paperless;
   opt = options.services.paperless;
-
+  pythonPkgs = cfg.package.python.pkgs;
   defaultUser = "paperless";
   defaultFont = "${pkgs.liberation_ttf}/share/fonts/truetype/LiberationSerif-Regular.ttf";
 
@@ -20,6 +20,8 @@ let
   # shared with every service and the paperless-manage wrapper via EnvironmentFile.
   secretKeyFile = "${cfg.dataDir}/nixos-paperless-secret-key.env";
 
+  extraPythonPath = pythonPkgs.makePythonPath (cfg.extraPythonPackages pythonPkgs);
+
   env = {
     PAPERLESS_DATA_DIR = cfg.dataDir;
     PAPERLESS_MEDIA_ROOT = cfg.mediaDir;
@@ -40,9 +42,12 @@ let
   // lib.optionalAttrs (cfg.settings.PAPERLESS_AI_ENABLED or true) {
     TIKTOKEN_CACHE_DIR = cfg.package.tiktokenCacheDir;
   }
-  // lib.optionalAttrs (cfg.openMPThreadingWorkaround) {
+  // lib.optionalAttrs cfg.openMPThreadingWorkaround {
     OMP_NUM_THREADS = "1";
   }
+  // lib.optionalAttrs (cfg.extraPythonPackages pythonPkgs != [ ]) {
+    PYTHONPATH = extraPythonPath;
+  }
   // (lib.mapAttrs (
     _: s:
     if (lib.isAttrs s || lib.isList s) then
@@ -409,6 +414,18 @@ in
       '';
     };
 
+    extraPythonPackages = lib.mkOption {
+      type = with lib.types; functionTo (listOf package);
+      default = _: [ ];
+      defaultText = lib.literalExpression "_: [ ]";
+      example = lib.literalExpression "with ps; [ paperless-ngx-erechnung ]";
+      description = ''
+        Additional Python packages to add to add to Paperless-ngx' Python environment.
+
+        This is mainly used to add and automatically load Paperless-ngx Plugins as defined in <https://docs.paperless-ngx.com/development#plugin-discovery>.
+      '';
+    };
+
     manage = lib.mkOption {
       type = lib.types.package;
       readOnly = true;
@@ -665,7 +682,7 @@ in
           ++ lib.optional cfg.database.createLocally "postgresql.target";
           serviceConfig = defaultServiceConfig // {
             User = cfg.user;
-            ExecStart = "${lib.getExe cfg.package.python.pkgs.granian} --interface asginl --ws paperless.asgi:application";
+            ExecStart = "${lib.getExe pythonPkgs.granian} --interface asginl --ws paperless.asgi:application";
             Restart = "on-failure";
 
             LimitNOFILE = 65536;
@@ -675,7 +692,12 @@ in
             PrivateNetwork = false;
           };
           environment = env // {
-            PYTHONPATH = "${cfg.package.python.pkgs.makePythonPath cfg.package.passthru.dependencies}:${cfg.package}/lib/paperless-ngx/src";
+            PYTHONPATH = lib.concatStringsSep ":" (
+              lib.optional (env ? PYTHONPATH) env.PYTHONPATH
+              ++ [
+                "${pythonPkgs.makePythonPath cfg.package.passthru.dependencies}:${cfg.package}/lib/paperless-ngx/src"
+              ]
+            );
           };
           # Allow the web interface to access the private /tmp directory of the server.
           # This is required to support uploading files via the web interface.
diff --git a/pkgs/by-name/pa/paperless-ngx/package.nix b/pkgs/by-name/pa/paperless-ngx/package.nix
index 15149756893b..2519cbf9fe72 100644
--- a/pkgs/by-name/pa/paperless-ngx/package.nix
+++ b/pkgs/by-name/pa/paperless-ngx/package.nix
@@ -22,7 +22,7 @@
   extraPythonPackageOverrides ? (_final: _prev: { }),
 }:
 let
-  defaultPythonPackageOverrides = final: prev: {
+  defaultPythonPackageOverrides = _final: prev: {
     django = prev.django_5;
 
     # tesseract5 may be overwritten in the paperless module and we need to propagate that to make the closure reduction effective
