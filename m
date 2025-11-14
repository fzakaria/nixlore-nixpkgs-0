From: "Paul Meyer" <katexochen0@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ultralytics: use opencv with gui support
Date: Fri, 14 Nov 2025 07:30:07 +0000
Message-ID: <461488.patch.83c39e84f0c5@nixpkgs.nixlore.dev>
In-Reply-To: <461488@nixpkgs.nixlore.dev>
References: <461488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461488/commits/83c39e84f0c5319376f040bc88405726da9f7af5
X-GitHub-Login: katexochen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Paul Meyer <katexochen0@gmail.com>
---
 pkgs/development/python-modules/ultralytics/default.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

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
