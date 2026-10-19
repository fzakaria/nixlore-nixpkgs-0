From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.tensordict: 0.14.3 -> 0.15.2
Date: Mon, 19 Oct 2026 20:17:26 +0000
Message-ID: <576101.patch.ffc6a53507c5@nixpkgs.nixlore.dev>
In-Reply-To: <576101@nixpkgs.nixlore.dev>
References: <576101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576101/commits/ffc6a53507c5002843bd5d6e8e91f6b9ab006dd5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/tensordict/compare/v0.14.3...v0.15.2

Changelog: https://github.com/pytorch/tensordict/releases/tag/v0.15.2
---
 .../python-modules/tensordict/default.nix     | 29 +++++--------------
 1 file changed, 8 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/tensordict/default.nix b/pkgs/development/python-modules/tensordict/default.nix
index e1aec20bf0f4..d618a41e6718 100644
--- a/pkgs/development/python-modules/tensordict/default.nix
+++ b/pkgs/development/python-modules/tensordict/default.nix
@@ -5,7 +5,6 @@
   fetchFromGitHub,
 
   # build-system
-  pybind11,
   setuptools,
   setuptools-scm,
 
@@ -15,10 +14,7 @@
 
   # dependencies
   cloudpickle,
-  importlib-metadata,
   numpy,
-  orjson,
-  packaging,
   pyvers,
   torch,
 
@@ -29,7 +25,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tensordict";
-  version = "0.14.3";
+  version = "0.15.2";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -37,16 +33,10 @@ buildPythonPackage (finalAttrs: {
     owner = "pytorch";
     repo = "tensordict";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-j+A4bFjFRFD7QetyCdmrvQA36oVJ3MuaftbTaBFlxSU=";
+    hash = "sha256-zDWQKVhA2xxTmq5gSRLpG+LG4xqYKDF5gMDrwUWybOA=";
   };
 
-  postPatch = ''
-    substituteInPlace pyproject.toml \
-      --replace-fail "pybind11[global]" "pybind11"
-  '';
-
   build-system = [
-    pybind11
     setuptools
     setuptools-scm
   ];
@@ -59,19 +49,16 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     cloudpickle
-    importlib-metadata
     numpy
-    orjson
-    packaging
     pyvers
     torch
   ];
 
   pythonImportsCheck = [ "tensordict" ];
 
-  # We have to delete the source because otherwise it is used instead of the installed package.
+  # Prevent the source files from being imported at test time
   preCheck = ''
-    rm -rf tensordict
+    rm -f tensordict/__init__.py
   '';
 
   nativeCheckInputs = [
@@ -88,10 +75,6 @@ buildPythonPackage (finalAttrs: {
     # TypeError: not all arguments converted during string formatting
     "test_dtensor"
 
-    # FileNotFoundError: [Errno 2] No such file or directory: '/build/source/tensordict/tensorclass.pyi
-    "test_tensorclass_instance_methods"
-    "test_tensorclass_stub_methods"
-
     # hangs forever on some CPUs
     "test_map_iter_interrupt_early"
 
@@ -100,9 +83,13 @@ buildPythonPackage (finalAttrs: {
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64) [
     # RuntimeError: Failed to initialize cpuinfo!
+    "test_cast_filter_class_default"
+    "test_cast_filter_inheritance"
     "test_cast_to"
     "test_casts"
+    "test_dtype_shorthand_cast_filter"
     "test_td_params_cast"
+    "test_to_dtype_cast_filter"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # Hangs due to the use of a pool
