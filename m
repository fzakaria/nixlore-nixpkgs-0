From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python314Packages.medvol: 0.0.20 -> 1.0.1
Date: Sun, 22 Nov 2026 22:55:42 +0000
Message-ID: <591895.patch.51e3ad419e99@nixpkgs.nixlore.dev>
In-Reply-To: <591895@nixpkgs.nixlore.dev>
References: <591895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591895/commits/51e3ad419e99d68e46226c67c8e9ea29cf58c8fa
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/medvol/default.nix         | 25 ++++++++++++++++---
 1 file changed, 22 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/medvol/default.nix b/pkgs/development/python-modules/medvol/default.nix
index 25cc38f01bed..699ffce4cd20 100644
--- a/pkgs/development/python-modules/medvol/default.nix
+++ b/pkgs/development/python-modules/medvol/default.nix
@@ -3,30 +3,49 @@
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
+  mlarray,
+  nibabel,
   numpy,
+  pynrrd,
   simpleitk,
+  # optional-dependencies
+  highdicom,
+  pydicom,
+  # nativeCheckInputs
+  pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "medvol";
-  version = "0.0.20";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "MIC-DKFZ";
     repo = "medvol";
     tag = "v${version}";
-    hash = "sha256-U73Whle2/4QwlU9MyRclB5o+pHWdpbCCiYJIdMsMoMg=";
+    hash = "sha256-R8A++5qlTdeSBp5DW7aj8l/JpWEzxqo5EinI7Jm5uy0=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
+    mlarray
+    nibabel
     numpy
+    pynrrd
     simpleitk
   ];
 
-  doCheck = false; # no tests
+  optional-dependencies.dicom = [
+    highdicom
+    pydicom
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ]
+  ++ optional-dependencies.dicom;
 
   pythonImportsCheck = [ "medvol" ];
 
