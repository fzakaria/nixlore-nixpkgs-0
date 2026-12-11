From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] aurral: 3.2.0 -> 3.3.0
Date: Fri, 11 Dec 2026 01:32:22 +0000
Message-ID: <600581.patch.9f898374138f@nixpkgs.nixlore.dev>
In-Reply-To: <600581@nixpkgs.nixlore.dev>
References: <600581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600581/commits/9f898374138f30e08162c89d097adbe501c2d3c3
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This upstream version comes with -desktop app, which we now have to
explicitly ignore.

Assisted-by: Codex, GPT-6.1-Sol high
---
 nixos/tests/aurral.nix             |  1 +
 pkgs/by-name/au/aurral/package.nix | 33 +++++++++++++++++++++++-------
 2 files changed, 27 insertions(+), 7 deletions(-)

diff --git a/nixos/tests/aurral.nix b/nixos/tests/aurral.nix
index 4a3019fe73ee..49e357629b1b 100644
--- a/nixos/tests/aurral.nix
+++ b/nixos/tests/aurral.nix
@@ -29,6 +29,7 @@
     machine.wait_for_open_port(3001)
 
     machine.succeed('curl --fail http://localhost:3001/api/health')
+    machine.succeed('curl --fail http://localhost:3001/')
 
     api = "http://localhost:3001/api"
     credentials = json.dumps({"authUser": "admin", "authPassword": "test-password"})
diff --git a/pkgs/by-name/au/aurral/package.nix b/pkgs/by-name/au/aurral/package.nix
index f5a139f1cc62..4d1de04720ed 100644
--- a/pkgs/by-name/au/aurral/package.nix
+++ b/pkgs/by-name/au/aurral/package.nix
@@ -33,7 +33,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "aurral";
-  version = "3.2.0";
+  version = "3.3.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -42,17 +42,29 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "lklynet";
     repo = "aurral";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F8Ua3NhkTB/4wkDq56R9nvGYRG4nKlldDfor9Gxf43w=";
+    hash = "sha256-h4NAuIJuEVSEJH/4t0CnRVOrLuQy/mqDdp+lOABPm7w=";
   };
 
-  postPatch = relaxNodeVersion;
+  postPatch = relaxNodeVersion + ''
+    # These executable fixtures are generated from strings during the tests.
+    substituteInPlace .tests/download/managed-slskd.test.ts \
+      --replace-fail '#!/usr/bin/env node' '#!${lib.getExe nodejs_26}'
+  '';
+
+  # The server does not need Electron or the desktop application's installers.
+  pnpmWorkspaces = [ "!aurral-desktop" ];
 
   pnpmDeps = fetchPnpmDeps {
-    inherit (finalAttrs) pname version src;
+    inherit (finalAttrs)
+      pname
+      version
+      src
+      pnpmWorkspaces
+      ;
     inherit pnpm;
     postPatch = relaxNodeVersion;
     fetcherVersion = 5;
-    hash = "sha256-4x70UJyASgVsSnN354ACRIuNCh2+4yyU8HqJ22YDI7w=";
+    hash = "sha256-Y+M9HQ3n5dkLMdzDGlrurSPCCME0QXSXcrt8NGqjEBg=";
   };
 
   nativeBuildInputs = [
@@ -63,12 +75,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildPhase = ''
     runHook preBuild
-    pnpm rebuild
+    pnpm --filter='!aurral-desktop' rebuild
     pnpm --filter aurral-frontend run build
+    pnpm run build:backend
     runHook postBuild
   '';
 
   env.VITE_APP_VERSION = finalAttrs.version;
+  # Prevent scripts from fetching the omitted desktop dependencies.
+  env.pnpm_config_verify_deps_before_run = "false";
   env.LD_LIBRARY_PATH = lib.makeLibraryPath [ sqlite ];
   env.FONTCONFIG_FILE = makeFontsConf {
     fontDirectories = [
@@ -117,7 +132,11 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir $out/bin
     cat > $out/bin/aurral <<EOL
     #!${runtimeShell} -e
+
+    # Match upstream Dockerfile malloc settings.
     export LD_PRELOAD=${lib.getLib jemalloc}/lib/libjemalloc.so
+    export MALLOC_CONF="\''${MALLOC_CONF:-narenas:2,background_thread:true,dirty_decay_ms:1000,muzzy_decay_ms:0}"
+
     export LD_LIBRARY_PATH=${
       lib.makeLibraryPath [
         sqlite
@@ -139,7 +158,7 @@ stdenv.mkDerivation (finalAttrs: {
         exec node $out/lib/aurral/backend/scripts/resetAdminPassword.ts "\$@"
         ;;
         server|"")
-        exec node --max-semi-space-size=4 $out/lib/aurral/backend/server.ts
+        exec node --max-semi-space-size=4 --optimize-for-size $out/lib/aurral/backend/dist/server.mjs
         ;;
         -h|--help|*)
         echo "Usage: (server|resetAdminPassword)"
