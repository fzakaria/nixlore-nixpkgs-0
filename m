From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] frigate: disable failing onnxruntime optimization
Date: Mon, 23 Feb 2026 00:21:01 +0000
Message-ID: <493172.patch.96c05330aee2@nixpkgs.nixlore.dev>
In-Reply-To: <493172@nixpkgs.nixlore.dev>
References: <493172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493172/commits/96c05330aee29d8a189ff4694f45238f96ee9736
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Recent onnxruntime versions have a failing optimization with FP16
embedding models used in Frigate.
---
 .../fr/frigate/onnxruntime-compat.patch       | 19 +++++++++++++++++++
 pkgs/by-name/fr/frigate/package.nix           |  3 +++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/by-name/fr/frigate/onnxruntime-compat.patch

diff --git a/pkgs/by-name/fr/frigate/onnxruntime-compat.patch b/pkgs/by-name/fr/frigate/onnxruntime-compat.patch
new file mode 100644
index 000000000000..145c6e6722dc
--- /dev/null
+++ b/pkgs/by-name/fr/frigate/onnxruntime-compat.patch
@@ -0,0 +1,19 @@
+Disable the SimplifedLayerNormFusion optimization for onnxruntime embedding
+models to prevent a crash when using FP16 models (like jinna-clip-v1) with newer
+onnxruntime versions.
+
+https://github.com/microsoft/onnxruntime/issues/26717#issuecomment-3800462654
+
+
+diff --git a/frigate/embeddings/onnx/runner.py b/frigate/embeddings/onnx/runner.py
+index c34c97a8d..dca91daae 100644
+--- a/frigate/embeddings/onnx/runner.py
++++ b/frigate/embeddings/onnx/runner.py
+@@ -52,6 +52,7 @@ class ONNXModelRunner:
+                 model_path,
+                 providers=providers,
+                 provider_options=options,
++                disabled_optimizers=["SimplifiedLayerNormFusion"],
+             )
+ 
+     def get_input_names(self) -> list[str]:
diff --git a/pkgs/by-name/fr/frigate/package.nix b/pkgs/by-name/fr/frigate/package.nix
index 7036ecdde0b2..c159bef2ad1f 100644
--- a/pkgs/by-name/fr/frigate/package.nix
+++ b/pkgs/by-name/fr/frigate/package.nix
@@ -84,6 +84,7 @@ python3Packages.buildPythonApplication rec {
       hash = "sha256-1+n0n0yCtjfAHkXzsZdIF0iCVdPGmsG7l8/VTqBVEjU=";
     })
     ./ffmpeg.patch
+    # https://github.com/blakeblackshear/frigate/pull/21876
     ./ai-edge-litert.patch
     (fetchpatch {
       # peewee-migrate 0.14.x compat
@@ -95,6 +96,8 @@ python3Packages.buildPythonApplication rec {
       ];
       hash = "sha256-RrmwjE4SHJIUOYfqcCtMy9Pht7UXhHcoAZlFQv9aQFw=";
     })
+    # https://github.com/microsoft/onnxruntime/issues/26717
+    ./onnxruntime-compat.patch
   ];
 
   postPatch = ''
