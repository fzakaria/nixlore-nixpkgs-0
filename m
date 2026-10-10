From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] tree-sitter: split into multiple-output derivation
Date: Sat, 10 Oct 2026 23:57:27 +0000
Message-ID: <572638.patch.c5efe1ac56b3@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638/commits/c5efe1ac56b3d5a16df4f8bfc182715e5d60966f
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The previous commit sets up the WASM environment for the binary, which
is required when using `tree-sitter build --wasm`, but this also
introduces the wrapper binaries, if one only uses the shared library
(e.g. for neovim):
> Closure size: 8 -> 36 (29 paths added, 1 paths removed, delta +28, disk usage +1.6GiB).

This commit splits it into a multiple-output derivation, which actually
shrinks the dependency of the closure when just the library is used:

> Closure size: 8 -> 8 (1 paths added, 1 paths removed, delta +0, disk usage -12.1MiB).
---
 pkgs/by-name/tr/tree-sitter/package.nix | 30 ++++++++++++++++++++-----
 1 file changed, 24 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index d7d8f012a37b..8db616dfcd71 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -21,6 +21,7 @@
   installShellFiles,
   buildPackages,
   cmake,
+  validatePkgConfig,
   # dependencies for wasmSupport
   wasmtime_48,
   binaryen,
@@ -165,6 +166,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   cargoBuildFeatures = lib.optionals wasmSupport [ "wasm" ];
 
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
   buildInputs = [
     installShellFiles
   ]
@@ -176,6 +183,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
   nativeBuildInputs = [
     rustPlatform.bindgenHook
+    validatePkgConfig
     which
   ]
   ++ lib.optionals wasmSupport [
@@ -199,7 +207,17 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch =
-    lib.optionalString webUISupport ''
+    # tree-sitter tries to concatenate $libdir/$includedir to $prefix,
+    # having multiple outputs on different paths requires patching this.
+    ''
+      substituteInPlace lib/tree-sitter.pc.in \
+          --replace-fail 'libdir=''${prefix}/@CMAKE_INSTALL_LIBDIR@' 'libdir=@CMAKE_INSTALL_FULL_LIBDIR@' \
+          --replace-fail 'includedir=''${prefix}/@CMAKE_INSTALL_INCLUDEDIR@' 'includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@'
+      substituteInPlace ./Makefile \
+          --replace-fail 's|@CMAKE_INSTALL_LIBDIR@|$(LIBDIR:$(PREFIX)/%=%)|' 's|@CMAKE_INSTALL_FULL_LIBDIR@|$(LIBDIR)|' \
+          --replace-fail 's|@CMAKE_INSTALL_INCLUDEDIR@|$(INCLUDEDIR:$(PREFIX)/%=%)|' 's|@CMAKE_INSTALL_FULL_INCLUDEDIR@|$(INCLUDEDIR)|'
+    ''
+    + lib.optionalString webUISupport ''
       substituteInPlace crates/xtask/src/build_wasm.rs \
           --replace-fail 'let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };' 'let emcc_name = "${lib.getExe' emscripten "emcc"}";'
     ''
@@ -224,8 +242,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
     (lib.cmakeBool "TREE_SITTER_FEATURE_WASM" true)
     (lib.cmakeFeature "WASMTIME_INCLUDE_DIR" "${lib.getDev wasmtime_48}/include")
     (lib.cmakeFeature "WASMTIME_LIBRARY" "${lib.getLib wasmtime_48}/lib/libwasmtime${stdenv.hostPlatform.extensions.library}")
-    (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
-    (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
+    (lib.cmakeFeature "CMAKE_INSTALL_FULL_INCLUDEDIR" "${placeholder "dev"}/include")
+    (lib.cmakeFeature "CMAKE_INSTALL_FULL_LIBDIR" "${placeholder "lib"}/lib")
   ];
 
   # Compile web assembly with emscripten. The --debug flag prevents us from
@@ -238,7 +256,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   postInstall = ''
-    PREFIX=$out make install
+    make install PREFIX=$out LIBDIR=$lib/lib INCLUDEDIR=$dev/include
   ''
   # supply the nix paths for the Wasi SDK & `wasm-opt`: https://tree-sitter.github.io/tree-sitter/6-contributing.html#wasm-stdlib
   # lld is required for the linker phase in `tree-sitter build --wasm`
@@ -250,8 +268,8 @@ rustPlatform.buildRustPackage (finalAttrs: {
       --prefix PATH : "${lib.makeBinPath [ llvmPackages.lld ]}"
   ''
   + ''
-    ${lib.optionalString (!enableShared) "rm -f $out/lib/*.so{,.*}"}
-    ${lib.optionalString (!enableStatic) "rm -f $out/lib/*.a"}
+    ${lib.optionalString (!enableShared) "rm -f $lib/lib/*.so{,.*}"}
+    ${lib.optionalString (!enableStatic) "rm -f $lib/lib/*.a"}
 
     mv docs/src/assets/schemas/config.schema.json $out/
   ''
