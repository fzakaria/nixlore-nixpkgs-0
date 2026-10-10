From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] umple-lsp: fix build for new tree-sitter wasm setup
Date: Sat, 10 Oct 2026 23:57:28 +0000
Message-ID: <572638.patch.f806f7b71fbf@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638/commits/f806f7b71fbf32c8a1eb08c8b1b473d544942e92
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/um/umple-lsp/package.nix | 19 +------------------
 1 file changed, 1 insertion(+), 18 deletions(-)

diff --git a/pkgs/by-name/um/umple-lsp/package.nix b/pkgs/by-name/um/umple-lsp/package.nix
index a9f26473dd21..04cfa0351ebf 100644
--- a/pkgs/by-name/um/umple-lsp/package.nix
+++ b/pkgs/by-name/um/umple-lsp/package.nix
@@ -1,9 +1,7 @@
 {
   lib,
-  pkgsCross,
   buildNpmPackage,
   fetchFromGitHub,
-  linkFarm,
   versionCheckHook,
   jre_headless,
   nodejs,
@@ -11,16 +9,6 @@
   umple,
   withUmple ? true,
 }:
-let
-  # tree-sitter needs a wasi32 clang available at `bin/clang`
-  wasi32cc = lib.getExe pkgsCross.wasi32.stdenv.cc;
-  wasi-sdk = linkFarm "wasi-sdk" { "bin/clang" = wasi32cc; };
-  # tree-sitter invokes clang with `--target=wasm32-unknown-wasi`, so clang looks
-  # for an unprefixed `wasm-ld` instead of the prefixed one that the cross bintools ship
-  wasm-ld = linkFarm "wasm-ld" {
-    "bin/wasm-ld" = lib.getExe' pkgsCross.wasi32.buildPackages.llvmPackages.lld "wasm-ld";
-  };
-in
 buildNpmPackage (finalAttrs: {
   pname = "umple-lsp";
   version = "1.0.2";
@@ -46,14 +34,9 @@ buildNpmPackage (finalAttrs: {
 
   nativeBuildInputs = [
     nodejs
-    pkgsCross.wasi32.stdenv.cc.bintools
-    tree-sitter
-    wasm-ld
+    (tree-sitter.override { wasmSupport = true; })
   ];
 
-  # Stop tree-sitter from trying to fetch its own wasi-sdk
-  env.TREE_SITTER_WASI_SDK_PATH = wasi-sdk;
-
   dontNpmBuild = true;
 
   # Same process as the `build-grammar` script from package.json
