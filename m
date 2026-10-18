From: "Hleb Shauchenka" <me@marleb.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] immich-machine-learning: fix OpenVINO GPU session loading
Date: Sun, 18 Oct 2026 15:30:48 +0000
Message-ID: <575639.patch.2b1c6a6209e0@nixpkgs.nixlore.dev>
In-Reply-To: <575639@nixpkgs.nixlore.dev>
References: <575639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575639/commits/2b1c6a6209e0ca2cdaca7f3c63d338b3a7d24108
X-GitHub-Login: shgew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Resolve the OpenVINO C API and OpenCL loader through their Nix store paths. The upstream onnxruntime wheel bundles libopenvino_c.so next to its Python module, but the nixpkgs package provides it through openvino instead.

Assisted-by: oh-my-pi (openai-codex/gpt-6.1-sol)
---
 pkgs/by-name/im/immich-machine-learning/package.nix | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/pkgs/by-name/im/immich-machine-learning/package.nix b/pkgs/by-name/im/immich-machine-learning/package.nix
index 2536cd3d6455..dec5d9b09663 100644
--- a/pkgs/by-name/im/immich-machine-learning/package.nix
+++ b/pkgs/by-name/im/immich-machine-learning/package.nix
@@ -1,6 +1,8 @@
 {
   lib,
   immich,
+  ocl-icd,
+  openvino,
   python3,
   nixosTests,
   stdenv,
@@ -18,6 +20,12 @@ python.pkgs.buildPythonApplication (finalAttrs: {
 
   __structuredAttrs = true;
 
+  postPatch = ''
+    substituteInPlace immich_ml/sessions/ort.py \
+      --replace-fail 'Path(ort.__file__).parent / "capi" / "libopenvino_c.so"' '"${lib.getLib openvino}/lib/libopenvino_c.so"' \
+      --replace-fail '"libOpenCL.so.1"' '"${lib.getLib ocl-icd}/lib/libOpenCL.so.1"'
+  '';
+
   pythonRelaxDeps = [
     "onnx"
   ];
