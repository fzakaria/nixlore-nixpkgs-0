From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sagemaker-mlflow: 0.1.1 -> .0.2.0
Date: Tue, 02 Dec 2025 12:48:33 +0000
Message-ID: <467110.patch.4a9872f96faf@nixpkgs.nixlore.dev>
In-Reply-To: <467110@nixpkgs.nixlore.dev>
References: <467110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/467110/commits/4a9872f96faf95130a9591a51e236b3d4e0859a7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/aws/sagemaker-mlflow/compare/v0.1.1...v.0.2.0

Changelog: https://github.com/aws/sagemaker-mlflow/releases/tag/v.0.2.0
---
 .../python-modules/sagemaker-mlflow/default.nix     | 13 +++----------
 1 file changed, 3 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/sagemaker-mlflow/default.nix b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
index d626f55d6709..8da11f1551e4 100644
--- a/pkgs/development/python-modules/sagemaker-mlflow/default.nix
+++ b/pkgs/development/python-modules/sagemaker-mlflow/default.nix
@@ -17,21 +17,16 @@
 
 buildPythonPackage rec {
   pname = "sagemaker-mlflow";
-  version = "0.1.1";
+  version = ".0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "aws";
     repo = "sagemaker-mlflow";
     tag = "v${version}";
-    hash = "sha256-mHwlP1bVkUiT6RbVf8YLHG+tzkw5+UVrPzcExgcEoJM=";
+    hash = "sha256-EmfEqL+J+cZVdBfUJtAPHpUZCoDV4X1yRfVJYWky1HU=";
   };
 
-  postPatch = ''
-    substituteInPlace VERSION \
-      --replace-fail "${version}.dev0" "${version}"
-  '';
-
   build-system = [
     setuptools
   ];
@@ -41,9 +36,7 @@ buildPythonPackage rec {
     mlflow
   ];
 
-  pythonImportsCheck = [
-    "sagemaker_mlflow"
-  ];
+  pythonImportsCheck = [ "sagemaker_mlflow" ];
 
   nativeCheckInputs = [
     pytestCheckHook
