From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyghidra: init at 3.0.2
Date: Sat, 07 Mar 2026 10:00:29 +0000
Message-ID: <497507.patch.5985065f6d9a@nixpkgs.nixlore.dev>
In-Reply-To: <497507@nixpkgs.nixlore.dev>
References: <497507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/497507/commits/5985065f6d9aa4018101aa9490f05108d272c8be
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Native CPython for Ghidra

https://pypi.org/project/pyghidra
---
 .../python-modules/pyghidra/default.nix       | 60 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 62 insertions(+)
 create mode 100644 pkgs/development/python-modules/pyghidra/default.nix

diff --git a/pkgs/development/python-modules/pyghidra/default.nix b/pkgs/development/python-modules/pyghidra/default.nix
new file mode 100644
index 000000000000..9e9fc2cb582d
--- /dev/null
+++ b/pkgs/development/python-modules/pyghidra/default.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  jpype1,
+  packaging,
+  pytest-datadir,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pyghidra";
+  version = "3.0.2";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-ea1P1XHjLzQ88/zb2E/G4zPvGiZHWjqPcrYpqfPIedo=";
+  };
+
+  pythonRelaxDeps = [ "jpype1" ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    jpype1
+    packaging
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-datadir
+  ];
+
+  pythonImportsCheck = [ "pyghidra" ];
+
+  disabledTests = [
+    # Tests require a Ghidra instance
+    "test_import_ghidra_base_java_packages"
+    "test_import_script"
+    "test_invalid_jpype_keyword_arg"
+    "test_invalid_loader_type"
+    "test_invalid_vm_arg_succeed"
+    "test_loader"
+    "test_no_compiler"
+    "test_no_language_with_compiler"
+    "test_no_program"
+    "test_no_project"
+    "test_open_program"
+    "test_run_script"
+  ];
+
+  meta = {
+    description = "Native CPython for Ghidra";
+    homepage = "https://pypi.org/project/pyghidra";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 07f3805cb669..7f646de1f861 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13722,6 +13722,8 @@ self: super: with self; {
 
   pygetwindow = callPackage ../development/python-modules/pygetwindow { };
 
+  pyghidra = callPackage ../development/python-modules/pyghidra { };
+
   pyghmi = callPackage ../development/python-modules/pyghmi { };
 
   pygit2 = callPackage ../development/python-modules/pygit2 { };
