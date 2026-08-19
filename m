From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] python3Packages.ml-dtypes: 0.5.4 -> 0.6.0
Date: Wed, 19 Aug 2026 10:13:35 +0000
Message-ID: <554240.patch.ded4200c1e1a@nixpkgs.nixlore.dev>
In-Reply-To: <554240@nixpkgs.nixlore.dev>
References: <554240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554240/commits/ded4200c1e1a258f14988ca4851ee555daa8d4fa
X-GitHub-Login: MaxwellDupre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jax-ml/ml_dtypes/compare/v0.5.4...v0.6.0

Changelog: https://github.com/jax-ml/ml_dtypes/releases/tag/v0.6.0
---
 .../python-modules/ml-dtypes/default.nix      | 41 ++++++++-----------
 1 file changed, 16 insertions(+), 25 deletions(-)

diff --git a/pkgs/development/python-modules/ml-dtypes/default.nix b/pkgs/development/python-modules/ml-dtypes/default.nix
index a7a8b8cdef9b..ef12b0efc584 100644
--- a/pkgs/development/python-modules/ml-dtypes/default.nix
+++ b/pkgs/development/python-modules/ml-dtypes/default.nix
@@ -2,10 +2,11 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
 
   # build-system
-  setuptools,
+  cmake,
+  ninja,
+  scikit-build-core,
 
   # dependencies
   numpy,
@@ -15,37 +16,28 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "ml-dtypes";
-  version = "0.5.4";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jax-ml";
     repo = "ml_dtypes";
-    tag = "v${version}";
-    hash = "sha256-vGCDLs7Te/3fBZmCQVp2Zm5NnP7K/KCkTod0oFVVKN4=";
+    tag = "v${finalAttrs.version}";
     # Since this upstream patch (https://github.com/jax-ml/ml_dtypes/commit/1bfd097e794413b0d465fa34f2eff0f3828ff521),
     # the attempts to use the nixpkgs packaged eigen dependency have failed.
     # Hence, we rely on the bundled eigen library.
     fetchSubmodules = true;
+    hash = "sha256-NvsZrSiXfJMEVdpxBD3JmyAy5inEKSZVeLvI7YiGBy0=";
   };
 
-  patches = [
-    # Fix tests for numpy 2.4.3, which changed the way testing assertions
-    # handle behaviors with NaN equivalence on the custom numeric types.
-    (fetchpatch2 {
-      url = "https://github.com/jax-ml/ml_dtypes/commit/04c4dc8b23720d9d92f3cc849ffc387d5798db84.patch?full_index=1";
-      hash = "sha256-jqqiDYcHq58JxSqtHfXcNWFbMFhvufqafDPHmORe6F0=";
-    })
+  build-system = [
+    cmake
+    ninja
+    scikit-build-core
   ];
-
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "setuptools~=" "setuptools>="
-  '';
-
-  build-system = [ setuptools ];
+  dontUseCmakeConfigure = true;
 
   dependencies = [ numpy ];
 
@@ -54,10 +46,9 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  # Otherwise Python import `ml_dtypes` from the sources instead of the installed files in $out.
   preCheck = ''
-    # remove src module, so tests use the installed module instead
-    mv ./ml_dtypes/tests ./tests
-    rm -rf ./ml_dtypes
+    rm ml_dtypes/__init__.py
   '';
 
   pythonImportsCheck = [ "ml_dtypes" ];
@@ -65,11 +56,11 @@ buildPythonPackage rec {
   meta = {
     description = "Stand-alone implementation of several NumPy dtype extensions used in machine learning libraries";
     homepage = "https://github.com/jax-ml/ml_dtypes";
-    changelog = "https://github.com/jax-ml/ml_dtypes/releases/tag/v${version}";
+    changelog = "https://github.com/jax-ml/ml_dtypes/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [
       GaetanLepage
       samuela
     ];
   };
-}
+})
