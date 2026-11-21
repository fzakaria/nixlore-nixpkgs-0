From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python314Packages.batchgenerators: 0.25.1 -> 0.25.6
Date: Sat, 21 Nov 2026 04:37:58 +0000
Message-ID: <591150.patch.775a55e81857@nixpkgs.nixlore.dev>
In-Reply-To: <591150@nixpkgs.nixlore.dev>
References: <591150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591150/commits/775a55e818575918ce782e54f2212599b9e4903c
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../batchgenerators/default.nix               | 21 +++++++------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/pkgs/development/python-modules/batchgenerators/default.nix b/pkgs/development/python-modules/batchgenerators/default.nix
index 61409228421b..7e8a8873fc75 100644
--- a/pkgs/development/python-modules/batchgenerators/default.nix
+++ b/pkgs/development/python-modules/batchgenerators/default.nix
@@ -4,8 +4,8 @@
   fetchFromGitHub,
   setuptools,
   pytestCheckHook,
-  future,
   numpy,
+  pandas,
   pillow,
   scipy,
   scikit-learn,
@@ -13,23 +13,23 @@
   threadpoolctl,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "batchgenerators";
-  version = "0.25.1";
+  version = "0.25.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MIC-DKFZ";
     repo = "batchgenerators";
-    tag = "v${version}";
-    hash = "sha256-lvsen2AFRwFjLMgxXBQ9/xxmCOBx2D2PBIl0KpOzR70=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Z4zeqFtYMB0l+kEtzQh++RvpAd6WSxXSzJOJ9NWPqnQ=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    future
     numpy
+    pandas
     pillow
     scipy
     scikit-learn
@@ -37,14 +37,8 @@ buildPythonPackage rec {
     threadpoolctl
   ];
 
-  # see https://github.com/MIC-DKFZ/batchgenerators/pull/78
-  pythonRemoveDeps = [ "unittest2" ];
-
   nativeCheckInputs = [ pytestCheckHook ];
 
-  # see https://github.com/MIC-DKFZ/batchgenerators/pull/78
-  disabledTestPaths = [ "tests/test_axis_mirroring.py" ];
-
   pythonImportsCheck = [
     "batchgenerators"
     "batchgenerators.augmentations"
@@ -57,7 +51,8 @@ buildPythonPackage rec {
   meta = {
     description = "2D and 3D image data augmentation for deep learning";
     homepage = "https://github.com/MIC-DKFZ/batchgenerators";
+    changelog = "https://github.com/MIC-DKFZ/batchgenerators/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ bcdarwin ];
   };
-}
+})
