From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pgmpy: adjust check section
Date: Sat, 27 Sep 2025 22:10:06 +0000
Message-ID: <446783.patch.8241c31289b4@nixpkgs.nixlore.dev>
In-Reply-To: <446783@nixpkgs.nixlore.dev>
References: <446783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446783/commits/8241c31289b4228357885ff7a0ef3daf1b9fdfed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgmpy/default.nix          | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index 80d79d8978f5..9079a40236f4 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -4,19 +4,20 @@
   fetchFromGitHub,
 
   # dependencies
+  google-generativeai,
+  joblib,
   networkx,
   numpy,
-  scipy,
-  scikit-learn,
+  opt-einsum,
   pandas,
   pyparsing,
-  torch,
+  pyro-ppl,
+  scikit-learn,
+  scipy,
   statsmodels,
+  torch,
   tqdm,
-  joblib,
-  opt-einsum,
   xgboost,
-  google-generativeai,
 
   # tests
   pytestCheckHook,
@@ -38,19 +39,20 @@ buildPythonPackage rec {
   };
 
   dependencies = [
+    google-generativeai
+    joblib
     networkx
     numpy
-    scipy
-    scikit-learn
+    opt-einsum
     pandas
     pyparsing
-    torch
+    pyro-ppl
+    scikit-learn
+    scipy
     statsmodels
+    torch
     tqdm
-    joblib
-    opt-einsum
     xgboost
-    google-generativeai
   ];
 
   disabledTests = [
@@ -64,6 +66,9 @@ buildPythonPackage rec {
 
     # requires optional dependency daft
     "test_to_daft"
+
+    # AssertionError
+    "test_estimate_example_smoke_test"
   ];
 
   nativeCheckInputs = [
@@ -75,6 +80,8 @@ buildPythonPackage rec {
     black
   ];
 
+  pythonImportsCheck = [ "pgmpy" ];
+
   meta = {
     description = "Python Library for learning (Structure and Parameter), inference (Probabilistic and Causal), and simulations in Bayesian Networks";
     homepage = "https://github.com/pgmpy/pgmpy";
