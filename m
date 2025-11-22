From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python313Packages.unstructured-inference: add additional inputs
Date: Sat, 22 Nov 2025 22:01:09 +0000
Message-ID: <464116.patch.687fe1237a8a@nixpkgs.nixlore.dev>
In-Reply-To: <464116@nixpkgs.nixlore.dev>
References: <464116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464116/commits/687fe1237a8aa494d493a570d8de9618f3f7f155
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../unstructured-inference/default.nix        | 22 ++++++++++++-------
 1 file changed, 14 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured-inference/default.nix b/pkgs/development/python-modules/unstructured-inference/default.nix
index 1cf9f989ca2b..3192eb3132e5 100644
--- a/pkgs/development/python-modules/unstructured-inference/default.nix
+++ b/pkgs/development/python-modules/unstructured-inference/default.nix
@@ -4,14 +4,17 @@
   fetchFromGitHub,
   setuptools,
   # runtime dependencies
-  layoutparser,
-  python-multipart,
+  accelerate,
+  detectron2,
   huggingface-hub,
-  opencv-python,
+  layoutparser,
+  onnx,
   onnxruntime,
-  transformers,
-  detectron2,
+  opencv-python,
   paddleocr,
+  python-multipart,
+  rapidfuzz,
+  transformers,
   # check inputs
   pytestCheckHook,
   coverage,
@@ -37,11 +40,14 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    layoutparser
-    python-multipart
+    accelerate
     huggingface-hub
-    opencv-python
+    layoutparser
+    onnx
     onnxruntime
+    opencv-python
+    python-multipart
+    rapidfuzz
     transformers
     # detectron2 # fails to build
     # paddleocr # 3.12 not yet supported
