From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.guppy3: 3.1.5 -> 3.1.6
Date: Wed, 07 Jan 2026 11:37:39 +0000
Message-ID: <477713.patch.ec00d6974e15@nixpkgs.nixlore.dev>
In-Reply-To: <477713@nixpkgs.nixlore.dev>
References: <477713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/477713/commits/ec00d6974e15a60bedcdadb5daafc8da7e4c872f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zhuyifei1999/guppy3/compare/v3.1.5...v3.1.6

Changelog: https://github.com/zhuyifei1999/guppy3/blob/v3.1.6/ChangeLog
---
 pkgs/development/python-modules/guppy3/default.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/guppy3/default.nix b/pkgs/development/python-modules/guppy3/default.nix
index a77277a3d373..1e3c8857a172 100644
--- a/pkgs/development/python-modules/guppy3/default.nix
+++ b/pkgs/development/python-modules/guppy3/default.nix
@@ -2,23 +2,20 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  pythonOlder,
   setuptools,
   tkinter,
 }:
 
 buildPythonPackage rec {
   pname = "guppy3";
-  version = "3.1.5";
+  version = "3.1.6";
   pyproject = true;
 
-  disabled = pythonOlder "3.8";
-
   src = fetchFromGitHub {
     owner = "zhuyifei1999";
     repo = "guppy3";
     tag = "v${version}";
-    hash = "sha256-hgJcy4DRfZL50dCcRv2a6GJPDabsUMfDtq7HCXXYYz8=";
+    hash = "sha256-9pswuHLCxb/zLtyWfIRDmNPLFPamF4Ybb+7TbLf38fU=";
   };
 
   build-system = [ setuptools ];
@@ -31,6 +28,7 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "guppy" ];
 
   meta = {
+    changelog = "https://github.com/zhuyifei1999/guppy3/blob/${src.tag}/ChangeLog";
     description = "Python Programming Environment & Heap analysis toolset";
     homepage = "https://zhuyifei1999.github.io/guppy3/";
     license = lib.licenses.mit;
