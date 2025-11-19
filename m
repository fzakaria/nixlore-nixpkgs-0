From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ollama: add frontend build support to fix missing app/dist
Date: Wed, 19 Nov 2025 23:13:44 +0000
Message-ID: <463322.patch.1ea9b6337cfc@nixpkgs.nixlore.dev>
In-Reply-To: <463322@nixpkgs.nixlore.dev>
References: <463322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463322/commits/1ea9b6337cfc35cbfb761e28ae00fecb8abae534
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ol/ollama/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/ol/ollama/package.nix b/pkgs/by-name/ol/ollama/package.nix
index a386c5a81dca..2999afd62709 100644
--- a/pkgs/by-name/ol/ollama/package.nix
+++ b/pkgs/by-name/ol/ollama/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildGoModule,
   fetchFromGitHub,
+  fetchNpmDeps,
   buildEnv,
   makeBinaryWrapper,
   stdenv,
@@ -10,6 +11,8 @@
 
   cmake,
   gitMinimal,
+  nodejs,
+  npmHooks,
   clblast,
   libdrm,
   rocmPackages,
@@ -36,6 +39,7 @@
   config,
   # one of `[ null false "rocm" "cuda" "vulkan" ]`
   acceleration ? null,
+  withUi ? stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isWindows,
 }:
 
 assert builtins.elem acceleration [
@@ -147,6 +151,13 @@ goBuild (finalAttrs: {
 
   vendorHash = "sha256-rKRRcwmon/3K2bN7iQaMap5yNYKMCZ7P0M1C2hv4IlQ=";
 
+  npmDeps = lib.mkIf withUi (fetchNpmDeps {
+    src = "${finalAttrs.src}/app/ui/app";
+    hash = "sha256-VokHB501c8GJVqPcBEN+x3lOR161e4VCPg1ggbNJCP0=";
+  });
+
+  npmRoot = lib.mkIf withUi "app/ui/app";
+
   env =
     lib.optionalAttrs enableRocm {
       ROCM_PATH = rocmPath;
@@ -162,6 +173,10 @@ goBuild (finalAttrs: {
     cmake
     gitMinimal
   ]
+  ++ lib.optionals withUi [
+    nodejs
+    npmHooks.npmConfigHook
+  ]
   ++ lib.optionals enableRocm [
     rocmPackages.llvm.bintools
     rocmLibs
@@ -211,6 +226,13 @@ goBuild (finalAttrs: {
 
     in
     ''
+      ${lib.optionalString withUi ''
+        # Build the frontend UI (required before Go build due to embed directive)
+        pushd app/ui/app
+        npm run build
+        popd
+      ''}
+
       cmake -B build \
         -DCMAKE_SKIP_BUILD_RPATH=ON \
         -DCMAKE_BUILD_WITH_INSTALL_RPATH=ON \
