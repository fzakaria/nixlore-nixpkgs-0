From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.nibe: 2.25.0 -> 2.26.0
Date: Thu, 03 Dec 2026 01:25:17 +0000
Message-ID: <596878.patch.b69094c801ea@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/b69094c801ea50e3a2f2799a256626e2cb3fc2c7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/yozik04/nibe/compare/2.25.0...2.26.0

Changelog: https://github.com/yozik04/nibe/releases/tag/2.26.0
---
 .../python-modules/nibe/default.nix           | 20 +++++++++----------
 1 file changed, 9 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index 464009883adb..72dee0598b46 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -1,42 +1,37 @@
 {
   lib,
-  aresponses,
   async-modbus,
-  async-timeout,
   asyncclick,
   buildPythonPackage,
   construct,
-  exceptiongroup,
   fetchFromGitHub,
   pandas,
   pytest-asyncio,
   pytestCheckHook,
   python-slugify,
   setuptools,
+  syrupy,
   tenacity,
+  textual,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "nibe";
-  version = "2.25.0";
+  version = "2.26.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "yozik04";
     repo = "nibe";
     tag = finalAttrs.version;
-    hash = "sha256-KilNRw/pO0a/x75yCUic58wyf7AD2sFyax+jk+mdxQc=";
+    hash = "sha256-wsGkpMSiC8sibmHPkg++YUEOnkObhEOeGkJgyaHyZ9M=";
   };
 
-  pythonRelaxDeps = [ "async-modbus" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
     async-modbus
-    async-timeout
     construct
-    exceptiongroup
     tenacity
   ];
 
@@ -45,13 +40,16 @@ buildPythonPackage (finalAttrs: {
       pandas
       python-slugify
     ];
-    cli = [ asyncclick ];
+    cli = [
+      asyncclick
+      textual
+    ];
   };
 
   nativeCheckInputs = [
-    aresponses
     pytest-asyncio
     pytestCheckHook
+    syrupy
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
