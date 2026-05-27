From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: remove broken web UI support patching
Date: Wed, 27 May 2026 14:57:07 +0000
Message-ID: <524879.patch.efe1299023db@nixpkgs.nixlore.dev>
In-Reply-To: <524879@nixpkgs.nixlore.dev>
References: <524879@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524879/commits/efe1299023db4c535a8890626ec33ee0928e46fc
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While this does not make the web UI work out of the box, it does fix
the build and allow using the playground with prebuilt grammars, as
well as building grammars for wasm with either an environment where
the auto-downloaded SDK works or by setting TREE_SITTER_WASI_SDK_PATH
appropriately (I set it to the output path of
pkgsCross.wasi32.stdenv.cc).
---
 pkgs/by-name/tr/tree-sitter/package.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 1ae410255fc0..4f22ac8f5e85 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -151,14 +151,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ];
 
   postPatch =
-    lib.optionalString webUISupport ''
-      substituteInPlace cli/loader/src/lib.rs \
-          --replace-fail 'let emcc_name = if cfg!(windows) { "emcc.bat" } else { "emcc" };' 'let emcc_name = "${lib.getExe' emscripten "emcc"}";'
-    ''
     # when building on static platforms:
     # 1. remove the `libtree-sitter.$(SOEXT)` step from `all`
     # 2. remove references to shared object files in the Makefile
-    + lib.optionalString stdenv.hostPlatform.isStatic ''
+    lib.optionalString stdenv.hostPlatform.isStatic ''
       substituteInPlace ./Makefile \
           --replace-fail 'all: libtree-sitter.a libtree-sitter.$(SOEXT) tree-sitter.pc' 'all: libtree-sitter.a tree-sitter.pc'
       sed -i '/^install:/,/^[^[:space:]]/ { /$(SOEXT/d; }' ./Makefile
