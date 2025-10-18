From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/9] python3Packages.pysqueezebox: 0.12.1 -> 0.13.0
Date: Sat, 18 Oct 2025 03:11:54 +0000
Message-ID: <453107.patch.55f805648053@nixpkgs.nixlore.dev>
In-Reply-To: <453107@nixpkgs.nixlore.dev>
References: <453107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/453107/commits/55f805648053b70373a115c06a99e62c60abd9de
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rajlaud/pysqueezebox/compare/v0.12.1...v0.13.0

Changelog: https://github.com/rajlaud/pysqueezebox/releases/tag/v0.13.0
---
 .../python-modules/pysqueezebox/default.nix   | 22 +++++++------------
 1 file changed, 8 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/pysqueezebox/default.nix b/pkgs/development/python-modules/pysqueezebox/default.nix
index 6a0828f0a6b3..80e02eb3d5b8 100644
--- a/pkgs/development/python-modules/pysqueezebox/default.nix
+++ b/pkgs/development/python-modules/pysqueezebox/default.nix
@@ -1,34 +1,28 @@
 {
   lib,
   aiohttp,
-  async-timeout,
   buildPythonPackage,
   fetchFromGitHub,
   pytest-asyncio,
   pytestCheckHook,
-  pythonAtLeast,
-  pythonOlder,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "pysqueezebox";
-  version = "0.12.1";
+  version = "0.13.0";
   pyproject = true;
 
-  disabled = pythonOlder "3.10";
-
   src = fetchFromGitHub {
     owner = "rajlaud";
     repo = "pysqueezebox";
     tag = "v${version}";
-    hash = "sha256-Bi809OzIoQ2TJH77kZlsSSPEmDNgz6hAybmOXbFn3LM=";
+    hash = "sha256-1kkvqmmO197IjIcUlnmnKoeOq+0njbrgwogDU+ivIqw=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    async-timeout
     aiohttp
   ];
 
@@ -39,9 +33,9 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "pysqueezebox" ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [
-    # AttributeError: 'has_calls' is not a valid assertion. Use a spec for the mock if 'has_calls' is meant to be an attribute.
-    "test_verified_pause"
+  disabledTests = [
+    # Test contacts 192.168.1.1
+    "test_bad_response"
   ];
 
   disabledTestPaths = [
@@ -49,11 +43,11 @@ buildPythonPackage rec {
     "tests/test_integration.py"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Asynchronous library to control Logitech Media Server";
     homepage = "https://github.com/rajlaud/pysqueezebox";
     changelog = "https://github.com/rajlaud/pysqueezebox/releases/tag/${src.tag}";
-    license = licenses.asl20;
-    maintainers = with maintainers; [ nyanloutre ];
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ nyanloutre ];
   };
 }
