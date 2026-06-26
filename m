From: "Tom Hunze" <dev@thunze.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.nibabel: 5.3.3 -> 5.4.2
Date: Fri, 26 Jun 2026 23:17:29 +0000
Message-ID: <535855.patch.d358a7ef59b2@nixpkgs.nixlore.dev>
In-Reply-To: <535855@nixpkgs.nixlore.dev>
References: <535855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535855/commits/d358a7ef59b2b5a5206850816aa8a2b2113f4432
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/nipy/nibabel/blob/5.4.2/Changelog
Diff: https://github.com/nipy/nibabel/compare/5.3.3...5.4.2
---
 .../python-modules/nibabel/default.nix        | 33 +++++++------------
 1 file changed, 11 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/nibabel/default.nix b/pkgs/development/python-modules/nibabel/default.nix
index 0873da577050..01d931aaeabb 100644
--- a/pkgs/development/python-modules/nibabel/default.nix
+++ b/pkgs/development/python-modules/nibabel/default.nix
@@ -2,8 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  fetchpatch2,
-  pythonAtLeast,
   pythonOlder,
 
   # build-system
@@ -17,6 +15,9 @@
   typing-extensions,
 
   # optional-dependencies
+  backports-zstd,
+  indexed-gzip,
+  matplotlib,
   pydicom,
   pillow,
   h5py,
@@ -27,28 +28,21 @@
   pytest-doctestplus,
   pytest-httpserver,
   pytest-xdist,
-  pytest7CheckHook,
+  pytestCheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "nibabel";
-  version = "5.3.3";
+  version = "5.4.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nipy";
     repo = "nibabel";
     tag = finalAttrs.version;
-    hash = "sha256-Kdz7kCY5QnA9OiV/FPW1RerjP1GGLn+YaTwFpA0dJAM=";
+    hash = "sha256-QzkmSI0JGdIXLc3XSPZrGrBYSq98tLFrozNNopR/ytg=";
   };
 
-  patches = [
-    (fetchpatch2 {
-      url = "https://github.com/nipy/nibabel/commit/3f40a3bc0c4bd996734576a15785ad0f769a963a.patch?full_index=1";
-      hash = "sha256-URsxgP6Sd5IIOX20GtAYtWBWOhw+Hiuhgu1oa8o8NXk=";
-    })
-  ];
-
   build-system = [
     hatch-vcs
     hatchling
@@ -62,14 +56,14 @@ buildPythonPackage (finalAttrs: {
   ++ lib.optionals (pythonOlder "3.13") [ typing-extensions ];
 
   optional-dependencies = lib.fix (self: {
-    all = self.dicom ++ self.dicomfs ++ self.minc2 ++ self.spm ++ self.zstd;
+    all = self.dicomfs ++ self.indexed_gzip ++ self.minc2 ++ self.spm ++ self.zstd;
     dicom = [ pydicom ];
     dicomfs = [ pillow ] ++ self.dicom;
+    indexed_gzip = [ indexed-gzip ];
     minc2 = [ h5py ];
     spm = [ scipy ];
-    zstd = [
-      # TODO: pyzstd
-    ];
+    viewers = [ matplotlib ];
+    zstd = lib.optionals (pythonOlder "3.14") [ backports-zstd ];
   });
 
   nativeCheckInputs = [
@@ -78,15 +72,10 @@ buildPythonPackage (finalAttrs: {
     pytest-doctestplus
     pytest-httpserver
     pytest-xdist
-    pytest7CheckHook
+    pytestCheckHook
   ]
   ++ finalAttrs.passthru.optional-dependencies.all;
 
-  disabledTests = lib.optionals (pythonAtLeast "3.14") [
-    # https://github.com/nipy/nibabel/issues/1390
-    "test_deprecator_maker"
-  ];
-
   meta = {
     homepage = "https://nipy.org/nibabel";
     changelog = "https://github.com/nipy/nibabel/blob/${finalAttrs.version}/Changelog";
