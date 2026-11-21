From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nibe: 2.25.0 -> 2.26.0
Date: Sat, 21 Nov 2026 00:09:28 +0000
Message-ID: <591087.patch.b5438f5b2c72@nixpkgs.nixlore.dev>
In-Reply-To: <591087@nixpkgs.nixlore.dev>
References: <591087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591087/commits/b5438f5b2c72a8b271bd83305f97cf34fefbd519
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/yozik04/nibe/releases/tag/2.26.0
---
 pkgs/development/python-modules/nibe/default.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/nibe/default.nix b/pkgs/development/python-modules/nibe/default.nix
index 464009883adb..af0439d8c6ad 100644
--- a/pkgs/development/python-modules/nibe/default.nix
+++ b/pkgs/development/python-modules/nibe/default.nix
@@ -13,19 +13,21 @@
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
 
   pythonRelaxDeps = [ "async-modbus" ];
@@ -45,13 +47,17 @@ buildPythonPackage (finalAttrs: {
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
     aresponses
     pytest-asyncio
     pytestCheckHook
+    syrupy
   ]
   ++ lib.flatten (builtins.attrValues finalAttrs.passthru.optional-dependencies);
 
