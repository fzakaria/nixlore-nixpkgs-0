From: "misuzu" <bakalolka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.orjson: update cross compilation patch and make it unconditional
Date: Tue, 10 Nov 2026 20:45:16 +0000
Message-ID: <586382.patch.3fb67eaa3378@nixpkgs.nixlore.dev>
In-Reply-To: <586382@nixpkgs.nixlore.dev>
References: <586382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586382/commits/3fb67eaa33785a2263862096dfab0539c2971f8e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../orjson/cross-arch-compat.patch            | 81 ++++++-------------
 .../python-modules/orjson/default.nix         |  4 +-
 2 files changed, 26 insertions(+), 59 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/cross-arch-compat.patch b/pkgs/development/python-modules/orjson/cross-arch-compat.patch
index ba09b83fc088..a77ce8895e87 100644
--- a/pkgs/development/python-modules/orjson/cross-arch-compat.patch
+++ b/pkgs/development/python-modules/orjson/cross-arch-compat.patch
@@ -1,59 +1,26 @@
-From 7e2adf4811f9109f1bb35d8da46f1d0cb7e53183 Mon Sep 17 00:00:00 2001
-From: FlashOnFire_ <flashonfire@proton.me>
-Date: Thu, 9 Jul 2026 09:27:58 +0200
-Subject: [PATCH] Fix cross-compilation by checking target arch in build.rs
-
-Previously, build.rs used #[cfg(target_arch)] attributes which check
-the host architecture where the build script runs, not the target
-being compiled for. This caused AVX-512 features to be incorrectly
-enabled when cross-compiling from x86_64 to other architectures like
-riscv64, leading to compilation errors.
-
-Now uses CARGO_CFG_TARGET_ARCH environment variable to correctly
-detect the target architecture during cross-compilation.
-
-Co-authored-by: DavHau <hsngrmpf+github@gmail.com>
----
- build.rs | 13 +++++++++----
- 1 file changed, 9 insertions(+), 4 deletions(-)
-
-diff --git a/build.rs b/build.rs
-index 09b723e..4093c9e 100644
---- a/build.rs
-+++ b/build.rs
-@@ -11,14 +11,20 @@ fn main() {
-     #[allow(unused_variables)]
-     let is_64_bit_python = matches!(python_config.pointer_width, Some(64));
+diff --git a/src/ffi/pystrref/mod.rs b/src/ffi/pystrref/mod.rs
+index 1f6f367..02c3277 100644
+--- a/src/ffi/pystrref/mod.rs
++++ b/src/ffi/pystrref/mod.rs
+@@ -1,7 +1,7 @@
+ // SPDX-License-Identifier: MPL-2.0
+ // Copyright ijl (2026)
  
-+    let target_arch = std::env::var("CARGO_CFG_TARGET_ARCH").unwrap_or_default();
-+    let target_os = std::env::var("CARGO_CFG_TARGET_OS").unwrap_or_default();
-+
-     match python_config.implementation {
-         pyo3_build_config::PythonImplementation::CPython => {
-             println!("cargo:rustc-cfg=CPython");
-             if python_config.abi3 {
-                 println!("cargo:rustc-cfg=Py_LIMITED_ABI");
-             }
--            #[cfg(any(target_arch = "x86_64", target_arch = "aarch64"))]
--            if is_64_bit_python && !python_config.abi3 {
-+
-+            if (target_arch == "x86_64" || target_arch == "aarch64")
-+                && is_64_bit_python
-+                && !python_config.abi3
-+            {
-                 println!("cargo:rustc-cfg=feature=\"inline_int\"");
-                 #[cfg(target_endian = "little")]
-                 println!("cargo:rustc-cfg=feature=\"inline_str\"");
-@@ -51,8 +57,7 @@ fn main() {
-     println!("cargo:rustc-check-cfg=cfg(Py_LIMITED_ABI)");
-     println!("cargo:rustc-check-cfg=cfg(PyPy)");
+-#[cfg(feature = "avx512")]
++#[cfg(all(feature = "avx512", target_arch = "x86_64"))]
+ #[cfg(CPython)]
+ mod avx512;
+ mod object;
+diff --git a/src/ffi/pystrref/object.rs b/src/ffi/pystrref/object.rs
+index 69069fa..a5056be 100644
+--- a/src/ffi/pystrref/object.rs
++++ b/src/ffi/pystrref/object.rs
+@@ -32,7 +32,7 @@ static mut STR_CREATE_FN: StrDeserializer = super::scalar::str_impl_kind_scalar;
  
--    #[cfg(all(target_arch = "x86_64", not(target_os = "macos")))]
--    if is_64_bit_python {
-+    if target_arch == "x86_64" && target_os != "macos" && is_64_bit_python {
-         println!("cargo:rustc-cfg=feature=\"avx512\"");
-     }
- 
--- 
-2.54.0
-
+ pub fn set_str_create_fn() {
+     unsafe {
+-        #[cfg(all(CPython, feature = "avx512"))]
++        #[cfg(all(CPython, feature = "avx512", target_arch = "x86_64"))]
+         if std::is_x86_feature_detected!("avx512vl") {
+             STR_CREATE_FN = super::avx512::create_str_impl_avx512vl;
+         }
diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index bd88096589d6..52c6d9d67991 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -37,8 +37,8 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-AFHhZWHDAmSH1TFm4YOnUCpXaAmTgbjPus3GnMTSqA4=";
   };
 
-  patches = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
-    # fix architecture checks in build.rs to fix build for non x86_64
+  patches = [
+    # fix missing target_arch checks for avx512 feature
     ./cross-arch-compat.patch
   ];
 
