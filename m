From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] tree-sitter: fix webUI build for 0.26.x
Date: Tue, 19 May 2026 14:38:26 +0000
Message-ID: <521961.patch.5d0dced01e96@nixpkgs.nixlore.dev>
In-Reply-To: <521961@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961/commits/5d0dced01e96ba2b2b373952b07b401037414321
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The emcc substitution moved to crates/xtask/src/build_wasm.rs, and
build-wasm now requires TREE_SITTER_WASI_SDK_PATH instead of bundling
the wasi-sdk.
---
 pkgs/by-name/tr/tree-sitter/package.nix | 9 +++++++++
 1 file changed, 9 insertions(+)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index aa843a73ed70..70579e4192d1 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -18,6 +18,8 @@
   substitute,
   installShellFiles,
   buildPackages,
+  pkgsCross,
+  makeBinaryWrapper,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   webUISupport ? false,
@@ -133,6 +135,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   nativeBuildInputs = [
     rustPlatform.bindgenHook
     which
+    makeBinaryWrapper
   ]
   ++ lib.optionals webUISupport [
     emscripten
@@ -170,6 +173,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preBuild = lib.optionalString webUISupport ''
     mkdir -p .emscriptencache
     export EM_CACHE=$(pwd)/.emscriptencache
+    export TREE_SITTER_WASI_SDK_PATH=${pkgsCross.wasi32.stdenv.cc}
     cargo run --package xtask -- build-wasm --debug
   '';
 
@@ -193,6 +197,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --fish "${buildPackages.tree-sitter}"/share/fish/*/*
   '';
 
+  postFixup = ''
+    wrapProgram $out/bin/tree-sitter \
+      --set-default TREE_SITTER_WASI_SDK_PATH ${pkgsCross.wasi32.stdenv.cc}
+  '';
+
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
   doCheck = false;
 
