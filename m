From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.lsprotocol: 2023.0.1 -> 2025.0.0
Date: Wed, 11 Feb 2026 11:10:01 +0000
Message-ID: <489386.patch.5c80ee7631ec@nixpkgs.nixlore.dev>
In-Reply-To: <489386@nixpkgs.nixlore.dev>
References: <489386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489386/commits/5c80ee7631ecf3a57f6a87a117d5a865d83517ad
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../jedi-language-server/default.nix          |  4 +-
 .../python-modules/lsprotocol/2025.nix        | 70 -------------------
 .../python-modules/lsprotocol/default.nix     | 70 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            | 12 +---
 5 files changed, 76 insertions(+), 81 deletions(-)
 delete mode 100644 pkgs/development/python-modules/lsprotocol/2025.nix
 create mode 100644 pkgs/development/python-modules/lsprotocol/default.nix

diff --git a/pkgs/development/python-modules/jedi-language-server/default.nix b/pkgs/development/python-modules/jedi-language-server/default.nix
index bc163b53b462..0eb0f036da42 100644
--- a/pkgs/development/python-modules/jedi-language-server/default.nix
+++ b/pkgs/development/python-modules/jedi-language-server/default.nix
@@ -11,7 +11,7 @@
   # dependencies
   docstring-to-markdown,
   jedi,
-  lsprotocol_2025,
+  lsprotocol,
   cattrs,
   pygls_2,
 
@@ -43,7 +43,7 @@ buildPythonPackage rec {
   dependencies = [
     docstring-to-markdown
     jedi
-    lsprotocol_2025
+    lsprotocol
     cattrs
     pygls_2
   ];
diff --git a/pkgs/development/python-modules/lsprotocol/2025.nix b/pkgs/development/python-modules/lsprotocol/2025.nix
deleted file mode 100644
index aaadea3e03d7..000000000000
--- a/pkgs/development/python-modules/lsprotocol/2025.nix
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
-}:
-
-buildPythonPackage rec {
-  pname = "lsprotocol";
-  version = "2025.0.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "microsoft";
-    repo = "lsprotocol";
-    tag = version;
-    hash = "sha256-DrWXHMgDZSQQ6vsmorThMrUTX3UQU+DajSEOdxoXrFQ=";
-  };
-
-  sourceRoot = "${src.name}/packages/python";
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
-    # cattrs.errors.StructureHandlerNotFoundError: Unsupported type:
-    # typing.Union[str, lsprotocol.types.NotebookDocumentFilter_Type1,
-    # lsprotocol.types.NotebookDocumentFilter_Type2,
-    # lsprotocol.types.NotebookDocumentFilter_Type3, NoneType]. Register
-    # a structure hook for it.
-    "test_notebook_sync_options"
-  ];
-
-  preCheck = ''
-    cd ../../
-  '';
-
-  pythonImportsCheck = [ "lsprotocol" ];
-
-  meta = {
-    description = "Python implementation of the Language Server Protocol";
-    homepage = "https://github.com/microsoft/lsprotocol";
-    changelog = "https://github.com/microsoft/lsprotocol/releases/tag/${src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [
-      doronbehar
-      fab
-    ];
-  };
-}
diff --git a/pkgs/development/python-modules/lsprotocol/default.nix b/pkgs/development/python-modules/lsprotocol/default.nix
new file mode 100644
index 000000000000..aaadea3e03d7
--- /dev/null
+++ b/pkgs/development/python-modules/lsprotocol/default.nix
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
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index fc422f95a703..548f5bbbe664 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -252,6 +252,7 @@ mapAliases {
   lmcloud = throw "'lmcloud' has been renamed to/replaced by 'pylamarzocco'"; # Converted to throw 2025-10-29
   logilab_common = throw "'logilab_common' has been renamed to/replaced by 'logilab-common'"; # Converted to throw 2025-10-29
   loo-py = throw "'loo-py' has been renamed to/replaced by 'loopy'"; # Converted to throw 2025-10-29
+  lsprotocol_2025 = lsprotocol; # added 2026-01-05
   lxml-stubs = throw "'lxml-stubs' has been removed as it was broken and unmaintained upstream. Consider using 'types-lxml' instead."; # Converted to throw 2025-11-07
   lzstring = throw "'lzstring' has been removed as it was unmaintained upstream"; # Added 2025-11-22
   mac_alias = throw "'mac_alias' has been renamed to/replaced by 'mac-alias'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 85854a912bbd..6a4a9c45284a 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9126,12 +9126,10 @@ self: super: with self; {
 
   lsp-tree-sitter = callPackage ../development/python-modules/lsp-tree-sitter { };
 
-  lsprotocol = lsprotocol_2023;
+  lsprotocol = callPackage ../development/python-modules/lsprotocol { };
 
   lsprotocol_2023 = callPackage ../development/python-modules/lsprotocol/2023.nix { };
 
-  lsprotocol_2025 = callPackage ../development/python-modules/lsprotocol/2025.nix { };
-
   ltpycld2 = callPackage ../development/python-modules/ltpycld2 { };
 
   lttng = callPackage ../development/python-modules/lttng { };
@@ -13494,13 +13492,9 @@ self: super: with self; {
 
   pygls = pygls_1;
 
-  pygls_1 = callPackage ../development/python-modules/pygls/1.nix {
-    lsprotocol = lsprotocol_2023;
-  };
+  pygls_1 = callPackage ../development/python-modules/pygls/1.nix { };
 
-  pygls_2 = callPackage ../development/python-modules/pygls/2.nix {
-    lsprotocol = lsprotocol_2025;
-  };
+  pygls_2 = callPackage ../development/python-modules/pygls/2.nix { };
 
   pygltflib = callPackage ../development/python-modules/pygltflib { };
 
