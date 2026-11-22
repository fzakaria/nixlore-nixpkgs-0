From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python314Packages.napari-nifti: 0.0.19 -> 1.0.0
Date: Sun, 22 Nov 2026 22:55:45 +0000
Message-ID: <591895.patch.2e0f5c0e493f@nixpkgs.nixlore.dev>
In-Reply-To: <591895@nixpkgs.nixlore.dev>
References: <591895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591895/commits/2e0f5c0e493fdb097aa2d55f576f2c408958eb9a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/napari-nifti/default.nix   | 20 +++++++++++++++----
 1 file changed, 16 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/napari-nifti/default.nix b/pkgs/development/python-modules/napari-nifti/default.nix
index ca0aa6be9043..d7166db9776e 100644
--- a/pkgs/development/python-modules/napari-nifti/default.nix
+++ b/pkgs/development/python-modules/napari-nifti/default.nix
@@ -3,28 +3,40 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  napari-mlarray,
   medvol,
+  numpy,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
 }:
 
 buildPythonPackage rec {
   pname = "napari-nifti";
-  version = "0.0.19";
+  version = "1.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MIC-DKFZ";
     repo = "napari-nifti";
     tag = "v${version}";
-    hash = "sha256-pj2olQ0znppG0xE/fpFNIGXx0nzN+lAgGdEOtrzS7Vc=";
+    hash = "sha256-vR0Wy6MN0GsWUIawT9u8ufltIPaa+j75WoWJcziAY8A=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ medvol ];
+  dependencies = [
+    medvol
+    napari-mlarray
+    numpy
+  ]
+  ++ medvol.optional-dependencies.dicom;
 
   pythonImportsCheck = [ "napari_nifti" ];
 
-  doCheck = false; # no tests
+  nativeCheckInputs = [
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ];
 
   meta = {
     description = "Napari plugin for reading and writing NIFTI files";
