From: "Connor Baker" <ConnorBaker01@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.onnx-ir: 0.2.1 -> 1.1.0
Date: Thu, 22 Oct 2026 06:22:23 +0000
Message-ID: <577203.patch.e51dc4fea700@nixpkgs.nixlore.dev>
In-Reply-To: <577203@nixpkgs.nixlore.dev>
References: <577203@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577203/commits/e51dc4fea70036e65967e8a702c4ec9cff732eac
X-GitHub-Login: ConnorBaker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/onnx/ir-py/releases/tag/v1.1.0

- The safetensors 0.8.0 fix (onnx/ir-py#439) is part of 1.0.0.
- packaging is now a declared runtime dependency (onnx/ir-py#480).

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../python-modules/onnx-ir/default.nix        | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/python-modules/onnx-ir/default.nix b/pkgs/development/python-modules/onnx-ir/default.nix
index b243c78a1436..014da9e0470d 100644
--- a/pkgs/development/python-modules/onnx-ir/default.nix
+++ b/pkgs/development/python-modules/onnx-ir/default.nix
@@ -11,11 +11,10 @@
   ml-dtypes,
   numpy,
   onnx,
+  packaging,
   sympy,
   typing-extensions,
 
-  fetchpatch,
-
   # tests
   onnxruntime,
   parameterized,
@@ -27,7 +26,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "onnx-ir";
-  version = "0.2.1";
+  version = "1.1.0";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -35,20 +34,9 @@ buildPythonPackage (finalAttrs: {
     owner = "onnx";
     repo = "ir-py";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vdo8BiE7m9Qr3JktgcPGDZfykjcf/VYY39tfhtzOrpA=";
+    hash = "sha256-nsObjSOql27xzyyXupL7SCa6fjUQuPjGbBzKJRO+nTQ=";
   };
 
-  patches = [
-    # safetensors 0.8.0 changed `serialize_file` to require `TensorSpec` objects instead of plain
-    # dicts, breaking `save_safetensors`
-    # https://github.com/onnx/ir-py/pull/439
-    (fetchpatch {
-      name = "fix-safetensor-0.8.0-compat";
-      url = "https://github.com/onnx/ir-py/commit/c4780478d251f839ec1bacbea72d0a0948553285.patch";
-      hash = "sha256-99MeGU1B/534shCq9/TgrAPWscp+braXVcjAtnWQ3uY=";
-    })
-  ];
-
   build-system = [
     setuptools
   ];
@@ -57,6 +45,7 @@ buildPythonPackage (finalAttrs: {
     ml-dtypes
     numpy
     onnx
+    packaging
     sympy
     typing-extensions
   ];
