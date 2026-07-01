From: "Sam Pointon" <sampointon@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] systems: also rename pkgsCross.wasi32, leaving aliases
Date: Wed, 01 Jul 2026 13:35:06 +0000
Message-ID: <537429.patch.bd6051aa5f85@nixpkgs.nixlore.dev>
In-Reply-To: <537429@nixpkgs.nixlore.dev>
References: <537429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537429/commits/bd6051aa5f850e4f9ff80d6c86201e9337c3bad3
X-GitHub-Login: sepointon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 doc/languages-frameworks/neovim.section.md        | 6 +++---
 doc/languages-frameworks/rust.section.md          | 2 +-
 lib/systems/examples.nix                          | 7 ++++++-
 nixos/tests/systemd-binfmt.nix                    | 2 +-
 pkgs/build-support/build-mozilla-mach/default.nix | 6 +++---
 pkgs/by-name/ex/extism-js/package.nix             | 4 ++--
 pkgs/by-name/tr/tree-sitter/grammars/README.md    | 4 ++--
 pkgs/by-name/ze/zellij/plugins/rust/default.nix   | 2 +-
 pkgs/top-level/release-cross.nix                  | 4 +++-
 9 files changed, 22 insertions(+), 15 deletions(-)

diff --git a/doc/languages-frameworks/neovim.section.md b/doc/languages-frameworks/neovim.section.md
index 5846417eb0a0..164ebd163807 100644
--- a/doc/languages-frameworks/neovim.section.md
+++ b/doc/languages-frameworks/neovim.section.md
@@ -267,13 +267,13 @@ You can install the standalone parsers and queries directly without installing `
 ### Treesitter setup using WASM parsers and queries {#neovim-plugin-treesitter-wasm}
 
 Neovim can load WASM parsers when it is built with Wasmtime support.
-In nixpkgs, WASM parser plugins are available from the `wasi32` cross package set:
+In nixpkgs, WASM parser plugins are available from the `wasm32-wasip1` cross package set:
 
 ```nix
 (pkgs.wrapNeovim (pkgs.neovim-unwrapped.override { wasmSupport = true; }) {
   configure = {
     packages.myPlugins =
-      with pkgs.pkgsCross.wasi32.vimPlugins;
+      with pkgs.pkgsCross.wasm32-wasip1.vimPlugins;
       let
         # Select the grammars you need
         treesitter-grammars = with nvim-treesitter-parsers; [
@@ -296,7 +296,7 @@ In nixpkgs, WASM parser plugins are available from the `wasi32` cross package se
 
 Do not install both native and WASM parsers for the same language.
 For example, installing both `pkgs.vimPlugins.nvim-treesitter-parsers.nix` and
-`pkgs.pkgsCross.wasi32.vimPlugins.nvim-treesitter-parsers.nix` is invalid because Neovim
+`pkgs.pkgsCross.wasm32-wasip1.vimPlugins.nvim-treesitter-parsers.nix` is invalid because Neovim
 loads the first `parser/nix.*` found on `runtimepath`.
 
 Use `:checkhealth vim.treesitter` to verify Nix-managed WASM parsers.
diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
index b700dde1c27c..f6d798ff6cee 100644
--- a/doc/languages-frameworks/rust.section.md
+++ b/doc/languages-frameworks/rust.section.md
@@ -739,7 +739,7 @@ stdenv.mkDerivation (finalAttrs: {
 ### Compiling `wasm32-wasip1` package {#compiling-wasm32-wasip1-package}
 
 ```nix
-pkgsCross.wasi32.callPackage (
+pkgsCross.wasm32-wasip1.callPackage (
   {
     fetchFromGitHub,
     rustPlatform,
diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
index 1a88d1605ebc..d0eac0eb030a 100644
--- a/lib/systems/examples.nix
+++ b/lib/systems/examples.nix
@@ -443,7 +443,12 @@ rec {
   # WASM
   #
 
-  # For historical reasons, Nixpkgs's wasi32 (i.e., without a revision number) corresponds to WASI p1.
+  wasm32-wasip1 = {
+    config = "wasm32-unknown-wasip1";
+    useLLVM = true;
+  };
+
+  # Historical-reasons alias for wasm32-wasip1.
   wasi32 = {
     config = "wasm32-unknown-wasip1";
     useLLVM = true;
diff --git a/nixos/tests/systemd-binfmt.nix b/nixos/tests/systemd-binfmt.nix
index c062acbde10d..7ac4df5ff479 100644
--- a/nixos/tests/systemd-binfmt.nix
+++ b/nixos/tests/systemd-binfmt.nix
@@ -121,7 +121,7 @@ in
             set -euo pipefail
             mkdir -p /tmp/chroot
             cp ${lib.getExe' pkgs.pkgsCross.aarch64-multiplatform.pkgsStatic.busybox "busybox"} /tmp/chroot/busybox
-            cp ${lib.getExe pkgs.pkgsCross.wasi32.yaml2json} /tmp/chroot/yaml2json # wasi binaries that build are hard to come by
+            cp ${lib.getExe pkgs.pkgsCross.wasm32-wasip1.yaml2json} /tmp/chroot/yaml2json # wasi binaries that build are hard to come by
             chroot /tmp/chroot /busybox uname -m | grep aarch64
             echo 42 | chroot /tmp/chroot /yaml2json | grep 42
           '')
diff --git a/pkgs/build-support/build-mozilla-mach/default.nix b/pkgs/build-support/build-mozilla-mach/default.nix
index 277c6a83f25f..566d1f1a3a75 100644
--- a/pkgs/build-support/build-mozilla-mach/default.nix
+++ b/pkgs/build-support/build-mozilla-mach/default.nix
@@ -246,7 +246,7 @@ let
   # We only link c++ libs here, our compiler wrapper can find wasi libc and crt itself.
   wasiSysRoot = runCommand "wasi-sysroot" { } ''
     mkdir -p $out/lib/wasm32-wasip1
-    for lib in ${pkgsCross.wasi32.llvmPackages.libcxx}/lib/*; do
+    for lib in ${pkgsCross.wasm32-wasip1.llvmPackages.libcxx}/lib/*; do
       ln -s $lib $out/lib/wasm32-wasip1
     done
   '';
@@ -426,8 +426,8 @@ buildStdenv.mkDerivation {
     export MACH_BUILD_PYTHON_NATIVE_PACKAGE_SOURCE=system
 
     # RBox WASM Sandboxing
-    export WASM_CC=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}cc
-    export WASM_CXX=${pkgsCross.wasi32.stdenv.cc}/bin/${pkgsCross.wasi32.stdenv.cc.targetPrefix}c++
+    export WASM_CC=${pkgsCross.wasm32-wasip1.stdenv.cc}/bin/${pkgsCross.wasm32-wasip1.stdenv.cc.targetPrefix}cc
+    export WASM_CXX=${pkgsCross.wasm32-wasip1.stdenv.cc}/bin/${pkgsCross.wasm32-wasip1.stdenv.cc.targetPrefix}c++
   ''
   + lib.optionalString pgoSupport ''
     if [ -e "$TMPDIR/merged.profdata" ]; then
diff --git a/pkgs/by-name/ex/extism-js/package.nix b/pkgs/by-name/ex/extism-js/package.nix
index 05cbad45f4ce..748f126bc823 100644
--- a/pkgs/by-name/ex/extism-js/package.nix
+++ b/pkgs/by-name/ex/extism-js/package.nix
@@ -12,7 +12,7 @@
 }:
 
 let
-  inherit (pkgsCross.wasi32) extism-js-core;
+  inherit (pkgsCross.wasm32-wasip1) extism-js-core;
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "extism-js";
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   # fs-set-times v0.20.3 uses #![feature]
   env.RUSTC_BOOTSTRAP = 1;
 
-  env.EXTISM_ENGINE_PATH = "${pkgsCross.wasi32.extism-js-core}/bin/js_pdk_core.wasm";
+  env.EXTISM_ENGINE_PATH = "${pkgsCross.wasm32-wasip1.extism-js-core}/bin/js_pdk_core.wasm";
   env.ZSTD_SYS_USE_PKG_CONFIG = true;
 
   cargoBuildFlags = [ "--package=js-pdk-cli" ];
diff --git a/pkgs/by-name/tr/tree-sitter/grammars/README.md b/pkgs/by-name/tr/tree-sitter/grammars/README.md
index c829bf6aaa2e..7357fd18fcad 100644
--- a/pkgs/by-name/tr/tree-sitter/grammars/README.md
+++ b/pkgs/by-name/tr/tree-sitter/grammars/README.md
@@ -165,10 +165,10 @@ builtins.attrValues pkgs.tree-sitter-grammars.derivations
 ## Building WebAssembly Parsers
 
 `buildGrammar` builds a native `$out/parser`.
-To build grammars as WebAssembly instead, use the `wasi32` cross package set, which installs `$out/parser.wasm`:
+To build grammars as WebAssembly instead, use the `wasm32-wasip1` cross package set, which installs `$out/parser.wasm`:
 
 ```nix
-pkgsCross.wasi32.tree-sitter.builtGrammars.tree-sitter-nix
+pkgsCross.wasm32-wasip1.tree-sitter.builtGrammars.tree-sitter-nix
 ```
 
 The Wasm build compiles `parser.c` and a C `scanner.c`.
diff --git a/pkgs/by-name/ze/zellij/plugins/rust/default.nix b/pkgs/by-name/ze/zellij/plugins/rust/default.nix
index 4de3f7567f85..37d4164a8c2e 100644
--- a/pkgs/by-name/ze/zellij/plugins/rust/default.nix
+++ b/pkgs/by-name/ze/zellij/plugins/rust/default.nix
@@ -1,7 +1,7 @@
 { pkgsCross, lib }:
 let
   root = ./.;
-  pkgs' = pkgsCross.wasi32;
+  pkgs' = pkgsCross.wasm32-wasip1;
 
   call = name: override (pkgs'.callPackage (root + "/${name}") { });
   override =
diff --git a/pkgs/top-level/release-cross.nix b/pkgs/top-level/release-cross.nix
index 13fda84028dd..52b383d9a8ef 100644
--- a/pkgs/top-level/release-cross.nix
+++ b/pkgs/top-level/release-cross.nix
@@ -123,7 +123,8 @@ let
     hello = nativePlatforms;
     tree-sitter.builtGrammars =
       mapAttrs (_: _: nativePlatforms)
-        (pkgsForCross systems.examples.wasi32 (builtins.head supportedSystems)).tree-sitter.builtGrammars;
+        (pkgsForCross systems.examples.wasm32-wasip1 (builtins.head supportedSystems))
+        .tree-sitter.builtGrammars;
     zlib = nativePlatforms;
   };
 
@@ -269,6 +270,7 @@ in
   android64 = mapTestOnCross systems.examples.aarch64-android-prebuilt linuxCommon;
   android32 = mapTestOnCross systems.examples.armv7a-android-prebuilt linuxCommon;
 
+  wasm32-wasip1 = mapTestOnCross systems.examples.wasm32-wasip1 wasiCommon;
   wasi32 = mapTestOnCross systems.examples.wasi32 wasiCommon;
 
   msp430 = mapTestOnCross systems.examples.msp430 embedded;
