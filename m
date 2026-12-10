From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.orjson: turn into wrapper around meteorjson
Date: Thu, 10 Dec 2026 19:07:32 +0000
Message-ID: <600461.patch.44fb219dcc3e@nixpkgs.nixlore.dev>
In-Reply-To: <600461@nixpkgs.nixlore.dev>
References: <600461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600461/commits/44fb219dcc3e0787f663e65b2752834babc7cddd
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/meteorjson/default.nix     |  6 ++
 .../orjson/cross-arch-compat.patch            | 26 -------
 .../python-modules/orjson/default.nix         | 75 ++++---------------
 3 files changed, 19 insertions(+), 88 deletions(-)
 delete mode 100644 pkgs/development/python-modules/orjson/cross-arch-compat.patch

diff --git a/pkgs/development/python-modules/meteorjson/default.nix b/pkgs/development/python-modules/meteorjson/default.nix
index 8ad10adb676e..6f78461e3dcb 100644
--- a/pkgs/development/python-modules/meteorjson/default.nix
+++ b/pkgs/development/python-modules/meteorjson/default.nix
@@ -4,9 +4,11 @@
   lib,
   meteorjson-orjson,
   numpy,
+  orjson,
   pendulum,
   psutil,
   pytestCheckHook,
+  python,
   python-dateutil,
   pytz,
   rustPlatform,
@@ -55,6 +57,10 @@ buildPythonPackage (finalAttrs: {
     pytz
   ];
 
+  passthru = {
+    inherit (orjson.passthru) tests;
+  };
+
   meta = {
     changelog = "https://github.com/trailofbits/meteorjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Fast Python JSON library";
diff --git a/pkgs/development/python-modules/orjson/cross-arch-compat.patch b/pkgs/development/python-modules/orjson/cross-arch-compat.patch
deleted file mode 100644
index a77ce8895e87..000000000000
--- a/pkgs/development/python-modules/orjson/cross-arch-compat.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/ffi/pystrref/mod.rs b/src/ffi/pystrref/mod.rs
-index 1f6f367..02c3277 100644
---- a/src/ffi/pystrref/mod.rs
-+++ b/src/ffi/pystrref/mod.rs
-@@ -1,7 +1,7 @@
- // SPDX-License-Identifier: MPL-2.0
- // Copyright ijl (2026)
- 
--#[cfg(feature = "avx512")]
-+#[cfg(all(feature = "avx512", target_arch = "x86_64"))]
- #[cfg(CPython)]
- mod avx512;
- mod object;
-diff --git a/src/ffi/pystrref/object.rs b/src/ffi/pystrref/object.rs
-index 69069fa..a5056be 100644
---- a/src/ffi/pystrref/object.rs
-+++ b/src/ffi/pystrref/object.rs
-@@ -32,7 +32,7 @@ static mut STR_CREATE_FN: StrDeserializer = super::scalar::str_impl_kind_scalar;
- 
- pub fn set_str_create_fn() {
-     unsafe {
--        #[cfg(all(CPython, feature = "avx512"))]
-+        #[cfg(all(CPython, feature = "avx512", target_arch = "x86_64"))]
-         if std::is_x86_feature_detected!("avx512vl") {
-             STR_CREATE_FN = super::avx512::create_str_impl_avx512vl;
-         }
diff --git a/pkgs/development/python-modules/orjson/default.nix b/pkgs/development/python-modules/orjson/default.nix
index 52c6d9d67991..67cc84e850da 100644
--- a/pkgs/development/python-modules/orjson/default.nix
+++ b/pkgs/development/python-modules/orjson/default.nix
@@ -1,21 +1,7 @@
 {
   lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-
-  # build-system
-  rustPlatform,
-
-  # native dependencies
-  libiconv,
-
-  # tests
-  numpy,
-  psutil,
-  pytestCheckHook,
-  python-dateutil,
-  pytz,
+  meteorjson-orjson,
+  mkPythonMetaPackage,
 
   # for passthru.tests
   falcon,
@@ -25,44 +11,11 @@
   ufolib2,
 }:
 
-buildPythonPackage (finalAttrs: {
+mkPythonMetaPackage {
   pname = "orjson";
-  version = "3.13.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "ijl";
-    repo = "orjson";
-    tag = finalAttrs.version;
-    hash = "sha256-AFHhZWHDAmSH1TFm4YOnUCpXaAmTgbjPus3GnMTSqA4=";
-  };
-
-  patches = [
-    # fix missing target_arch checks for avx512 feature
-    ./cross-arch-compat.patch
-  ];
+  inherit (meteorjson-orjson) version;
 
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-2D+P3TyJkJuLexikbwJZ9Og9dIoQVEKTtIp3xPT2VYM=";
-  };
-
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ];
-
-  buildInputs = lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  nativeCheckInputs = [
-    numpy
-    psutil
-    pytestCheckHook
-    python-dateutil
-    pytz
-  ];
-
-  pythonImportsCheck = [ "orjson" ];
+  dependencies = [ meteorjson-orjson ];
 
   passthru.tests = {
     inherit
@@ -75,14 +28,12 @@ buildPythonPackage (finalAttrs: {
   };
 
   meta = {
-    description = "Fast, correct Python JSON library supporting dataclasses, datetimes, and numpy";
-    homepage = "https://github.com/ijl/orjson";
-    changelog = "https://github.com/ijl/orjson/blob/${finalAttrs.src.tag}/CHANGELOG.md";
-    license = with lib.licenses; [
-      asl20
-      mit
-    ];
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ misuzu ];
+    inherit (meteorjson-orjson.meta)
+      changelog
+      description
+      homepage
+      license
+      maintainers
+      ;
   };
-})
+}
