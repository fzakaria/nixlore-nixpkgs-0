From: "Jonas Rembser" <jonas.rembser@cern.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.orjson: 3.11.9 -> 3.13.0
Date: Wed, 30 Sep 2026 21:57:15 +0000
Message-ID: <568793.patch.e166086acc73@nixpkgs.nixlore.dev>
In-Reply-To: <568793@nixpkgs.nixlore.dev>
References: <568793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568793/commits/e166086acc73dc8df72b266c025d271b4ad7fa89
X-GitHub-Login: guitargeek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/ijl/orjson/blob/3.13.0/CHANGELOG.md

Also enable __structuredAttrs and rebase the cross-compilation patch
onto the reworked build.rs.
---
 .../orjson/cross-arch-compat.patch            | 19 ++++++++++---------
 .../python-modules/orjson/default.nix         |  7 ++++---
 2 files changed, 14 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/orjson/cross-arch-compat.patch b/pkgs/development/python-modules/orjson/cross-arch-compat.patch
index ba09b83fc088..5a758cbe7437 100644
--- a/pkgs/development/python-modules/orjson/cross-arch-compat.patch
+++ b/pkgs/development/python-modules/orjson/cross-arch-compat.patch
@@ -18,35 +18,36 @@ Co-authored-by: DavHau <hsngrmpf+github@gmail.com>
  1 file changed, 9 insertions(+), 4 deletions(-)
 
 diff --git a/build.rs b/build.rs
-index 09b723e..4093c9e 100644
+index 6568def..e7dee2f 100644
 --- a/build.rs
 +++ b/build.rs
-@@ -11,14 +11,20 @@ fn main() {
+@@ -11,6 +11,9 @@ fn main() {
      #[allow(unused_variables)]
-     let is_64_bit_python = matches!(python_config.pointer_width, Some(64));
+     let is_64_bit_python = matches!(python_config.pointer_width(), Some(64));
  
 +    let target_arch = std::env::var("CARGO_CFG_TARGET_ARCH").unwrap_or_default();
 +    let target_os = std::env::var("CARGO_CFG_TARGET_OS").unwrap_or_default();
 +
-     match python_config.implementation {
+     match python_config.implementation() {
          pyo3_build_config::PythonImplementation::CPython => {
              println!("cargo:rustc-cfg=CPython");
-             if python_config.abi3 {
+@@ -21,8 +24,11 @@ fn main() {
+             if is_abi3 {
                  println!("cargo:rustc-cfg=Py_LIMITED_ABI");
              }
 -            #[cfg(any(target_arch = "x86_64", target_arch = "aarch64"))]
--            if is_64_bit_python && !python_config.abi3 {
+-            if is_64_bit_python && !is_abi3 {
 +
 +            if (target_arch == "x86_64" || target_arch == "aarch64")
 +                && is_64_bit_python
-+                && !python_config.abi3
++                && !is_abi3
 +            {
                  println!("cargo:rustc-cfg=feature=\"inline_int\"");
                  #[cfg(target_endian = "little")]
                  println!("cargo:rustc-cfg=feature=\"inline_str\"");
-@@ -51,8 +57,7 @@ fn main() {
-     println!("cargo:rustc-check-cfg=cfg(Py_LIMITED_ABI)");
+@@ -57,8 +63,7 @@ fn main() {
      println!("cargo:rustc-check-cfg=cfg(PyPy)");
+     println!("cargo:rustc-check-cfg=cfg(trusted_len)");
  
 -    #[cfg(all(target_arch = "x86_64", not(target_os = "macos")))]
 -    if is_64_bit_python {
diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 88efac21ff86..8dfca3df9c4d 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -29,14 +29,15 @@
 
 buildPythonPackage rec {
   pname = "orjson";
-  version = "3.11.9";
+  version = "3.13.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ijl";
     repo = "orjson";
     tag = version;
-    hash = "sha256-CCwpD6pzO80GlMvjJt4HURQxbghYg53OG/6ZIJWggNU=";
+    hash = "sha256-AFHhZWHDAmSH1TFm4YOnUCpXaAmTgbjPus3GnMTSqA4=";
   };
 
   patches = lib.optionals (stdenv.buildPlatform != stdenv.hostPlatform) [
@@ -46,7 +47,7 @@ buildPythonPackage rec {
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-F1TFEj26trVV0TjK6tkS8kiorWRF0uijb1jQko7RDSM=";
+    hash = "sha256-2D+P3TyJkJuLexikbwJZ9Og9dIoQVEKTtIp3xPT2VYM=";
   };
 
   nativeBuildInputs = [
