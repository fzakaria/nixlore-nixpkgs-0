From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.jupyter-book: 1.0.4 -> 2.1.0
Date: Fri, 05 Dec 2025 18:00:20 +0000
Message-ID: <468187.patch.c5a97f2a7e20@nixpkgs.nixlore.dev>
In-Reply-To: <468187@nixpkgs.nixlore.dev>
References: <468187@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468187/commits/c5a97f2a7e20d2d6acd1b374b5e0274198da040d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter-book/jupyter-book/compare/v1.0.4...v2.1.0

Changelog: https://github.com/jupyter-book/jupyter-book/blob/refs/tags/v2.1.0/CHANGELOG.md
---
 .../python-modules/jupyter-book/default.nix   | 134 ++++++------------
 1 file changed, 40 insertions(+), 94 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-book/default.nix b/pkgs/development/python-modules/jupyter-book/default.nix
index 729289a8a4b7..dbfcd863f534 100644
--- a/pkgs/development/python-modules/jupyter-book/default.nix
+++ b/pkgs/development/python-modules/jupyter-book/default.nix
@@ -2,130 +2,76 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  fetchNpmDeps,
 
   # build-system
+  hatch-deps-selector,
+  hatch-jupyter-builder,
+  hatch-nodejs-version,
   hatchling,
 
+  # nativeBuildInputs
+  nodejs,
+  npmHooks,
+
   # dependencies
-  click,
-  jinja2,
-  jsonschema,
-  linkify-it-py,
-  myst-nb,
-  myst-parser,
-  pyyaml,
-  sphinx,
-  sphinx-comments,
-  sphinx-copybutton,
-  sphinx-external-toc,
-  sphinx-jupyterbook-latex,
-  sphinx-design,
-  sphinx-thebe,
-  sphinx-book-theme,
-  sphinx-togglebutton,
-  sphinxcontrib-bibtex,
-  sphinx-multitoc-numbering,
+  jupyter-core,
+  jupyter-server,
+  ipykernel,
+  nodeenv,
 
   # tests
-  jupytext,
-  pytest-regressions,
-  pytest-xdist,
-  pytestCheckHook,
-  sphinx-inline-tabs,
-  texsoup,
-  writableTmpDirAsHomeHook,
+  versionCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "jupyter-book";
-  version = "1.0.4";
+  version = "2.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyter-book";
     repo = "jupyter-book";
     tag = "v${version}";
-    hash = "sha256-04I9mzJMXCpvMiOeMD/Bg8FiymkRgHf/Yo9C1VcyTsw=";
+    hash = "sha256-Wh3ggKbV0mmcIbpIMsF09UH9ZyVOgpYAx4ppTSUHIKo=";
   };
 
-  build-system = [ hatchling ];
+  npmDeps = fetchNpmDeps {
+    inherit src;
+    hash = "sha256-oNTVzpjDb4bXIpuZcO/6f82UfOVxbkMMluwOKaNM5tE=";
+  };
 
-  pythonRelaxDeps = [
-    "myst-parser"
-    "sphinx"
+  build-system = [
+    hatch-deps-selector
+    hatch-jupyter-builder
+    hatch-nodejs-version
+    hatchling
   ];
 
-  dependencies = [
-    click
-    jinja2
-    jsonschema
-    linkify-it-py
-    myst-nb
-    myst-parser
-    pyyaml
-    sphinx
-    sphinx-comments
-    sphinx-copybutton
-    sphinx-external-toc
-    sphinx-jupyterbook-latex
-    sphinx-design
-    sphinx-thebe
-    sphinx-book-theme
-    sphinx-togglebutton
-    sphinxcontrib-bibtex
-    sphinx-multitoc-numbering
+  nativeBuildInputs = [
+    nodejs
+    npmHooks.npmConfigHook
   ];
 
-  pythonImportsCheck = [
-    "jupyter_book"
-    "jupyter_book.cli.main"
+  # jupyter-book requires node at runtime
+  propagatedBuildInputs = [
+    nodejs
   ];
 
-  nativeCheckInputs = [
-    jupytext
-    pytest-regressions
-    pytest-xdist
-    pytestCheckHook
-    sphinx-inline-tabs
-    texsoup
-    writableTmpDirAsHomeHook
+  dependencies = [
+    ipykernel
+    jupyter-core
+    jupyter-server
+    nodeenv
   ];
 
-  disabledTests = [
-    # touch the network
-    "test_create_from_cookiecutter"
-
-    # flaky?
-    "test_execution_timeout"
-
-    # require texlive
-    "test_toc"
-    "test_toc_latex_parts"
-    "test_toc_latex_urllink"
+  pythonImportsCheck = [ "jupyter_book" ];
 
-    # AssertionError: assert 'There was an error in building your book' in '1'
-    "test_build_errors"
-
-    # WARNING: Executing notebook failed: CellExecutionError [mystnb.exec]
-    "test_build_dirhtml_from_template"
-    "test_build_from_template"
-    "test_build_page"
-    "test_build_singlehtml_from_template"
-
-    # pytest.PytestUnraisableExceptionWarning: Exception ignored in: <sqlite3.Connection object at 0x115dcc9a0>
-    # ResourceWarning: unclosed database in <sqlite3.Connection object at 0x115dcc9a0>
-    "test_clean_book"
-    "test_clean_html"
-    "test_clean_html_latex"
-    "test_clean_latex"
-  ];
-
-  disabledTestPaths = [
-    # require texlive
-    "tests/test_pdf.py"
+  # No python tests
+  nativeCheckInputs = [
+    versionCheckHook
   ];
-
-  __darwinAllowLocalNetworking = true;
+  versionCheckProgramArg = "--version";
 
   meta = {
     description = "Build a book with Jupyter Notebooks and Sphinx";
