From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.systembridgeconnector: 5.4.3 -> 5.20.0
Date: Tue, 27 Oct 2026 23:39:48 +0000
Message-ID: <579851.patch.518a71bcd452@nixpkgs.nixlore.dev>
In-Reply-To: <579851@nixpkgs.nixlore.dev>
References: <579851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579851/commits/518a71bcd45218338f69da12b93d3db6b5f4a96e
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/timmo001/system-bridge/releases/tag/5.20.0
---
 .../systembridgeconnector/default.nix         | 34 +++++++++++++------
 1 file changed, 23 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index 56b2c5371dd6..8b1438166019 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -6,39 +6,51 @@
   aiohttp,
   incremental,
   packaging,
-  systembridgemodels,
+  pyprojectVersionPatchHook,
   pytest-aiohttp,
   pytest-socket,
   pytestCheckHook,
-  syrupy_5,
+  pythonOlder,
+  syrupy,
 }:
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "5.4.3";
+  version = "5.20.0";
   pyproject = true;
 
+  disabled = pythonOlder "3.14";
+
   src = fetchFromGitHub {
     owner = "timmo001";
-    repo = "system-bridge-connector";
+    repo = "system-bridge";
     tag = version;
-    hash = "sha256-gkZRvS0abfXFEz2oRuaGJRmhFoxe92F3czNkahNdTm8=";
+    hash = "sha256-Cm03PEl99dMhljOvvb7ziXMrsaqsNMVKgvtOUVBBf/E=";
   };
 
+  sourceRoot = "${src.name}/connector/python";
+
   postPatch = ''
-    substituteInPlace setup.py \
-      --replace-fail .dev0 ""
+    substituteInPlace pyproject.toml \
+      --replace-fail setuptools==84.1.0 setuptools
   '';
 
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
   build-system = [
     incremental
     setuptools
   ];
 
+  pythonRelaxDeps = [
+    "aiohttp"
+  ];
+
   dependencies = [
     aiohttp
     packaging
-    systembridgemodels
   ];
 
   pythonImportsCheck = [ "systembridgeconnector" ];
@@ -47,7 +59,7 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-socket
     pytestCheckHook
-    syrupy_5
+    syrupy
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -65,9 +77,9 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/timmo001/system-bridge-connector/releases/tag/${version}";
+    changelog = "https://github.com/timmo001/system-bridge/releases/tag/${src.tag}";
     description = "This is the connector package for the System Bridge project";
-    homepage = "https://github.com/timmo001/system-bridge-connector";
+    homepage = "https://github.com/timmo001/system-bridge/tree/dev/connector/python";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ dotlambda ];
   };
