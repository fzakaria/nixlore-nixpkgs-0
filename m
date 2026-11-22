From: "uncenter" <uncenter@uncenter.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] tree-sitter: enable wasm build support with `webUISupport`
Date: Sun, 22 Nov 2026 03:05:44 +0000
Message-ID: <591571.patch.3d4fff92fb02@nixpkgs.nixlore.dev>
In-Reply-To: <591571@nixpkgs.nixlore.dev>
References: <591571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591571/commits/3d4fff92fb0229d3911c4e5af13c29b97bfe33e1
X-GitHub-Login: uncenter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `tree-sitter playground` command depends on building the grammar to
wasm first with `tree-sitter build --wasm`; the `webUISupport` option
needs to wrap the program to support building as wasm. This is done by
using existing logic from the `wasmSupport` option, moved under
`wasmBuildSupport` and enabled when either `wasmSupport` or
`webUISupport` is needed.
---
 pkgs/by-name/tr/tree-sitter/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 9f37aec7c971..5a157465761c 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -34,6 +34,9 @@
   enableStatic ? stdenv.hostPlatform.isStatic,
   wasmSupport ? false,
   webUISupport ? false,
+  # Wrap program with wasi-sdk, binaryen, and lld to support building grammars to wasm (`tree-sitter build --wasm`).
+  # Necessary for webUISupport as `tree-sitter playground` requires building the wasm grammar.
+  wasmBuildSupport ? wasmSupport || webUISupport,
 }:
 
 let
@@ -190,6 +193,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals wasmSupport [
     cmake
+  ]
+  ++ lib.optionals wasmBuildSupport [
     makeWrapper
   ]
   ++ lib.optionals webUISupport [
@@ -260,10 +265,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     make install PREFIX=$out LIBDIR=$lib/lib INCLUDEDIR=$dev/include
   ''
-  # supply the nix paths for the Wasi SDK & `wasm-opt`: https://tree-sitter.github.io/tree-sitter/6-contributing.html#wasm-stdlib
-  # lld is required for the linker phase in `tree-sitter build --wasm`
   + lib.optionalString wasmSupport ''
     cmake --install $cmakeBuildDir
+  ''
+  # supply the nix paths for the Wasi SDK & `wasm-opt`: https://tree-sitter.github.io/tree-sitter/6-contributing.html#wasm-stdlib
+  # lld is required for the linker phase in `tree-sitter build --wasm`
+  + lib.optionalString wasmBuildSupport ''
     wrapProgram $out/bin/tree-sitter \
       --set-default TREE_SITTER_BINARYEN_PATH "${binaryen}" \
       --set-default TREE_SITTER_WASI_SDK_PATH "${wasiSdk}" \
