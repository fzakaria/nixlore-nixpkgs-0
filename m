From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.pystiebeleltron: 0.9.2 -> 0.10.1
Date: Fri, 06 Nov 2026 01:24:14 +0000
Message-ID: <583840.patch.ece56c0df0be@nixpkgs.nixlore.dev>
In-Reply-To: <583840@nixpkgs.nixlore.dev>
References: <583840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583840/commits/ece56c0df0beebccc284dff75687e086e4fd330f
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ThyMYthOS/python-stiebel-eltron/compare/v0.9.2...v0.10.1

Changelog: https://github.com/ThyMYthOS/python-stiebel-eltron/releases/tag/v0.10.1
---
 .../python-modules/pystiebeleltron/default.nix            | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pystiebeleltron/default.nix b/pkgs/development/python-modules/pystiebeleltron/default.nix
index b532e0692a60..e2496989c791 100644
--- a/pkgs/development/python-modules/pystiebeleltron/default.nix
+++ b/pkgs/development/python-modules/pystiebeleltron/default.nix
@@ -3,6 +3,7 @@
   buildPythonPackage,
   fetchFromGitHub,
   hatchling,
+  jinja2,
   modbus-connection,
   pytestCheckHook,
   pytest-asyncio,
@@ -11,14 +12,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pystiebeleltron";
-  version = "0.9.2";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ThyMYthOS";
     repo = "python-stiebel-eltron";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aSl5JRpp9Mk5bBpXg8SQxDNNTFlkH1HaVT8FLUW8hf8=";
+    hash = "sha256-9g/ZM3h9ivySAYwDgbswwkIYXeG44IhOvgJyLnwdKps=";
   };
 
   build-system = [ hatchling ];
@@ -26,9 +27,10 @@ buildPythonPackage (finalAttrs: {
   dependencies = [
     modbus-connection
   ]
-  ++ modbus-connection.optional-dependencies.pymodbus;
+  ++ modbus-connection.optional-dependencies.tmodbus;
 
   nativeCheckInputs = [
+    jinja2
     pytestCheckHook
     pytest-asyncio
     pytest-mock
