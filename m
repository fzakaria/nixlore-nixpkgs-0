From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] tree-sitter: set up a `TREE_SITTER_WASI_SDK_PATH` with `wasmSupport = true;`
Date: Sat, 10 Oct 2026 23:57:26 +0000
Message-ID: <572638.patch.3e2a4a18b58f@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638/commits/3e2a4a18b58feee83011ef2ad095d33738d9c01d
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index c1422e266dbe..d7d8f012a37b 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -21,7 +21,14 @@
   installShellFiles,
   buildPackages,
   cmake,
+  # dependencies for wasmSupport
   wasmtime_48,
+  binaryen,
+  llvmPackages,
+  makeWrapper,
+  pkgsCross,
+  symlinkJoin,
+
   enableShared ? !stdenv.hostPlatform.isStatic,
   enableStatic ? stdenv.hostPlatform.isStatic,
   wasmSupport ? false,
@@ -131,7 +138,16 @@ let
   );
 
   isWasi = stdenv.hostPlatform.isWasi;
-
+  # create a `TREE_SITTER_WASI_SDK_PATH` environment where
+  # `clang -> wasm32-unknown-wasip1-clang` so tree-sitter can find it
+  wasiCC = pkgsCross.wasi32.stdenv.cc;
+  wasiSdk = symlinkJoin {
+    name = "wasi-sdk";
+    paths = [ wasiCC ];
+    postBuild = ''
+      ln -s ${wasiCC.targetPrefix}clang $out/bin/clang
+    '';
+  };
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tree-sitter";
@@ -164,6 +180,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ]
   ++ lib.optionals wasmSupport [
     cmake
+    makeWrapper
   ]
   ++ lib.optionals webUISupport [
     emscripten
@@ -223,8 +240,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   postInstall = ''
     PREFIX=$out make install
   ''
+  # supply the nix paths for the Wasi SDK & `wasm-opt`: https://tree-sitter.github.io/tree-sitter/6-contributing.html#wasm-stdlib
+  # lld is required for the linker phase in `tree-sitter build --wasm`
   + lib.optionalString wasmSupport ''
     cmake --install $cmakeBuildDir
+    wrapProgram $out/bin/tree-sitter \
+      --set-default TREE_SITTER_BINARYEN_PATH "${binaryen}" \
+      --set-default TREE_SITTER_WASI_SDK_PATH "${wasiSdk}" \
+      --prefix PATH : "${lib.makeBinPath [ llvmPackages.lld ]}"
   ''
   + ''
     ${lib.optionalString (!enableShared) "rm -f $out/lib/*.so{,.*}"}
