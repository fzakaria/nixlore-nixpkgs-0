From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sagemaker-mlflow: disable test that depends on older scikit-learn
Date: Mon, 23 Feb 2026 22:25:34 +0000
Message-ID: <493471.patch.731f77026bfb@nixpkgs.nixlore.dev>
In-Reply-To: <493471@nixpkgs.nixlore.dev>
References: <493471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493471/commits/731f77026bfbc0eb3f0ae8d70076d7d17a0e27af
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sagemaker-mlflow/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
index 4cb6d51a5fdf..096108afa892 100644
--- a/pkgs/development/python-modules/sagemaker-mlflow/default.nix
+++ b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
@@ -55,6 +55,10 @@ buildPythonPackage rec {
     "test_log_artifact"
     "test_presigned_url"
     "test_presigned_url_with_fields"
+
+    # https://github.com/aws/sagemaker-mlflow/issues/16
+    # TypeError: LogisticRegression.__init__() got an unexpected keyword argument 'multi_class'
+    "test_model_registry"
   ];
 
   meta = {
