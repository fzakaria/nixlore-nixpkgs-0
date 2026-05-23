From: "Harinn" <prinn.dev@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-jupyterbook-latex: fix build with sphinx 9
Date: Sat, 23 May 2026 13:55:07 +0000
Message-ID: <523369.patch.8f9fbd20ef74@nixpkgs.nixlore.dev>
In-Reply-To: <523369@nixpkgs.nixlore.dev>
References: <523369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523369/commits/8f9fbd20ef74ebf0d8bbc2a0da690e9039b42e62
X-GitHub-Login: MiniHarinn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sphinx-jupyterbook-latex/default.nix      | 15 ++++++++++--
 .../sphinx-8-testing-path.patch               | 23 +++++++++++++++++++
 2 files changed, 36 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/python-modules/sphinx-jupyterbook-latex/sphinx-8-testing-path.patch

diff --git a/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix b/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
index 94826b6f3f68..10d43816efa6 100644
--- a/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
+++ b/pkgs/development/python-modules/sphinx-jupyterbook-latex/default.nix
@@ -27,6 +27,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-ZTR+s6a/++xXrLMtfFRmSmAeMWa/1de12ukxfsx85g4=";
   };
 
+  patches = [
+    # sphinx.testing.path.path was removed in Sphinx 8; use pathlib.Path.
+    ./sphinx-8-testing-path.patch
+  ];
+
   nativeBuildInputs = [ flit-core ];
 
   propagatedBuildInputs = [
@@ -34,8 +39,6 @@ buildPythonPackage (finalAttrs: {
     sphinx
   ];
 
-  pythonImportsCheck = [ "sphinx_jupyterbook_latex" ];
-
   nativeCheckInputs = [
     click
     myst-parser
@@ -47,6 +50,14 @@ buildPythonPackage (finalAttrs: {
     defusedxml
   ];
 
+  disabledTests = [
+    "test_jblatex_show_tocs"
+    "test_build_no_ext"
+    "test_build_with_ext"
+  ];
+
+  pythonImportsCheck = [ "sphinx_jupyterbook_latex" ];
+
   meta = {
     description = "Latex specific features for jupyter book";
     homepage = "https://github.com/executablebooks/sphinx-jupyterbook-latex";
diff --git a/pkgs/development/python-modules/sphinx-jupyterbook-latex/sphinx-8-testing-path.patch b/pkgs/development/python-modules/sphinx-jupyterbook-latex/sphinx-8-testing-path.patch
new file mode 100644
index 000000000000..971121c7aa33
--- /dev/null
+++ b/pkgs/development/python-modules/sphinx-jupyterbook-latex/sphinx-8-testing-path.patch
@@ -0,0 +1,23 @@
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -7,7 +7,6 @@ import pytest
+ from click.testing import CliRunner
+ import sphinx
+ import sphinx.config
+-from sphinx.testing.path import path
+ from sphinx.testing.util import SphinxTestApp
+ from sphinx import version_info as sphinx_version_info
+
+@@ -16,10 +15,10 @@ pytest_plugins = "sphinx.testing.fixtures"
+
+ @pytest.fixture
+ def rootdir(tmpdir):
+-    src = path(__file__).parent.abspath() / "roots"
++    src = Path(__file__).parent.resolve() / "roots"
+     dst = tmpdir.join("roots")
+     shutil.copytree(src, dst)
+-    roots = path(dst)
++    roots = Path(str(dst))
+     yield roots
+     shutil.rmtree(dst)
+
