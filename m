From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.pyschlage: 2026.9.0 -> 2026.11.2
Date: Thu, 03 Dec 2026 01:25:34 +0000
Message-ID: <596878.patch.5bac251ce3a3@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/5bac251ce3a3167fae1609289b89012bde49d0d7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/dknowles2/pyschlage/compare/2026.9.0...2026.11.2

Changelog: https://github.com/dknowles2/pyschlage/releases/tag/2026.11.2
---
 .../python-modules/pyschlage/default.nix            | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyschlage/default.nix b/pkgs/development/python-modules/pyschlage/default.nix
index 80f32f15eb7c..5dea326dc459 100644
--- a/pkgs/development/python-modules/pyschlage/default.nix
+++ b/pkgs/development/python-modules/pyschlage/default.nix
@@ -1,9 +1,11 @@
 {
   lib,
+  aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
   pycognito,
   pytestCheckHook,
+  pytest-asyncio,
   pytest-timeout,
   requests,
   setuptools,
@@ -12,14 +14,14 @@
 
 buildPythonPackage rec {
   pname = "pyschlage";
-  version = "2026.9.0";
+  version = "2026.11.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dknowles2";
     repo = "pyschlage";
     tag = version;
-    hash = "sha256-P5YH3v03vWHRkVeOkrfMU/Xy5hPG2sk116/fVZVmsqU=";
+    hash = "sha256-rJjd4ea6RbGElFgCfTXF7SOPJzpHxPp2hYHds9Ec/h0=";
   };
 
   build-system = [
@@ -28,15 +30,22 @@ buildPythonPackage rec {
   ];
 
   dependencies = [
+    aiohttp
     pycognito
     requests
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
+    pytest-asyncio
     pytest-timeout
   ];
 
+  disabledTests = [
+    # relies on a bug in pycognito that has since been fixed
+    "test_check_token_dst_fallback"
+  ];
+
   pythonImportsCheck = [ "pyschlage" ];
 
   meta = {
