From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.sofar-modbus: 0.25.3 -> 0.32.0
Date: Thu, 03 Dec 2026 01:25:57 +0000
Message-ID: <596878.patch.baa7e701aa25@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/baa7e701aa25c1145cabe9b9071e7b96fafab1de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/darkrain-nl/sofar-modbus/compare/0.25.3...0.32.0

Changelog: https://github.com/darkrain-nl/sofar-modbus/releases/tag/0.32.0
---
 pkgs/development/python-modules/sofar-modbus/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sofar-modbus/default.nix b/pkgs/development/python-modules/sofar-modbus/default.nix
index 980d707f0836..db7ef7a8daca 100644
--- a/pkgs/development/python-modules/sofar-modbus/default.nix
+++ b/pkgs/development/python-modules/sofar-modbus/default.nix
@@ -7,18 +7,19 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytestCheckHook,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "sofar-modbus";
-  version = "0.25.3";
+  version = "0.32.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "darkrain-nl";
     repo = "sofar-modbus";
     tag = finalAttrs.version;
-    hash = "sha256-yd2ZHxVfxbtduMdgIHaj39juA9nA87G4pdRlLTojev8=";
+    hash = "sha256-4E1FpNZNBevcQzR+t3/jEbOUVy2h6+0MtNayHOnyfN8=";
   };
 
   nativeBuildInputs = [
@@ -37,6 +38,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    syrupy
   ];
 
   pythonImportsCheck = [
