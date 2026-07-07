From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sagemaker-mlflow: 0.4.0 -> 0.5.0
Date: Tue, 07 Jul 2026 14:12:37 +0000
Message-ID: <539281.patch.577b3ec8cdc1@nixpkgs.nixlore.dev>
In-Reply-To: <539281@nixpkgs.nixlore.dev>
References: <539281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539281/commits/577b3ec8cdc1b6719ba9dd46227a7a900d9dbf84
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/sagemaker-mlflow/compare/v0.4.0...v0.5.0

Changelog: https://github.com/aws/sagemaker-mlflow/releases/tag/v0.5.0
---
 .../sagemaker-mlflow/default.nix              | 36 +++++++++++--------
 1 file changed, 22 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
index 06cfb393bdbe..2e13c49f21d9 100644
--- a/pkgs/development/python-modules/sagemaker-mlflow/default.nix
+++ b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
@@ -11,13 +11,16 @@
   mlflow-skinny,
 
   # tests
+  matplotlib,
+  pandas,
   pytestCheckHook,
   scikit-learn,
+  skops,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sagemaker-mlflow";
-  version = "0.4.0";
+  version = "0.5.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -25,9 +28,17 @@ buildPythonPackage (finalAttrs: {
     owner = "aws";
     repo = "sagemaker-mlflow";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QE40ZBW7N3GPC+eJqj5uzS3L+A6Wu2/LgHOiUsEXKMw=";
+    hash = "sha256-nSI1BGJ2hhzuHxnGjElDuPpuc2rRn2mX5+s4ZSuZna0=";
   };
 
+  # AssertionError: sagemaker_mlflow version is dev - 0.5.0.dev1
+  postPatch = ''
+    substituteInPlace VERSION \
+      --replace-fail \
+        "0.5.0.dev1" \
+        "${finalAttrs.version}"
+  '';
+
   build-system = [
     setuptools
   ];
@@ -40,10 +51,19 @@ buildPythonPackage (finalAttrs: {
   pythonImportsCheck = [ "sagemaker_mlflow" ];
 
   nativeCheckInputs = [
+    matplotlib
+    pandas
     pytestCheckHook
     scikit-learn
+    skops
   ];
 
+  # mlflow.exceptions.MlflowException: The filesystem tracking backend (e.g., './mlruns') is in maintenance mode and will not receive further updates.
+  # Please migrate to a database backend (e.g., 'sqlite:///mlflow.db') to access the latest MLflow features.
+  preCheck = ''
+    export MLFLOW_ALLOW_FILE_STORE=true
+  '';
+
   disabledTests = [
     # AssertionError: assert 's3' in '/build/source/not implemented/0/d3c16d2bad4245bf9fc68f86d2e7599d/artifacts'
     "test_log_metric"
@@ -56,18 +76,6 @@ buildPythonPackage (finalAttrs: {
     "test_log_artifact"
     "test_presigned_url"
     "test_presigned_url_with_fields"
-
-    # Exercises a `sqlite://` model-registry store, only available with the
-    # sqlalchemy backend of the full `mlflow` package (not `mlflow-skinny`).
-    "test_store_instantiation_none"
-  ];
-
-  disabledTestPaths = [
-    # `from mlflow.models import infer_signature` fails to import at collection
-    # time: `infer_signature` is only available in the full `mlflow` package,
-    # not in `mlflow-skinny`. Also see:
-    # https://github.com/aws/sagemaker-mlflow/issues/16
-    "test/integration/tests/test_model_registry.py"
   ];
 
   meta = {
