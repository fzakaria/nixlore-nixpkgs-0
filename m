From: "winston" <hey@winston.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] tree-sitter: fix static build
Date: Sat, 10 Oct 2026 23:57:25 +0000
Message-ID: <572638.patch.b3eac255e6a9@nixpkgs.nixlore.dev>
In-Reply-To: <572638@nixpkgs.nixlore.dev>
References: <572638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572638/commits/b3eac255e6a9f5fd6bff8e7e68f9d5106aa80d69
X-GitHub-Login: nekowinston
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index bd013edacf94..c1422e266dbe 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -192,7 +192,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     + lib.optionalString stdenv.hostPlatform.isStatic ''
       substituteInPlace ./Makefile \
           --replace-fail 'all: libtree-sitter.a libtree-sitter.$(SOEXT) tree-sitter.pc' 'all: libtree-sitter.a tree-sitter.pc'
-      sed -i '/^install:/,/^[^[:space:]]/ { /$(SOEXT/d; }' ./Makefile
+      sed -i '/^install:/,/^uninstall:/ { /$(SOEXT/d; }' ./Makefile
     ''
     # rquickjs-sys passes the raw rust target to clang, which does not know riscv64gc
     + lib.optionalString stdenv.hostPlatform.isRiscV64 ''
@@ -206,7 +206,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   cmakeFlags = lib.optionals wasmSupport [
     (lib.cmakeBool "TREE_SITTER_FEATURE_WASM" true)
     (lib.cmakeFeature "WASMTIME_INCLUDE_DIR" "${lib.getDev wasmtime_48}/include")
-    (lib.cmakeFeature "WASMTIME_LIBRARY" "${lib.getLib wasmtime_48}/lib/libwasmtime${stdenv.hostPlatform.extensions.sharedLibrary}")
+    (lib.cmakeFeature "WASMTIME_LIBRARY" "${lib.getLib wasmtime_48}/lib/libwasmtime${stdenv.hostPlatform.extensions.library}")
     (lib.cmakeFeature "CMAKE_INSTALL_INCLUDEDIR" "include")
     (lib.cmakeFeature "CMAKE_INSTALL_LIBDIR" "lib")
   ];
