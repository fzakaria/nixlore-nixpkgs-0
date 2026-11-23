From: "ryota2357" <noreply@ryota2357.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.jupyter-mimetypes: init at 0.2.0
Date: Mon, 23 Nov 2026 12:14:21 +0000
Message-ID: <592096.patch.407fc12c7c5b@nixpkgs.nixlore.dev>
In-Reply-To: <592096@nixpkgs.nixlore.dev>
References: <592096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/592096/commits/407fc12c7c5bdfd11cff3773d50cdd74afbcaad6
X-GitHub-Login: ryota2357
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../jupyter-mimetypes/default.nix             | 75 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/python-modules/jupyter-mimetypes/default.nix

diff --git a/pkgs/development/python-modules/jupyter-mimetypes/default.nix b/pkgs/development/python-modules/jupyter-mimetypes/default.nix
new file mode 100644
index 000000000000..185789684c96
--- /dev/null
+++ b/pkgs/development/python-modules/jupyter-mimetypes/default.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pyarrow,
+  typing-extensions,
+  ipython,
+  numpy,
+  pandas,
+  pytest-timeout,
+  pytestCheckHook,
+  requests,
+  torch,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "jupyter-mimetypes";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "datalayer";
+    repo = "jupyter-mimetypes";
+    # Upstream does not tag releases; this is the "bump: 0.2.0" commit.
+    rev = "53d886c2e585cf0695cd39bae364168a10684bcf";
+    hash = "sha256-1jOETqY2JYKc3CHXlGFYaPt4Pcx2osiqtnTIAE8MTh8=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    pyarrow
+    typing-extensions
+  ];
+
+  nativeCheckInputs = [
+    ipython
+    numpy
+    pandas
+    pytest-timeout
+    pytestCheckHook
+    requests
+    torch
+    writableTmpDirAsHomeHook
+  ];
+
+  # These tests expect pandas DataFrame and Series to be serialized with Arrow,
+  # but with pandas 3 they are serialized with pickle: jupyter-mimetypes picks
+  # Arrow by the type's module path ("pandas.core.frame", "pandas.core.series"),
+  # which pandas 3 changed to "pandas". Pickle still round-trips them correctly.
+  disabledTests = [
+    "test_serialize_dataframe"
+    "test_serialize_series"
+    "test_serialize_object_dataframe"
+    "test_serialize_object_series"
+    "test_repr_mimebundle_data_types"
+    "test_repr_mimebundle_with_filters"
+    "test_memory_usage_with_large_dataframes"
+    "test_get_serialized_type_dataframe"
+    "test_get_serialized_type_series"
+    "test_get_mimetype_funcs_for_obj_dataframe"
+    "test_get_mimetype_funcs_for_obj_series"
+  ];
+
+  pythonImportsCheck = [ "jupyter_mimetypes" ];
+
+  meta = {
+    description = "Proxy objects for Arrow- and pickle-based serialization of Python objects in Jupyter MIME bundles";
+    homepage = "https://github.com/datalayer/jupyter-mimetypes";
+    license = lib.licenses.bsd3;
+    maintainers = [ lib.maintainers.ryota2357 ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3447055b9795..ae334daa8930 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9126,6 +9126,8 @@ self: super: with self; {
 
   jupyter-lsp = callPackage ../development/python-modules/jupyter-lsp { };
 
+  jupyter-mimetypes = callPackage ../development/python-modules/jupyter-mimetypes { };
+
   jupyter-nbextensions-configurator =
     callPackage ../development/python-modules/jupyter-nbextensions-configurator
       { };
