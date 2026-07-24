From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.array-api-compat: 1.14 -> 1.15
Date: Fri, 24 Jul 2026 18:05:35 +0000
Message-ID: <545322.patch.6cd34bed1c9f@nixpkgs.nixlore.dev>
In-Reply-To: <545322@nixpkgs.nixlore.dev>
References: <545322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/545322/commits/6cd34bed1c9fb90d91a4d88515beca5d803d039a
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/data-apis/array-api-compat/compare/1.14...1.15

Changelog: https://github.com/data-apis/array-api-compat/releases/tag/1.15
---
 .../array-api-compat/default.nix              | 27 ++++++++++---------
 1 file changed, 15 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/array-api-compat/default.nix b/pkgs/development/python-modules/array-api-compat/default.nix
index 2a8a22171ba5..f976a35514ae 100644
--- a/pkgs/development/python-modules/array-api-compat/default.nix
+++ b/pkgs/development/python-modules/array-api-compat/default.nix
@@ -5,8 +5,7 @@
   fetchFromGitHub,
 
   # build-system
-  setuptools,
-  setuptools-scm,
+  meson-python,
 
   # tests
   array-api-strict,
@@ -22,21 +21,21 @@
   cudaSupport ? config.cudaSupport,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "array-api-compat";
-  version = "1.14";
+  version = "1.15";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "data-apis";
     repo = "array-api-compat";
-    tag = version;
-    hash = "sha256-Dhiq6GWxVm9BEeO81VSa3L644gp00LxFPJAliz8LbAE=";
+    tag = finalAttrs.version;
+    hash = "sha256-z6B+lOYciT71Uz3Py9M/8x7R+8IZ46nd8i8AYot5Rlo=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    meson-python
   ];
 
   nativeCheckInputs = [
@@ -53,16 +52,20 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "array_api_compat" ];
 
-  # CUDA (used via cupy) is not available in the testing sandbox
   disabledTests = [
+    # CUDA (used via cupy) is not available in the testing sandbox
     "cupy"
+
+    # ValueError: api_version='2024.12' is not available; available versions are: ['2025.12']
+    "test_array_namespace[jax.numpy-2024.12-False]"
+    "test_array_namespace[jax.numpy-2024.12-None]"
   ];
 
   meta = {
-    homepage = "https://data-apis.org/array-api-compat";
-    changelog = "https://github.com/data-apis/array-api-compat/releases/tag/${src.tag}";
     description = "Compatibility layer for NumPy to support the Python array API";
+    homepage = "https://data-apis.org/array-api-compat";
+    changelog = "https://github.com/data-apis/array-api-compat/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ berquist ];
   };
-}
+})
