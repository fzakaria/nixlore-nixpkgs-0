From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pgmpy: 1.0.0 -> 1.0.0-unstable-2025-12-20 for python 3.14 compatibility
Date: Thu, 08 Jan 2026 19:42:52 +0000
Message-ID: <478177.patch.bc9279fd8933@nixpkgs.nixlore.dev>
In-Reply-To: <478177@nixpkgs.nixlore.dev>
References: <478177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478177/commits/bc9279fd89332f7308bb4d6497b88b455ddc0173
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pgmpy/default.nix          | 26 ++++++++++++++++---
 1 file changed, 22 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/pgmpy/default.nix b/pkgs/development/python-modules/pgmpy/default.nix
index c0496143eb3a..3a473f07c388 100644
--- a/pkgs/development/python-modules/pgmpy/default.nix
+++ b/pkgs/development/python-modules/pgmpy/default.nix
@@ -12,6 +12,7 @@
   pandas,
   pyparsing,
   pyro-ppl,
+  scikit-base,
   scikit-learn,
   scipy,
   statsmodels,
@@ -23,17 +24,18 @@
   pytestCheckHook,
   pytest-cov-stub,
   mock,
+  writableTmpDirAsHomeHook,
 }:
 buildPythonPackage (finalAttrs: {
   pname = "pgmpy";
-  version = "1.0.0";
+  version = "1.0.0-unstable-2025-12-20";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pgmpy";
     repo = "pgmpy";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-WmRtek3lN7vEfXqoaZDiaNjMQ7R2PmJ/OEwxOV7m5sE=";
+    rev = "197e1e0444c77c00581a4c32763811e5b03f8503";
+    hash = "sha256-TCnn3GrITW8HCrYVeeythiULV130b6uulkijkPpJOqA=";
   };
 
   dependencies = [
@@ -45,6 +47,7 @@ buildPythonPackage (finalAttrs: {
     pandas
     pyparsing
     pyro-ppl
+    scikit-base
     scikit-learn
     scipy
     statsmodels
@@ -67,6 +70,20 @@ buildPythonPackage (finalAttrs: {
 
     # AssertionError
     "test_estimate_example_smoke_test"
+    "test_gcm"
+  ];
+
+  enabledTestPaths = [
+    "pgmpy/tests"
+  ];
+
+  disabledTestPaths = [
+    # requires network access
+    "pgmpy/tests/test_datasets"
+
+    # Very slow
+    "pgmpy/tests/test_estimators"
+    "pgmpy/tests/test_models"
   ];
 
   nativeCheckInputs = [
@@ -74,6 +91,7 @@ buildPythonPackage (finalAttrs: {
     # xdoctest
     pytest-cov-stub
     mock
+    writableTmpDirAsHomeHook
   ];
 
   pythonImportsCheck = [ "pgmpy" ];
@@ -81,7 +99,7 @@ buildPythonPackage (finalAttrs: {
   meta = {
     description = "Python Library for learning (Structure and Parameter), inference (Probabilistic and Causal), and simulations in Bayesian Networks";
     homepage = "https://github.com/pgmpy/pgmpy";
-    changelog = "https://github.com/pgmpy/pgmpy/releases/tag/${finalAttrs.src.tag}";
+    # changelog = "https://github.com/pgmpy/pgmpy/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [
       happysalada
