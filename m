From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.optimum: update dependencies
Date: Sat, 21 Mar 2026 15:19:53 +0000
Message-ID: <501969.patch.8ee3e5635309@nixpkgs.nixlore.dev>
In-Reply-To: <501969@nixpkgs.nixlore.dev>
References: <501969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501969/commits/8ee3e56353090fa6ac70990ca9b8d30a4cff7a50
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/optimum/default.nix        | 41 ++++---------------
 1 file changed, 8 insertions(+), 33 deletions(-)

diff --git a/pkgs/development/python-modules/optimum/default.nix b/pkgs/development/python-modules/optimum/default.nix
index e19e48bcffc8..8a884f4dfef4 100644
--- a/pkgs/development/python-modules/optimum/default.nix
+++ b/pkgs/development/python-modules/optimum/default.nix
@@ -15,14 +15,7 @@
   transformers,
 
   # optional-dependencies
-  diffusers,
-  h5py,
-  onnx,
-  onnxruntime,
-  protobuf,
-  tensorflow,
-  tf2onnx,
-  timm,
+  optimum-onnx,
 }:
 
 buildPythonPackage rec {
@@ -47,33 +40,16 @@ buildPythonPackage rec {
     packaging
     torch
     transformers
-  ]
-  ++ transformers.optional-dependencies.sentencepiece;
+  ];
 
   optional-dependencies = {
-    onnxruntime = [
-      onnx
-      datasets
-      protobuf
-      onnxruntime
-    ];
-    exporters = [
-      onnx
-      timm
-      onnxruntime
-      protobuf
+    onnx = [
+      optimum-onnx
     ];
-    exporters-tf = [
-      onnx
-      timm
-      h5py
-      tf2onnx
-      onnxruntime
-      numpy
-      datasets
-      tensorflow
-    ];
-    diffusers = [ diffusers ];
+    onnxruntime = [
+      optimum-onnx
+    ]
+    ++ optimum-onnx.optional-dependencies.onnxruntime;
     intel = [
       # optimum-intel
     ];
@@ -90,7 +66,6 @@ buildPythonPackage rec {
       # optimum-graphcore
     ];
     habana = [
-      transformers
       # optimum-habana
     ];
     neuron = [
