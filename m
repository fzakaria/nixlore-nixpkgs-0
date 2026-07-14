From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] Revert "python3Packages.aioresponses: 0.7.8 -> 0.7.9"
Date: Tue, 14 Jul 2026 15:39:43 +0000
Message-ID: <541843.patch.adbf39fe2a50@nixpkgs.nixlore.dev>
In-Reply-To: <541843@nixpkgs.nixlore.dev>
References: <541843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/541843/commits/adbf39fe2a5021c6ad41786455b9b5d3a4993ea4
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 02303b8a37c1168705120724f955060434a44972.

Too many subtle breakages right now, let's retry that later.
---
 .../python-modules/aioresponses/default.nix     | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/python-modules/aioresponses/default.nix b/pkgs/development/python-modules/aioresponses/default.nix
index ab510850ce94..395f7387aef7 100644
--- a/pkgs/development/python-modules/aioresponses/default.nix
+++ b/pkgs/development/python-modules/aioresponses/default.nix
@@ -12,18 +12,17 @@
 
   # tests
   ddt,
-  pytest-asyncio,
   pytestCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "aioresponses";
-  version = "0.7.9";
+  version = "0.7.8";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-Hc+iiTj8AG8Eapg4OnwHrBgL56SSwe1Vf1zXsIBTV9M=";
+    hash = "sha256-uGHN/l3FjzuK+sewppc9XXsstgjdD2JT0WuO6Or23xE=";
   };
 
   patches = [
@@ -32,18 +31,23 @@ buildPythonPackage rec {
     ./aiohttp-3.14-compat.patch
   ];
 
-  build-system = [
+  postPatch = ''
+    # https://github.com/pnuckowski/aioresponses/pull/278
+    substituteInPlace aioresponses/core.py \
+      --replace-fail asyncio.iscoroutinefunction inspect.iscoroutinefunction
+  '';
+
+  nativeBuildInputs = [
     pbr
     setuptools
   ];
 
-  dependencies = [ aiohttp ];
+  propagatedBuildInputs = [ aiohttp ];
 
   pythonImportsCheck = [ "aioresponses" ];
 
   nativeCheckInputs = [
     ddt
-    pytest-asyncio
     pytestCheckHook
   ];
 
@@ -55,7 +59,6 @@ buildPythonPackage rec {
   ];
 
   meta = {
-    changelog = "https://github.com/pnuckowski/aioresponses/releases/tag/${version}";
     description = "Helper to mock/fake web requests in python aiohttp package";
     homepage = "https://github.com/pnuckowski/aioresponses";
     license = lib.licenses.mit;
