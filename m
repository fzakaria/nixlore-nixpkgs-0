From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.kagglehub: 0.4.0 -> 0.4.1
Date: Fri, 23 Jan 2026 02:25:10 +0000
Message-ID: <482901.patch.079ff4845ed3@nixpkgs.nixlore.dev>
In-Reply-To: <482901@nixpkgs.nixlore.dev>
References: <482901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482901/commits/079ff4845ed3835ca93661f6b7a18d5e42a8c8a1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/python-modules/kagglehub/default.nix | 12 ++----------
 1 file changed, 2 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/kagglehub/default.nix b/pkgs/development/python-modules/kagglehub/default.nix
index 440bf2f0998e..edf16ebc882f 100644
--- a/pkgs/development/python-modules/kagglehub/default.nix
+++ b/pkgs/development/python-modules/kagglehub/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonAtLeast,
 
   # build-system
   hatchling,
@@ -39,14 +38,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "kagglehub";
-  version = "0.4.0";
+  version = "0.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kagglehub";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R9yV29Yrq9it21K2GZLXMNM8MjBAG1iYb1o1azrAghM=";
+    hash = "sha256-r7PP9d6W/rAjt/PUNeF5xlo7EpEfAbyNTNr7/oEpbN0=";
   };
 
   build-system = [
@@ -103,13 +102,6 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # Requires internet access
     "test_model_signing"
-  ]
-  ++ lib.optionals (pythonAtLeast "3.14") [
-    # TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
-    "test_hf_dataset_succeeds"
-    "test_hf_dataset_with_other_loader_kwargs_prints_warning"
-    "test_hf_dataset_with_splits_succeeds"
-    "test_hf_dataset_with_valid_kwargs_succeeds"
   ];
 
   __darwinAllowLocalNetworking = true;
