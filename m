From: "Sarah Clark" <seclark@nextquestion.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.unstructured-inference: fix build
Date: Tue, 03 Mar 2026 00:52:43 +0000
Message-ID: <496038.patch.cb1263d01825@nixpkgs.nixlore.dev>
In-Reply-To: <496038@nixpkgs.nixlore.dev>
References: <496038@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496038/commits/cb1263d018251deb35514240105e8f7b95129e96
X-GitHub-Login: sarahec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/unstructured-inference/default.nix      | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/unstructured-inference/default.nix b/pkgs/development/python-modules/unstructured-inference/default.nix
index dc9162b7732a..99a00417a5c2 100644
--- a/pkgs/development/python-modules/unstructured-inference/default.nix
+++ b/pkgs/development/python-modules/unstructured-inference/default.nix
@@ -5,13 +5,11 @@
   setuptools,
   # runtime dependencies
   accelerate,
-  detectron2,
   huggingface-hub,
   layoutparser,
   onnx,
   onnxruntime,
   opencv-python,
-  paddleocr,
   python-multipart,
   rapidfuzz,
   transformers,
@@ -39,6 +37,11 @@ buildPythonPackage rec {
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    # Wants >= 4.13.0.90 but the latest release is 4.13.0
+    "opencv-python"
+  ];
+
   dependencies = [
     accelerate
     huggingface-hub
