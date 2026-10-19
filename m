From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.textacy: cleanup
Date: Mon, 19 Oct 2026 15:47:26 +0000
Message-ID: <576032.patch.6e6c006af6d3@nixpkgs.nixlore.dev>
In-Reply-To: <576032@nixpkgs.nixlore.dev>
References: <576032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576032/commits/6e6c006af6d3a376a08889ced83a48533fc3ad85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/textacy/default.nix        | 23 ++++++++++++-------
 1 file changed, 15 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/textacy/default.nix b/pkgs/development/python-modules/textacy/default.nix
index 651bee904baa..ee0648459a09 100644
--- a/pkgs/development/python-modules/textacy/default.nix
+++ b/pkgs/development/python-modules/textacy/default.nix
@@ -2,23 +2,30 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   setuptools,
+
+  # dependencies
   cachetools,
   cytoolz,
-  fetchPypi,
   floret,
   jellyfish,
   joblib,
-  matplotlib,
   networkx,
   numpy,
   pyphen,
-  pytestCheckHook,
   requests,
   scikit-learn,
   scipy,
   spacy,
   tqdm,
+
+  # optional-dependencies
+  matplotlib,
+
+  # tests
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -56,19 +63,19 @@ buildPythonPackage (finalAttrs: {
     vis = [ matplotlib ];
   };
 
+  pythonImportsCheck = [ "textacy" ];
+
   nativeCheckInputs = [ pytestCheckHook ];
 
   enabledTestPaths = [
     # Almost all tests have to deal with downloading a dataset, only test pure tests
-    "tests/test_constants.py"
     "tests/preprocessing/test_normalize.py"
-    "tests/similarity/test_edits.py"
-    "tests/preprocessing/test_resources.py"
     "tests/preprocessing/test_replace.py"
+    "tests/preprocessing/test_resources.py"
+    "tests/similarity/test_edits.py"
+    "tests/test_constants.py"
   ];
 
-  pythonImportsCheck = [ "textacy" ];
-
   meta = {
     description = "Higher-level text processing, built on spaCy";
     homepage = "https://textacy.readthedocs.io/";
