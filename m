From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.otter-grader: 6.1.6 -> 7.0.0
Date: Sun, 30 Aug 2026 09:26:23 +0000
Message-ID: <557947.patch.26dc790becb8@nixpkgs.nixlore.dev>
In-Reply-To: <557947@nixpkgs.nixlore.dev>
References: <557947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557947/commits/26dc790becb8dffee626d863efbba2a93f5d9d43
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ucbds-infra/otter-grader/compare/v6.1.6...v7.0.0

Changelog: https://github.com/ucbds-infra/otter-grader/blob/refs/tags/v7.0.0/CHANGELOG.md
---
 .../python-modules/otter-grader/default.nix   | 56 +++++++++++++------
 1 file changed, 39 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/otter-grader/default.nix b/pkgs/development/python-modules/otter-grader/default.nix
index 42b5bbd5c31c..2992f1de3e6d 100644
--- a/pkgs/development/python-modules/otter-grader/default.nix
+++ b/pkgs/development/python-modules/otter-grader/default.nix
@@ -3,7 +3,11 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
+
+  # dependencies
   click,
   dill,
   fica,
@@ -15,43 +19,57 @@
   nbconvert,
   nbformat,
   pandas,
+  python-frontmatter,
   python-on-whales,
   pyyaml,
   requests,
   wrapt,
+
+  # optional-dependencies
+  # grading:
   ipykernel,
   jupyter-client,
   pypdf,
+  # plugins:
   google-api-python-client,
   google-auth-oauthlib,
   gspread,
   six,
+  # r:
   rpy2,
-  pytestCheckHook,
-  writableTmpDirAsHomeHook,
-  pytest-html,
+
+  # tests
+  R,
   matplotlib,
+  pytest-html,
+  pytestCheckHook,
+  quarto,
   tqdm,
-  R,
+  writableTmpDirAsHomeHook,
   rPackages,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "otter-grader";
-  version = "6.1.6";
+  version = "7.0.0";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "ucbds-infra";
     repo = "otter-grader";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bqBwDbxnvRm7W9r87YK9vwi3sSyoyqbdnqVs5HxOzsg=";
+    hash = "sha256-1YevahUFesCDEfmMTIGa6qO7DwBYmGFivWFJFap/Djw=";
   };
 
   build-system = [
     poetry-core
   ];
 
+  pythonRelaxDeps = [
+    "fica"
+    "wrapt"
+  ];
   dependencies = [
     click
     dill
@@ -64,6 +82,7 @@ buildPythonPackage (finalAttrs: {
     nbconvert
     nbformat
     pandas
+    python-frontmatter
     python-on-whales
     pyyaml
     requests
@@ -87,21 +106,16 @@ buildPythonPackage (finalAttrs: {
     ];
   };
 
-  pythonRelaxDeps = [
-    "fica"
-  ];
-
-  pythonImportsCheck = [
-    "otter"
-  ];
+  pythonImportsCheck = [ "otter" ];
 
   nativeCheckInputs = [
-    pytestCheckHook
-    writableTmpDirAsHomeHook
-    pytest-html
+    R
     matplotlib
+    pytest-html
+    pytestCheckHook
+    quarto
     tqdm
-    R
+    writableTmpDirAsHomeHook
   ]
   ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
@@ -118,9 +132,17 @@ buildPythonPackage (finalAttrs: {
     "test_notebooks_with_pdfs"
     "test_config_overrides_integration"
     "test_queue"
+
     # testthat 3.x assertion message format differs from the expected results in
     # this R Markdown test, causing a partial credit output mismatch
     "test_rmd"
+
+    # pandas 3 renamed the public classes' `__module__` to `pandas`:
+    # AssertionError: assert 'pandas.DataFrame' == 'pandas.core.frame.DataFrame'
+    "test_get_variable_type"
+
+    # Grading qmd files requires ottr>=1.6.0, but rPackages.ottr is 1.5.3
+    "test_qmd"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # socket.bind() fails under macOS sandbox
