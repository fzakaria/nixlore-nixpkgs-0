From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.onnx-ir: 0.1.14_1 -> 0.2.0
Date: Tue, 24 Mar 2026 12:38:48 +0000
Message-ID: <503034.patch.0682f38932c2@nixpkgs.nixlore.dev>
In-Reply-To: <503034@nixpkgs.nixlore.dev>
References: <503034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503034/commits/0682f38932c2f4b52718727d880d1394d9dd425f
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/onnx/ir-py/compare/v0.1.14_1...v0.2.0

Changelog: https://github.com/onnx/ir-py/releases/tag/v0.2.0
---
 pkgs/development/python-modules/onnx-ir/default.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/onnx-ir/default.nix b/pkgs/development/python-modules/onnx-ir/default.nix
index fd2dc9033d38..c4dbfc72ac66 100644
--- a/pkgs/development/python-modules/onnx-ir/default.nix
+++ b/pkgs/development/python-modules/onnx-ir/default.nix
@@ -11,26 +11,28 @@
   ml-dtypes,
   numpy,
   onnx,
+  sympy,
   typing-extensions,
 
   # tests
   onnxruntime,
   parameterized,
   pytestCheckHook,
+  safetensors,
   torch,
   tqdm,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "onnx-ir";
-  version = "0.1.14_1";
+  version = "0.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "onnx";
     repo = "ir-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-mlUz5LGMtW4q78lBcbjo96V7k6NL+mt1lSvOU/6GEOY=";
+    hash = "sha256-U6N1vnsvp2Tr2qSIl9gsUnrKDjeUuUXAXx6ZyRnUTKM=";
   };
 
   build-system = [
@@ -41,6 +43,7 @@ buildPythonPackage (finalAttrs: {
     ml-dtypes
     numpy
     onnx
+    sympy
     typing-extensions
   ];
 
@@ -50,6 +53,7 @@ buildPythonPackage (finalAttrs: {
     onnxruntime
     parameterized
     pytestCheckHook
+    safetensors
     torch
     tqdm
   ];
