From: "Sizhe Zhao" <prc.zhao@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/15] python3Packages.xgrammar: 0.1.33 -> 0.2.1
Date: Thu, 28 May 2026 08:39:45 +0000
Message-ID: <525141.patch.65f69a9f003b@nixpkgs.nixlore.dev>
In-Reply-To: <525141@nixpkgs.nixlore.dev>
References: <525141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525141/commits/65f69a9f003bd3f60b45355c54f9f9fd64edd5f3
X-GitHub-Login: Prince213
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ...fix-find-nanobind-from-python-module.patch | 41 -------------------
 .../python-modules/xgrammar/default.nix       | 21 ++++------
 2 files changed, 8 insertions(+), 54 deletions(-)
 delete mode 100644 pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch

diff --git a/pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch b/pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch
deleted file mode 100644
index bedcb2211665..000000000000
--- a/pkgs/development/python-modules/xgrammar/0001-fix-find-nanobind-from-python-module.patch
+++ /dev/null
@@ -1,41 +0,0 @@
-From c01e056ee845ae973ec36cc50125492ef8c02c12 Mon Sep 17 00:00:00 2001
-From: Conroy Cheers <conroy@corncheese.org>
-Date: Thu, 12 Jun 2025 17:45:27 +1000
-Subject: [PATCH] [Fix] find nanobind from Python module
-
----
- cpp/nanobind/CMakeLists.txt | 4 ++++
- pyproject.toml              | 2 +-
- 2 files changed, 5 insertions(+), 1 deletion(-)
-
-diff --git a/cpp/nanobind/CMakeLists.txt b/cpp/nanobind/CMakeLists.txt
-index 8ea5622..02500ac 100644
---- a/cpp/nanobind/CMakeLists.txt
-+++ b/cpp/nanobind/CMakeLists.txt
-@@ -3,6 +3,10 @@ find_package(
-   COMPONENTS Interpreter Development.Module
-   REQUIRED
- )
-+
-+execute_process(
-+  COMMAND "${Python_EXECUTABLE}" -m nanobind --cmake_dir
-+  OUTPUT_STRIP_TRAILING_WHITESPACE OUTPUT_VARIABLE nanobind_DIR)
- find_package(nanobind CONFIG REQUIRED)
- 
- # Compile this source file seperately. Nanobind suggests to optimize bindings code for size, but
-diff --git a/pyproject.toml b/pyproject.toml
-index 11fae7d..d2078b1 100644
---- a/pyproject.toml
-+++ b/pyproject.toml
-@@ -44,7 +44,7 @@ provider = "scikit_build_core.metadata.regex"
- input = "python/xgrammar/version.py"
- 
- [build-system]
--requires = ["scikit-build-core>=0.10.0", "nanobind==2.5.0"]
-+requires = ["scikit-build-core>=0.10.0", "nanobind>=2.5.0"]
- build-backend = "scikit_build_core.build"
- 
- [tool.scikit-build]
--- 
-2.49.0
-
diff --git a/pkgs/development/python-modules/xgrammar/default.nix b/pkgs/development/python-modules/xgrammar/default.nix
index 4392bd88bbca..3e43208908e2 100644
--- a/pkgs/development/python-modules/xgrammar/default.nix
+++ b/pkgs/development/python-modules/xgrammar/default.nix
@@ -5,9 +5,9 @@
   fetchFromGitHub,
 
   # build-system
+  apache-tvm-ffi,
   cmake,
   ninja,
-  nanobind,
   scikit-build-core,
 
   # dependencies
@@ -25,27 +25,23 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "xgrammar";
-  version = "0.1.33";
+  version = "0.2.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mlc-ai";
     repo = "xgrammar";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     fetchSubmodules = true;
-    hash = "sha256-mliAmFBY3eLnUP+2HCRGX36KPUjaxn0Eb+2aKyDwdaM=";
+    hash = "sha256-h9ovM/HbbkrxHGlJNn8eEisD5fnfRGCwoSOwc6HgpVQ=";
   };
 
-  patches = [
-    ./0001-fix-find-nanobind-from-python-module.patch
-  ];
-
   build-system = [
+    apache-tvm-ffi
     cmake
     ninja
-    nanobind
     scikit-build-core
   ];
   dontUseCmakeConfigure = true;
@@ -99,7 +95,6 @@ buildPythonPackage rec {
   disabledTestPaths = [
     # Requires internet access
     "tests/python/test_structural_tag_converter.py"
-    "tests/python/test_structural_tag_for_model.py"
   ];
 
   pythonImportsCheck = [ "xgrammar" ];
@@ -107,7 +102,7 @@ buildPythonPackage rec {
   meta = {
     description = "Efficient, Flexible and Portable Structured Generation";
     homepage = "https://xgrammar.mlc.ai";
-    changelog = "https://github.com/mlc-ai/xgrammar/releases/tag/${src.tag}";
+    changelog = "https://github.com/mlc-ai/xgrammar/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
   };
-}
+})
