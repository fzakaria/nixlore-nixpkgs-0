From: "bgl gwyng" <bgl@gwyng.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] tree-sitter: use WASI wasm-ld wrapper
Date: Tue, 19 May 2026 14:38:28 +0000
Message-ID: <521961.patch.63a8845c28ed@nixpkgs.nixlore.dev>
In-Reply-To: <521961@nixpkgs.nixlore.dev>
References: <521961@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521961/commits/63a8845c28ed716742ce530a68f339d70d3e7bb3
X-GitHub-Login: bglgwyng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 1a53eec0d5a6..5d62cc51eff6 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -20,7 +20,6 @@
   buildPackages,
   pkgsCross,
   makeBinaryWrapper,
-  lld,
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   webUISupport ? false,
@@ -112,6 +111,16 @@ let
 
   allGrammars = lib.filter (p: !(p.meta.broken or false)) (lib.attrValues builtGrammars);
 
+  wasiSdk = pkgsCross.wasi32.stdenv.cc;
+
+  wasiLinker = linkFarm "tree-sitter-wasi-linker" [
+    {
+      # Clang's wasm target looks for this unprefixed linker name.
+      name = "bin/wasm-ld";
+      path = "${wasiSdk.bintools.bintools}/bin/wasm32-unknown-wasi-wasm-ld";
+    }
+  ];
+
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tree-sitter";
@@ -174,7 +183,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   preBuild = lib.optionalString webUISupport ''
     mkdir -p .emscriptencache
     export EM_CACHE=$(pwd)/.emscriptencache
-    export TREE_SITTER_WASI_SDK_PATH=${pkgsCross.wasi32.stdenv.cc}
+    export TREE_SITTER_WASI_SDK_PATH=${wasiSdk}
     cargo run --package xtask -- build-wasm --debug
   '';
 
@@ -200,8 +209,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/tree-sitter \
-      --set-default TREE_SITTER_WASI_SDK_PATH ${pkgsCross.wasi32.stdenv.cc} \
-      --prefix PATH : ${lib.makeBinPath [ lld ]}
+      --set-default TREE_SITTER_WASI_SDK_PATH ${wasiSdk} \
+      --prefix PATH : ${lib.makeBinPath [ wasiLinker ]}
   '';
 
   # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
