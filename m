From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.kagglehub: 0.3.13 -> 0.4.0
Date: Fri, 16 Jan 2026 13:38:17 +0000
Message-ID: <480695.patch.3d79e9b0e175@nixpkgs.nixlore.dev>
In-Reply-To: <480695@nixpkgs.nixlore.dev>
References: <480695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/480695/commits/3d79e9b0e175e3d0e8af4ea2cf8653888d2a4299
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Kaggle/kagglehub/compare/v0.3.13...v0.4.0

Changelog: https://github.com/Kaggle/kagglehub/blob/v0.4.0/CHANGELOG.md
---
 .../python-modules/kagglehub/default.nix      | 24 +++++++++++++------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/kagglehub/default.nix b/pkgs/development/python-modules/kagglehub/default.nix
index 258e68c855b9..440bf2f0998e 100644
--- a/pkgs/development/python-modules/kagglehub/default.nix
+++ b/pkgs/development/python-modules/kagglehub/default.nix
@@ -2,11 +2,13 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   hatchling,
 
   # dependencies
+  kagglesdk,
   packaging,
   pyyaml,
   requests,
@@ -35,16 +37,16 @@
   writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "kagglehub";
-  version = "0.3.13";
+  version = "0.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Kaggle";
     repo = "kagglehub";
-    tag = "v${version}";
-    hash = "sha256-pwQZhNtps2wZeLlMMsX0M8t6qBuEdL3m/Kjf0Qdk0PM=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-R9yV29Yrq9it21K2GZLXMNM8MjBAG1iYb1o1azrAghM=";
   };
 
   build-system = [
@@ -52,6 +54,7 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    kagglesdk
     packaging
     pyyaml
     requests
@@ -90,7 +93,7 @@ buildPythonPackage rec {
     pytestCheckHook
     writableTmpDirAsHomeHook
   ]
-  ++ optional-dependencies.pandas-datasets;
+  ++ finalAttrs.passthru.optional-dependencies.pandas-datasets;
 
   disabledTestPaths = [
     # Require internet access
@@ -100,6 +103,13 @@ buildPythonPackage rec {
   disabledTests = [
     # Requires internet access
     "test_model_signing"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # TypeError: Pickler._batch_setitems() takes 2 positional arguments but 3 were given
+    "test_hf_dataset_succeeds"
+    "test_hf_dataset_with_other_loader_kwargs_prints_warning"
+    "test_hf_dataset_with_splits_succeeds"
+    "test_hf_dataset_with_valid_kwargs_succeeds"
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -107,8 +117,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python library to access Kaggle resources";
     homepage = "https://github.com/Kaggle/kagglehub";
-    changelog = "https://github.com/Kaggle/kagglehub/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/Kaggle/kagglehub/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
