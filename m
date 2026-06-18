From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.booleanoperations: 0.9.0 -> 0.10.0
Date: Thu, 18 Jun 2026 22:00:30 +0000
Message-ID: <533118.patch.917e5f65050d@nixpkgs.nixlore.dev>
In-Reply-To: <533118@nixpkgs.nixlore.dev>
References: <533118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/533118/commits/917e5f65050d6662af05c288c090003c9a1c270c
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/typemytype/booleanOperations/compare/0.9.0...0.10.0

Changelog: https://github.com/typemytype/booleanOperations/releases/tag/0.10.0
---
 .../booleanoperations/default.nix             | 31 ++++++-------------
 1 file changed, 10 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/booleanoperations/default.nix b/pkgs/development/python-modules/booleanoperations/default.nix
index f0d01e3756e5..caab5892715f 100644
--- a/pkgs/development/python-modules/booleanoperations/default.nix
+++ b/pkgs/development/python-modules/booleanoperations/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   fonttools,
   pyclipper,
   defcon,
@@ -11,16 +11,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "booleanoperations";
-  version = "0.9.0";
+  version = "0.10.0";
   pyproject = true;
 
-  src = fetchPypi {
-    pname = "booleanOperations";
-    inherit version;
-    hash = "sha256-jPqCHDKtN0+hINay4LRE6+rFfJHmYxUoZF+hmsKigbg=";
-    extension = "zip";
+  src = fetchFromGitHub {
+    owner = "typemytype";
+    repo = "booleanOperations";
+    tag = finalAttrs.version;
+    hash = "sha256-IJyb6g2xwWj82Vm33Mtkqen1X/w0tSaP+Q/DtFc8Dd4=";
   };
 
   build-system = [
@@ -41,22 +41,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  disabledTests = [
-    # started failing with fonttools update from 4.55.3 -> 4.56.0
-    "test_QTail_reversed_difference"
-    "test_QTail_reversed_intersection"
-    "test_QTail_reversed_union"
-    "test_QTail_reversed_xor"
-    "test_Q_difference"
-    "test_Q_intersection"
-    "test_Q_union"
-    "test_Q_xor"
-  ];
-
   meta = {
+    changelog = "https://github.com/typemytype/booleanOperations/releases/tag/${finalAttrs.src.tag}";
     description = "Boolean operations on paths";
     homepage = "https://github.com/typemytype/booleanOperations";
     license = lib.licenses.mit;
     maintainers = [ lib.maintainers.sternenseemann ];
   };
-}
+})
