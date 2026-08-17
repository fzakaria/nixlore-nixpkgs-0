From: "Adam Thompson-Sharpe" <adamthompsonsharpe@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] umple-lsp: fix linker mismatch
Date: Mon, 17 Aug 2026 23:48:31 +0000
Message-ID: <553753.patch.eab305b472d3@nixpkgs.nixlore.dev>
In-Reply-To: <553753@nixpkgs.nixlore.dev>
References: <553753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553753/commits/eab305b472d3262e9c296f6f10d5c502f1e5726f
X-GitHub-Login: MysteryBlokHed
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/um/umple-lsp/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/um/umple-lsp/package.nix b/pkgs/by-name/um/umple-lsp/package.nix
index e564a15c6aaf..a9f26473dd21 100644
--- a/pkgs/by-name/um/umple-lsp/package.nix
+++ b/pkgs/by-name/um/umple-lsp/package.nix
@@ -15,6 +15,11 @@ let
   # tree-sitter needs a wasi32 clang available at `bin/clang`
   wasi32cc = lib.getExe pkgsCross.wasi32.stdenv.cc;
   wasi-sdk = linkFarm "wasi-sdk" { "bin/clang" = wasi32cc; };
+  # tree-sitter invokes clang with `--target=wasm32-unknown-wasi`, so clang looks
+  # for an unprefixed `wasm-ld` instead of the prefixed one that the cross bintools ship
+  wasm-ld = linkFarm "wasm-ld" {
+    "bin/wasm-ld" = lib.getExe' pkgsCross.wasi32.buildPackages.llvmPackages.lld "wasm-ld";
+  };
 in
 buildNpmPackage (finalAttrs: {
   pname = "umple-lsp";
@@ -43,6 +48,7 @@ buildNpmPackage (finalAttrs: {
     nodejs
     pkgsCross.wasi32.stdenv.cc.bintools
     tree-sitter
+    wasm-ld
   ];
 
   # Stop tree-sitter from trying to fetch its own wasi-sdk
