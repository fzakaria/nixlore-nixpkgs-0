From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.graspologic: 3.4.1 -> 3.4.4
Date: Tue, 18 Nov 2025 13:14:10 +0000
Message-ID: <462893.patch.481f21a3e7b2@nixpkgs.nixlore.dev>
In-Reply-To: <462893@nixpkgs.nixlore.dev>
References: <462893@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462893/commits/481f21a3e7b263cca4211ef89758b9cb6587a4b3
X-GitHub-Login: taranarmo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/graspologic-org/graspologic/compare/refs/tags/v3.4.1...refs/tags/v3.4.4

Changelog: https://github.com/graspologic-org/graspologic/releases/tag/v3.4.4
---
 .../python-modules/graspologic/default.nix    | 41 ++++++++++++++-----
 1 file changed, 31 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/graspologic/default.nix b/pkgs/development/python-modules/graspologic/default.nix
index bf443cb2d9e7..4b47a2761fff 100644
--- a/pkgs/development/python-modules/graspologic/default.nix
+++ b/pkgs/development/python-modules/graspologic/default.nix
@@ -3,12 +3,15 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   poetry-core,
   poetry-dynamic-versioning,
-  pytestCheckHook,
-  testfixtures,
+
+  # dependencies
   anytree,
   beartype,
+  future,
   gensim,
   graspologic-native,
   hyppo,
@@ -23,20 +26,34 @@
   statsmodels,
   typing-extensions,
   umap-learn,
+
+  # tests
+  pytestCheckHook,
+  testfixtures,
 }:
 
 buildPythonPackage rec {
   pname = "graspologic";
-  version = "3.4.1";
+  version = "3.4.4";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "graspologic-org";
     repo = "graspologic";
-    rev = "refs/tags/v${version}";
-    hash = "sha256-taX/4/uCQXW7yFykVHY78hJIGThEIycHwrEOZ3h1LPY=";
+    tag = "v${version}";
+    hash = "sha256-ulsb7jD/tIVEISjnNRif7VO+ZcXCAGIFl1SNZhOC7ik=";
   };
 
+  # Fix numpy 2 compat
+  postPatch = ''
+    substituteInPlace graspologic/utils/utils.py \
+      --replace-fail "np.float_" "np.float64"
+    substituteInPlace graspologic/embed/omni.py \
+      --replace-fail \
+        "A = np.array(graphs, copy=False, ndmin=3)" \
+        "A = np.asarray(graphs)"
+  '';
+
   build-system = [
     poetry-core
     poetry-dynamic-versioning
@@ -45,12 +62,14 @@ buildPythonPackage rec {
   pythonRelaxDeps = [
     "beartype"
     "hyppo"
+    "numpy"
     "scipy"
   ];
 
   dependencies = [
     anytree
     beartype
+    future
     gensim
     graspologic-native
     hyppo
@@ -82,19 +101,21 @@ buildPythonPackage rec {
 
   disabledTestPaths = [
     "docs"
-    "tests/test_sklearn.py"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # SIGABRT
     "tests/test_plot.py"
     "tests/test_plot_matrix.py"
+
+    # Hang forever
+    "tests/pipeline/embed/"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Package for graph statistical algorithms";
     homepage = "https://graspologic-org.github.io/graspologic";
-    changelog = "https://github.com/graspologic-org/graspologic/releases/tag/v${version}";
-    license = licenses.mit;
-    maintainers = with maintainers; [ bcdarwin ];
+    changelog = "https://github.com/graspologic-org/graspologic/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
   };
 }
