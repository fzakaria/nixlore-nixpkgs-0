From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.lsprotocol: split 2023/2025 and use 2023 by default
Date: Tue, 26 Aug 2025 22:06:37 +0000
Message-ID: <437306.patch.c2791d5dd4c5@nixpkgs.nixlore.dev>
In-Reply-To: <437306@nixpkgs.nixlore.dev>
References: <437306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/437306/commits/c2791d5dd4c571b4f2d84f913a0be2e65cba1b62
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The 2025 version is a breaking change, we need to rollback to the 2023
version to fix all packages that depend on it.

This still provides the 2025 version for future packages that will
depend on the latest version.
---
 .../python-modules/lsprotocol/2023.nix        | 70 +++++++++++++++++++
 .../python-modules/lsprotocol/2025.nix        | 70 +++++++++++++++++++
 .../python-modules/lsprotocol/default.nix     | 70 -------------------
 pkgs/top-level/python-packages.nix            |  6 +-
 4 files changed, 145 insertions(+), 71 deletions(-)
 create mode 100644 pkgs/development/python-modules/lsprotocol/2023.nix
 create mode 100644 pkgs/development/python-modules/lsprotocol/2025.nix
 delete mode 100644 pkgs/development/python-modules/lsprotocol/default.nix

diff --git a/pkgs/development/python-modules/lsprotocol/2023.nix b/pkgs/development/python-modules/lsprotocol/2023.nix
new file mode 100644
index 000000000000..719014d3fa6d
--- /dev/null
+++ b/pkgs/development/python-modules/lsprotocol/2023.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  cattrs,
+  fetchFromGitHub,
+  flit-core,
+  importlib-resources,
+  jsonschema,
+  pyhamcrest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lsprotocol";
+  version = "2023.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "lsprotocol";
+    tag = version;
+    hash = "sha256-PHjLKazMaT6W4Lve1xNxm6hEwqE3Lr2m5L7Q03fqb68=";
+  };
+
+  sourceRoot = "${src.name}/packages/python";
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    attrs
+    cattrs
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    importlib-resources
+    jsonschema
+    pyhamcrest
+  ];
+
+  disabledTests = [
+    # cattrs.errors.StructureHandlerNotFoundError: Unsupported type:
+    # typing.Union[str, lsprotocol.types.NotebookDocumentFilter_Type1,
+    # lsprotocol.types.NotebookDocumentFilter_Type2,
+    # lsprotocol.types.NotebookDocumentFilter_Type3, NoneType]. Register
+    # a structure hook for it.
+    "test_notebook_sync_options"
+  ];
+
+  preCheck = ''
+    cd ../../
+  '';
+
+  pythonImportsCheck = [ "lsprotocol" ];
+
+  meta = {
+    description = "Python implementation of the Language Server Protocol";
+    homepage = "https://github.com/microsoft/lsprotocol";
+    changelog = "https://github.com/microsoft/lsprotocol/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      doronbehar
+      fab
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/lsprotocol/2025.nix b/pkgs/development/python-modules/lsprotocol/2025.nix
new file mode 100644
index 000000000000..aaadea3e03d7
--- /dev/null
+++ b/pkgs/development/python-modules/lsprotocol/2025.nix
@@ -0,0 +1,70 @@
+{
+  lib,
+  attrs,
+  buildPythonPackage,
+  cattrs,
+  fetchFromGitHub,
+  flit-core,
+  importlib-resources,
+  jsonschema,
+  pyhamcrest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "lsprotocol";
+  version = "2025.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "microsoft";
+    repo = "lsprotocol";
+    tag = version;
+    hash = "sha256-DrWXHMgDZSQQ6vsmorThMrUTX3UQU+DajSEOdxoXrFQ=";
+  };
+
+  sourceRoot = "${src.name}/packages/python";
+
+  build-system = [
+    flit-core
+  ];
+
+  dependencies = [
+    attrs
+    cattrs
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    importlib-resources
+    jsonschema
+    pyhamcrest
+  ];
+
+  disabledTests = [
+    # cattrs.errors.StructureHandlerNotFoundError: Unsupported type:
+    # typing.Union[str, lsprotocol.types.NotebookDocumentFilter_Type1,
+    # lsprotocol.types.NotebookDocumentFilter_Type2,
+    # lsprotocol.types.NotebookDocumentFilter_Type3, NoneType]. Register
+    # a structure hook for it.
+    "test_notebook_sync_options"
+  ];
+
+  preCheck = ''
+    cd ../../
+  '';
+
+  pythonImportsCheck = [ "lsprotocol" ];
+
+  meta = {
+    description = "Python implementation of the Language Server Protocol";
+    homepage = "https://github.com/microsoft/lsprotocol";
+    changelog = "https://github.com/microsoft/lsprotocol/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [
+      doronbehar
+      fab
+    ];
+  };
+}
diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
deleted file mode 100644
index fdb10e5dd3c5..000000000000
--- a/pkgs/development/python-modules/lsprotocol/default.nix
+++ /dev/null
@@ -1,70 +0,0 @@
-{
-  lib,
-  attrs,
-  buildPythonPackage,
-  cattrs,
-  fetchFromGitHub,
-  flit-core,
-  importlib-resources,
-  jsonschema,
-  pyhamcrest,
-  pytestCheckHook,
-  pythonOlder,
-}:
-
-buildPythonPackage rec {
-  pname = "lsprotocol";
-  version = "2025.0.0";
-  pyproject = true;
-
-  disabled = pythonOlder "3.7";
-
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "lsprotocol";
-    tag = version;
-    hash = "sha256-DrWXHMgDZSQQ6vsmorThMrUTX3UQU+DajSEOdxoXrFQ=";
-  };
-
-  postPatch = ''
-    pushd packages/python
-  '';
-
-  build-system = [
-    flit-core
-  ];
-
-  dependencies = [
-    attrs
-    cattrs
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  checkInputs = [
-    importlib-resources
-    jsonschema
-    pyhamcrest
-  ];
-
-  disabledTests = [
-    "test_notebook_sync_options"
-  ];
-
-  preCheck = ''
-    popd
-  '';
-
-  pythonImportsCheck = [ "lsprotocol" ];
-
-  meta = with lib; {
-    description = "Python implementation of the Language Server Protocol";
-    homepage = "https://github.com/microsoft/lsprotocol";
-    changelog = "https://github.com/microsoft/lsprotocol/releases/tag/${src.tag}";
-    license = licenses.mit;
-    maintainers = with maintainers; [
-      doronbehar
-      fab
-    ];
-  };
-}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1933dcc869dc..af10cc948d66 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8727,7 +8727,11 @@ self: super: with self; {
 
   lsp-tree-sitter = callPackage ../development/python-modules/lsp-tree-sitter { };
 
-  lsprotocol = callPackage ../development/python-modules/lsprotocol { };
+  lsprotocol = lsprotocol_2023;
+
+  lsprotocol_2023 = callPackage ../development/python-modules/lsprotocol/2023.nix { };
+
+  lsprotocol_2025 = callPackage ../development/python-modules/lsprotocol/2025.nix { };
 
   ltpycld2 = callPackage ../development/python-modules/ltpycld2 { };
 
