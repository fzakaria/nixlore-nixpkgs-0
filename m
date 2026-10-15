From: "loner" <2788892716@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] qwen-code: 0.25.1 -> 0.25.2
Date: Thu, 15 Oct 2026 21:25:40 +0000
Message-ID: <574614.patch.9ce5995dd78a@nixpkgs.nixlore.dev>
In-Reply-To: <574614@nixpkgs.nixlore.dev>
References: <574614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574614/commits/9ce5995dd78ac99c811e09f8816bc4866e4c7dab
X-GitHub-Login: lonerOrz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/qw/qwen-code/package.nix | 32 +++++++++++++++------------
 1 file changed, 18 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/qw/qwen-code/package.nix b/pkgs/by-name/qw/qwen-code/package.nix
index 1d491f241d3e..fc0255bffe90 100644
--- a/pkgs/by-name/qw/qwen-code/package.nix
+++ b/pkgs/by-name/qw/qwen-code/package.nix
@@ -1,7 +1,7 @@
 {
   lib,
   stdenvNoCC,
-  nodejs,
+  buildNpmPackage,
   pnpm_11,
   fetchPnpmDeps,
   pnpmConfigHook,
@@ -68,17 +68,18 @@ let
 
   pnpm = pnpm_11;
 in
-stdenvNoCC.mkDerivation (finalAttrs: {
+buildNpmPackage (finalAttrs: {
   pname = "qwen-code";
-  version = "0.25.1";
+  version = "0.25.2";
 
   src = fetchFromGitHub {
     owner = "QwenLM";
     repo = "qwen-code";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BEm9/J7GoskP4Uz1gayThPcnON2czQm5KzRLbdSodm0=";
+    hash = "sha256-crufwI1lqxrHWfAK5omq44m48osrCXtAEn6Gwaw5o04=";
   };
 
+  npmDeps = null;
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs)
       pname
@@ -87,13 +88,15 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 4;
-    hash = "sha256-CZcGdh3LOVGm9adJIJzBoQq8oRfKK37i/v0neb/io6o=";
+    hash = "sha256-6mzPUw8TMvZe72qSgiFXTJZB3ECEjw0b8HEVrPLVQt4=";
   };
+  npmConfigHook = pnpmConfigHook;
+  dontNpmPrune = true;
+
+  env.CI = true;
 
   nativeBuildInputs = [
-    nodejs
     pnpm
-    pnpmConfigHook
     pkg-config
     git
   ]
@@ -106,7 +109,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     ripgrep
     glib
     libsecret
-    nodejs
   ];
 
   # replace with local pnpm to avoid fetching.
@@ -115,8 +117,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
       --replace-fail 'corepack pnpm' 'pnpm'
   '';
 
-  env.CI = true;
-
   buildPhase = ''
     runHook preBuild
 
@@ -174,18 +174,22 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   doInstallCheck = true;
   nativeInstallCheckInputs = [ versionCheckHook ];
 
-  strictDeps = true;
-
   passthru.updateScript = nix-update-script { };
 
   meta = {
+    changelog = "https://github.com/QwenLM/qwen-code/releases";
     description = "Coding agent that lives in digital world";
     homepage = "https://github.com/QwenLM/qwen-code";
-    mainProgram = "qwen";
     license = lib.licenses.asl20;
-    platforms = lib.platforms.all;
+    mainProgram = "qwen";
     maintainers = with lib.maintainers; [
       lonerOrz
     ];
+    platforms = lib.platforms.all;
+    sourceProvenance = with lib.sourceTypes; [
+      fromSource
+      binaryNativeCode
+      binaryBytecode
+    ];
   };
 })
