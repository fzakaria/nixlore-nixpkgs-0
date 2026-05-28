From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.insightface: 0.7.3 -> 1.0.1
Date: Thu, 28 May 2026 20:32:05 +0000
Message-ID: <525339.patch.7a5f7080e4fe@nixpkgs.nixlore.dev>
In-Reply-To: <525339@nixpkgs.nixlore.dev>
References: <525339@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525339/commits/7a5f7080e4fe630c9a3284d9e970819d31c0f757
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/insightface/default.nix    | 31 ++++++++++++-------
 1 file changed, 19 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/insightface/default.nix b/pkgs/development/python-modules/insightface/default.nix
index 621f25a3a799..45c384fa1b91 100644
--- a/pkgs/development/python-modules/insightface/default.nix
+++ b/pkgs/development/python-modules/insightface/default.nix
@@ -3,7 +3,6 @@
   albumentations,
   buildPythonPackage,
   cython,
-  easydict,
   fetchPypi,
   insightface,
   matplotlib,
@@ -11,9 +10,10 @@
   numpy,
   onnx,
   onnxruntime,
-  opencv4,
+  opencv-python,
   pillow,
-  prettytable,
+  pyside6,
+  reportlab,
   requests,
   setuptools,
   scipy,
@@ -26,12 +26,12 @@
 
 buildPythonPackage rec {
   pname = "insightface";
-  version = "0.7.3";
+  version = "1.0.1";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-8ZH3GWEuuzcBj0GTaBRQBUTND4bm/NZ2wCPzVMZo3fc=";
+    hash = "sha256-J68kiRu7pHDLNXOzZqD8yomJ/IUDyfjygejLpv1xYHU=";
   };
 
   build-system = [
@@ -40,23 +40,30 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
-    albumentations
-    easydict
-    matplotlib
     mxnet # used in insightface/commands/rec_add_mask_param.py
     numpy
     onnx
     onnxruntime
-    opencv4
-    pillow
-    prettytable
+    opencv-python
     requests
-    scikit-learn
     scikit-image
     scipy
     tqdm
   ];
 
+  optional-dependencies = {
+    gui = [
+      pillow
+      pyside6
+      reportlab
+      scikit-learn
+    ];
+    face3d = [
+      albumentations
+      matplotlib
+    ];
+  };
+
   # aarch64-linux tries to get cpu information from /sys, which isn't available
   # inside the nix build sandbox.
   dontUsePythonImportsCheck = stdenv.buildPlatform.system == "aarch64-linux";
