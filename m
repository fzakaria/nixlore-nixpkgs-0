From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.einops: 0.8.1 -> 0.8.2
Date: Thu, 28 May 2026 16:51:29 +0000
Message-ID: <525257.patch.be9c2b24ff75@nixpkgs.nixlore.dev>
In-Reply-To: <525257@nixpkgs.nixlore.dev>
References: <525257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525257/commits/be9c2b24ff759f4c8ae8c1b0acf3d13ab8ec7ca2
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/arogozhnikov/einops/compare/v0.8.1...v0.8.2

Changelog: https://github.com/arogozhnikov/einops/releases/tag/v0.8.2
---
 .../python-modules/einops/default.nix         | 21 ++++++++++++-------
 1 file changed, 13 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index 84ac540577c9..d240ce0c43d9 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -2,33 +2,37 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+
+  # build-system
   hatchling,
+
+  # tests
   jupyter,
   nbconvert,
   numpy,
   parameterized,
   pillow,
   pytestCheckHook,
-  writableTmpDirAsHomeHook,
   torch,
+  writableTmpDirAsHomeHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "einops";
-  version = "0.8.1";
+  version = "0.8.2";
   pyproject = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "arogozhnikov";
     repo = "einops";
-    tag = "v${version}";
-    hash = "sha256-J9m5LMOleHf2UziUbOtwf+DFpu/wBDcAyHUor4kqrR8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-d5Vbtkw/MChS2j2IC6j97wfVoKWZT9mU4OeXyEjm6ys=";
   };
 
   build-system = [ hatchling ];
 
   nativeCheckInputs = [
-    writableTmpDirAsHomeHook
     jupyter
     nbconvert
     numpy
@@ -36,6 +40,7 @@ buildPythonPackage rec {
     pillow
     pytestCheckHook
     torch
+    writableTmpDirAsHomeHook
   ];
 
   env.EINOPS_TEST_BACKENDS = "numpy";
@@ -51,10 +56,10 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   meta = {
-    changelog = "https://github.com/arogozhnikov/einops/releases/tag/${src.tag}";
     description = "Flexible and powerful tensor operations for readable and reliable code";
     homepage = "https://github.com/arogozhnikov/einops";
+    changelog = "https://github.com/arogozhnikov/einops/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.mit;
     maintainers = with lib.maintainers; [ yl3dy ];
   };
-}
+})
