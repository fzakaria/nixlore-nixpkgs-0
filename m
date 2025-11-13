From: "katexochen" <katexochen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python3Packages.ultralytics: Environment does not support cv2.imshow() or PIL Image.show()
Date: Thu, 13 Nov 2025 13:28:54 +0000
Message-ID: <461242.c3527824705@nixpkgs.nixlore.dev>
In-Reply-To: <461242@nixpkgs.nixlore.dev>
References: <461242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/461242#issuecomment-3527824705
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Possible solution (verified it works):

```diff
diff --git a/pkgs/development/python-modules/ultralytics/default.nix b/pkgs/development/python-modules/ultralytics/default.nix
index 4ae7aecd7d08..314f71c1c544 100644
--- a/pkgs/development/python-modules/ultralytics/default.nix
+++ b/pkgs/development/python-modules/ultralytics/default.nix
@@ -24,6 +24,7 @@
   torchvision,
   tqdm,
   ultralytics-thop,
+  opencv4Full,
 
   # tests
   pytestCheckHook,
@@ -31,6 +32,12 @@
   onnxruntime,
 }:
 
+let
+  opencv-python-gui = opencv-python.override {
+    opencv4 = opencv4Full;
+  };
+in
+
 buildPythonPackage rec {
   pname = "ultralytics";
   version = "8.3.221";
@@ -52,7 +59,7 @@ buildPythonPackage rec {
   dependencies = [
     lap
     matplotlib
-    opencv-python
+    opencv-python-gui
     pandas
     pillow
     polars
```
