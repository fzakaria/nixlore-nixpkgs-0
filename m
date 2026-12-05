From: "b-rodrigues" <b-rodrigues@noreply>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sklearn2pmml: 0.132.0 -> 0.134.0
Date: Sat, 05 Dec 2026 06:55:36 +0000
Message-ID: <597824.patch.258f5463053a@nixpkgs.nixlore.dev>
In-Reply-To: <597824@nixpkgs.nixlore.dev>
References: <597824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597824/commits/258f5463053a45ad912224fd7c19fd8f883e0a42
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/jpmml/sklearn2pmml/compare/0.132.0...0.134.0

Assisted-by: OpenCode (Muse Spark 1.3 Contributor, model muse-spark-1.3-contributor)
---
 .../python-modules/sklearn2pmml/default.nix   | 27 ++++++++++++++-----
 1 file changed, 21 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/sklearn2pmml/default.nix b/pkgs/development/python-modules/sklearn2pmml/default.nix
index fa7c9ccc3377..c1ce640a6dc2 100644
--- a/pkgs/development/python-modules/sklearn2pmml/default.nix
+++ b/pkgs/development/python-modules/sklearn2pmml/default.nix
@@ -14,6 +14,8 @@
   scikit-learn,
 
   # tests
+  lxml,
+  polars,
   pytestCheckHook,
   statsmodels,
 }:
@@ -33,14 +35,14 @@ let
 in
 buildPythonPackage (finalAttrs: {
   pname = "sklearn2pmml";
-  version = "0.132.0";
+  version = "0.134.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jpmml";
     repo = "sklearn2pmml";
     tag = finalAttrs.version;
-    hash = "sha256-86nsTPmHVolQzyqK58QEFJJ77l4OFEhmmGD1AbaJbGg=";
+    hash = "sha256-yCBeSdId1pZ9zXibWoOpij/C7hveLXUPdd8z02evIsM=";
   };
 
   postPatch = ''
@@ -62,14 +64,27 @@ buildPythonPackage (finalAttrs: {
   ];
 
   nativeCheckInputs = [
+    lxml
+    polars
     pytestCheckHook
     statsmodels
   ];
 
-  enabledTestPaths = [
-    # Only run the main test suite; subpackage tests require
-    # sklearn-pandas which is not available in nixpkgs
-    "sklearn2pmml/tests"
+  disabledTestPaths = [
+    # Requires sklearn-pandas, which is unmaintained
+    # (no release in ~5 years) and not available in nixpkgs.
+    # Also requires sklego, which is not available in nixpkgs.
+    "sklearn2pmml/decoration/tests/test_decoration.py"
+    # Requires sklearn-pandas, which is unmaintained and not available in nixpkgs
+    "sklearn2pmml/preprocessing/tests/test_preprocessing.py"
+    # Requires sklearn-pandas, which is unmaintained and not available in nixpkgs
+    "sklearn2pmml/tests/test_sklearn2pmml.py"
+  ];
+
+  disabledTests = [
+    # Requires pcre2-py, which is broken in nixpkgs
+    # (depends on broken haskellPackages.memfd)
+    "PCRE2EngineTest"
   ];
 
   pythonImportsCheck = [ "sklearn2pmml" ];
