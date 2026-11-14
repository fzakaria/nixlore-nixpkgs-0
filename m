From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mealie: use upstream entrypoint
Date: Sat, 14 Nov 2026 12:50:39 +0000
Message-ID: <588155.patch.63dffe9a7406@nixpkgs.nixlore.dev>
In-Reply-To: <588155@nixpkgs.nixlore.dev>
References: <588155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588155/commits/63dffe9a74060b1a921ec28160e6bed71ad41101
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/web-apps/mealie.nix | 26 +++++++++----------
 pkgs/by-name/me/mealie/package.nix         | 29 ++++------------------
 2 files changed, 17 insertions(+), 38 deletions(-)

diff --git a/nixos/modules/services/web-apps/mealie.nix b/nixos/modules/services/web-apps/mealie.nix
index 2cdb097ebad4..8b34b0c3e082 100644
--- a/nixos/modules/services/web-apps/mealie.nix
+++ b/nixos/modules/services/web-apps/mealie.nix
@@ -9,6 +9,16 @@ let
   pkg = cfg.package;
 in
 {
+  imports = [
+    (lib.mkRemovedOptionModule
+      [
+        "services"
+        "mealie"
+        "extraOptions"
+      ]
+      "Mealie switched to uvicorn and no longer accepts gunicorn command line arguments. Switch to `services.mealie.settings`."
+    )
+  ];
   options.services.mealie = {
     enable = lib.mkEnableOption "Mealie, a recipe manager and meal planner";
 
@@ -63,18 +73,6 @@ in
       };
     };
 
-    extraOptions = lib.mkOption {
-      type = lib.types.listOf lib.types.str;
-      default = [ ];
-      example = [
-        "--log-level"
-        "debug"
-      ];
-      description = ''
-        Specifies extra command line arguments to pass to mealie (Gunicorn).
-      '';
-    };
-
     credentialsFile = lib.mkOption {
       type = with lib.types; nullOr path;
       default = null;
@@ -112,8 +110,7 @@ in
       serviceConfig = {
         DynamicUser = true;
         User = "mealie";
-        ExecStartPre = "${pkg}/libexec/init_db";
-        ExecStart = "${lib.getExe pkg} -b ${cfg.listenAddress}:${toString cfg.port} ${lib.escapeShellArgs cfg.extraOptions}";
+        ExecStart = lib.getExe pkg;
         EnvironmentFile = lib.mkIf (cfg.credentialsFile != null) cfg.credentialsFile;
         StateDirectory = "mealie";
         StandardOutput = "journal";
@@ -123,6 +120,7 @@ in
     services.mealie.settings = lib.mkMerge [
       (lib.mapAttrs (lib.const lib.mkOptionDefault) {
         PRODUCTION = true;
+        API_HOST = cfg.listenAddress;
         API_PORT = cfg.port;
         BASE_URL = "http://localhost:${toString cfg.port}";
         DATA_DIR = "/var/lib/mealie";
diff --git a/pkgs/by-name/me/mealie/package.nix b/pkgs/by-name/me/mealie/package.nix
index 35d16ae474ca..848a8450e3b3 100644
--- a/pkgs/by-name/me/mealie/package.nix
+++ b/pkgs/by-name/me/mealie/package.nix
@@ -5,7 +5,6 @@
   nixosTests,
   python3,
   nltk-data,
-  writeShellScript,
   nix-update-script,
 
   # frontend
@@ -100,8 +99,6 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
 
   nativeBuildInputs = [ makeWrapper ];
 
-  dontWrapPythonPrograms = true;
-
   pythonRelaxDeps = true;
 
   dependencies =
@@ -162,27 +159,11 @@ pythonpkgs.buildPythonApplication (finalAttrs: {
       --replace-fail '__version__ = ' '__version__ = "v${version}" #'
   '';
 
-  postInstall =
-    let
-      start_script = writeShellScript "start-mealie" ''
-        ${lib.getExe pythonpkgs.gunicorn} "$@" -k uvicorn.workers.UvicornWorker mealie.app:app;
-      '';
-      init_db = writeShellScript "init-mealie-db" ''
-        ${python.interpreter} $OUT/${python.sitePackages}/mealie/db/init_db.py
-      '';
-    in
-    ''
-      mkdir -p $out/bin $out/libexec
-      rm -f $out/bin/*
-
-      makeWrapper ${start_script} $out/bin/mealie \
-        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath finalAttrs.passthru.dependencies}" \
-        --set STATIC_FILES "${finalAttrs.passthru.frontend}"
-
-      makeWrapper ${init_db} $out/libexec/init_db \
-        --set PYTHONPATH "$out/${python.sitePackages}:${pythonpkgs.makePythonPath finalAttrs.passthru.dependencies}" \
-        --set OUT "$out"
-    '';
+  makeWrapperArgs = [
+    "--set"
+    "STATIC_FILES"
+    finalAttrs.passthru.frontend
+  ];
 
   nativeCheckInputs = with pythonpkgs; [
     freezegun
