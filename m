From: "BatteredBunny" <ayes2022@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.flash-linear-attention: 0.5.1 -> 0.5.2
Date: Mon, 03 Aug 2026 08:12:44 +0000
Message-ID: <548719.patch.a1ac309c6641@nixpkgs.nixlore.dev>
In-Reply-To: <548719@nixpkgs.nixlore.dev>
References: <548719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548719/commits/a1ac309c664136c0f0d55277223d8c48602be0e2
X-GitHub-Login: BatteredBunny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../flash-linear-attention/default.nix        | 23 +++++++++++++------
 1 file changed, 16 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/flash-linear-attention/default.nix b/pkgs/development/python-modules/flash-linear-attention/default.nix
index 14fd32763b38..e8ea968b3be0 100644
--- a/pkgs/development/python-modules/flash-linear-attention/default.nix
+++ b/pkgs/development/python-modules/flash-linear-attention/default.nix
@@ -2,7 +2,6 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
 
   # build-system
   setuptools,
@@ -13,42 +12,52 @@
   transformers,
 
   # optional-dependencies
+  tilelang,
   causal-conv1d,
+  pandas,
+  pytest-xdist,
   matplotlib,
   datasets,
   pytest,
+  triton,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "flash-linear-attention";
-  version = "0.5.1";
+  version = "0.5.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "fla-org";
     repo = "flash-linear-attention";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-vxNbZ+FkxJh2E0TF09Z7ghkm8eas7Q96heeSXwgV4uU=";
+    hash = "sha256-Z4TEy8ycUA9NNw/yA4uIJHooqsmXUF2EIG0Lo454NXg=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
     einops
-    torch
+    torch # Requires torch to function
     transformers
   ];
 
   optional-dependencies = {
-    # tilelang = [ tilelang ];
+    cuda = [ triton ];
+    cpu = [ triton ];
+    tilelang = [ tilelang ];
     conv1d = [ causal-conv1d ];
     benchmark = [
       matplotlib
+      pandas
       datasets
     ];
-    test = [ pytest ];
+    test = [
+      pytest
+      pytest-xdist
+    ];
   };
 
   # Tests require a GPU
