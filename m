From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enocean-async: 0.4.2 -> 0.13.5
Date: Tue, 28 Apr 2026 23:26:31 +0000
Message-ID: <514588.patch.ac5ad333dd5b@nixpkgs.nixlore.dev>
In-Reply-To: <514588@nixpkgs.nixlore.dev>
References: <514588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514588/commits/ac5ad333dd5bfa52e529e170c066c4faf027272b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henningkerstan/enocean-async/compare/v0.4.2...v0.13.5

Changelog: https://github.com/henningkerstan/enocean-async/blob/v0.13.5/CHANGELOG.md
---
 .../python-modules/enocean-async/default.nix        | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/enocean-async/default.nix b/pkgs/development/python-modules/enocean-async/default.nix
index a92f9dd4d86f..7f61e335db54 100644
--- a/pkgs/development/python-modules/enocean-async/default.nix
+++ b/pkgs/development/python-modules/enocean-async/default.nix
@@ -3,16 +3,16 @@
   fetchFromGitHub,
   fetchpatch,
   lib,
-  pyserial-asyncio-fast,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  serialx,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "enocean-async";
-  version = "0.4.2";
+  version = "0.13.5";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,13 +21,13 @@ buildPythonPackage (finalAttrs: {
     owner = "henningkerstan";
     repo = "enocean-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VBBZwNPBgJ9rXUaAVtRzgdebeDtfJCt7R1zOu3Eom80=";
+    hash = "sha256-D0ocHDr75cwPK7Ci3sq+I1bk/152m2dL+jXgGBNQjMc=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    pyserial-asyncio-fast
+    serialx
   ];
 
   pythonImportsCheck = [ "enocean_async" ];
@@ -37,11 +37,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # tests have broken imports, fixed in 0.12.4
-    "tests/test_eep.py"
-  ];
-
   meta = {
     changelog = "https://github.com/henningkerstan/enocean-async/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Async implementation of the EnOcean Serial Protocol Version 3";
