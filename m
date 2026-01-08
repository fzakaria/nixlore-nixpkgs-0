From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rapidocr-onnxruntime: disable tests when cudaSupport is enabled
Date: Thu, 08 Jan 2026 22:18:42 +0000
Message-ID: <478217.patch.9a6e37e67941@nixpkgs.nixlore.dev>
In-Reply-To: <478217@nixpkgs.nixlore.dev>
References: <478217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478217/commits/9a6e37e679410d1ed065e0c3301fea1767dec64f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 035019efc535cdb40fc7d88ba50dae60bc188f21)
---
 .../rapidocr-onnxruntime/default.nix          | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
index 6e4f3efadadb..1783e28f58a3 100644
--- a/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
+++ b/pkgs/development/python-modules/rapidocr-onnxruntime/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -19,6 +20,9 @@
 
   pytestCheckHook,
   requests,
+
+  cudaSupport ? config.cudaSupport,
+  rapidocr-onnxruntime,
 }:
 let
   version = "1.4.4";
@@ -115,10 +119,27 @@ buildPythonPackage {
     "test_long_img"
   ];
 
+  # Tests require access to a physical GPU to work, otherwise the interpreter crashes:
+  # Fatal Python error: Aborted
+  # File "/nix/store/..onnxruntime/capi/onnxruntime_inference_collection.py", line 561 in _create_inference_session
+  doCheck = !cudaSupport;
+
   # rapidocr-onnxruntime has been renamed to rapidocr by upstream since 2.0.0. However, some packages like open-webui still requires rapidocr-onnxruntime 1.4.4. Therefore we set no auto update here.
   # nixpkgs-update: no auto update
   passthru.skipBulkUpdate = true;
 
+  passthru.gpuCheck = rapidocr-onnxruntime.overridePythonAttrs (old: {
+    requiredSystemFeatures = [ "cuda" ];
+    doCheck = true;
+
+    disabledTests =
+      (old.disabledTests or [ ])
+      ++ lib.optionals cudaSupport [
+        # IndexError: list index out of range
+        "test_ort_cuda_warning"
+      ];
+  });
+
   meta = {
     changelog = "https://github.com/RapidAI/RapidOCR/releases/tag/${src.tag}";
     description = "Cross platform OCR Library based on OnnxRuntime";
