From: "JuliusFreudenberger" <julius+git@jfreudenberger.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] teleport: Restructure wasm build process
Date: Thu, 10 Dec 2026 21:41:25 +0000
Message-ID: <600511.patch.ad4862dcefe5@nixpkgs.nixlore.dev>
In-Reply-To: <600511@nixpkgs.nixlore.dev>
References: <600511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600511/commits/ad4862dcefe5897ebd75c35c21260ba867d9dcfd
X-GitHub-Login: JuliusFreudenberger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Now follows upstream's Makefile more closely.
Instead of wasm-pack, the new process uses cargo, wasm-opt and
wasm-bindgen directly.
The resulting wasm file can be used with a mock package.json, which is
copied from upstream' Makefile, in the vite build.
---
 pkgs/build-support/teleport/default.nix       | 24 ++++++++++++-------
 .../disable-wasm-opt-for-ironrdp.patch        | 15 ------------
 .../teleport/ironrdp-package-json.patch       | 14 +++++++++++
 3 files changed, 29 insertions(+), 24 deletions(-)
 delete mode 100644 pkgs/build-support/teleport/disable-wasm-opt-for-ironrdp.patch
 create mode 100644 pkgs/build-support/teleport/ironrdp-package-json.patch

diff --git a/pkgs/build-support/teleport/default.nix b/pkgs/build-support/teleport/default.nix
index 9f05860159d3..29cee5e12254 100644
--- a/pkgs/build-support/teleport/default.nix
+++ b/pkgs/build-support/teleport/default.nix
@@ -1,6 +1,7 @@
 {
   lib,
   rustPlatform,
+  llvmPackages,
   fetchFromGitHub,
   fetchpatch,
   makeWrapper,
@@ -107,11 +108,10 @@ let
       rustc.llvmPackages.lld
       rustPlatform.cargoSetupHook
       wasm-bindgen-cli
-      wasm-pack
     ];
 
     patches = [
-      ./disable-wasm-opt-for-ironrdp.patch
+      ./ironrdp-package-json.patch
     ];
 
     configurePhase = ''
@@ -125,17 +125,23 @@ let
     buildPhase = ''
       PATH=$PATH:$PWD/node_modules/.bin
 
-      pushd web/packages
-      pushd shared
-      # https://github.com/gravitational/teleport/blob/6b91fe5bbb9e87db4c63d19f94ed4f7d0f9eba43/web/packages/teleport/README.md?plain=1#L18-L20
-      RUST_MIN_STACK=16777216 wasm-pack build ./libs/ironrdp --target web --mode no-install
-      popd
-      pushd teleport
+      export CARGO_WASM_TARGET=wasm32-unknown-unknown
+      RUSTFLAGS='--cfg getrandom_backend="wasm_js"' cargo build --package ironrdp --lib --target $CARGO_WASM_TARGET --release
+      wasm-opt target/$CARGO_WASM_TARGET/release/ironrdp.wasm -o target/$CARGO_WASM_TARGET/release/ironrdp.wasm -O
+      wasm-bindgen target/$CARGO_WASM_TARGET/release/ironrdp.wasm --out-dir web/packages/shared/libs/ironrdp/pkg --typescript --target web
+      pushd web/packages/teleport
       vite build
       popd
-      popd
     '';
 
+    dontCargoUseSystemLibs = true;
+    CC_wasm32_unknown_unknown = "${llvmPackages.clang-unwrapped}/bin/clang";
+    AR_wasm32_unknown_unknown = "${llvmPackages.bintools-unwrapped}/bin/llvm-ar";
+    hardeningDisable = [
+      "zerocallusedregs"
+      "stackprotector"
+    ];
+
     installPhase = ''
       mkdir -p $out
       cp -R webassets/. $out
diff --git a/pkgs/build-support/teleport/disable-wasm-opt-for-ironrdp.patch b/pkgs/build-support/teleport/disable-wasm-opt-for-ironrdp.patch
deleted file mode 100644
index 05ecdb6f78cb..000000000000
--- a/pkgs/build-support/teleport/disable-wasm-opt-for-ironrdp.patch
+++ /dev/null
@@ -1,15 +0,0 @@
-# Based on https://github.com/gravitational/teleport/commit/994890fb05360b166afd981312345a4cf01bc422.patch?full_index=1
-diff --git a/web/packages/shared/libs/ironrdp/Cargo.toml b/web/packages/shared/libs/ironrdp/Cargo.toml
-index 4252ba95372bdab9a1e2f74e164e303bedd5eee8..4c203290984223564f50ee775a137e86f3c2ddf0 100644
---- a/web/packages/shared/libs/ironrdp/Cargo.toml
-+++ b/web/packages/shared/libs/ironrdp/Cargo.toml
-@@ -7,6 +7,9 @@ publish.workspace = true
- 
- # See more keys and their definitions at https://doc.rust-lang.org/cargo/reference/manifest.html
- 
-+[package.metadata.wasm-pack.profile.release]
-+wasm-opt = false
-+
- [lib]
- crate-type = ["cdylib"]
- 
diff --git a/pkgs/build-support/teleport/ironrdp-package-json.patch b/pkgs/build-support/teleport/ironrdp-package-json.patch
new file mode 100644
index 000000000000..c335f6b0aca1
--- /dev/null
+++ b/pkgs/build-support/teleport/ironrdp-package-json.patch
@@ -0,0 +1,14 @@
+diff --git a/web/packages/shared/libs/ironrdp/pkg/package.json b/web/packages/shared/libs/ironrdp/pkg/package.json
+new file mode 100644
+index 00000000000..e33750fc5d5
+--- /dev/null
++++ b/web/packages/shared/libs/ironrdp/pkg/package.json
+@@ -0,0 +1,8 @@
++{
++  "name": "ironrdp",
++  "version": "0.1.0",
++  "module": "ironrdp.js",
++  "types": "ironrdp.d.ts",
++  "files": ["ironrdp_bg.wasm","ironrdp.js","ironrdp.d.ts"],
++  "sideEffects": ["./snippets/*"]
++}
