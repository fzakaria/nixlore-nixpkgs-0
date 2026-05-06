From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/73] python3Packages.pyrainbird: 6.1.2 -> 6.3.1
Date: Wed, 06 May 2026 16:42:18 +0000
Message-ID: <517365.patch.3439b4d630ff@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/3439b4d630ffb91764436a899248cad4f5cc0bd1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/allenporter/pyrainbird/compare/6.1.2...6.3.1

Changelog: https://github.com/allenporter/pyrainbird/releases/tag/6.3.1
---
 .../python-modules/pyrainbird/default.nix     | 24 ++++++++++---------
 1 file changed, 13 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/pyrainbird/default.nix b/pkgs/development/python-modules/pyrainbird/default.nix
index 570efd84d753..4adc6007e3db 100644
--- a/pkgs/development/python-modules/pyrainbird/default.nix
+++ b/pkgs/development/python-modules/pyrainbird/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  aiohttp,
   aiohttp-retry,
   buildPythonPackage,
   fetchFromGitHub,
@@ -9,41 +10,43 @@
   parameterized,
   pycryptodome,
   pytest-aiohttp,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytest-cov-stub,
   pytest-golden,
   pytest-mock,
   pytestCheckHook,
   python-dateutil,
   pyyaml,
-  requests,
-  requests-mock,
-  responses,
   setuptools,
+  syrupy,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "pyrainbird";
-  version = "6.1.2";
+  version = "6.3.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "allenporter";
     repo = "pyrainbird";
     tag = finalAttrs.version;
-    hash = "sha256-ac/QzhdfvOpqKi8tjz2Udge2+AIg/yEQBmbYCu0i/0A=";
+    hash = "sha256-0hjHPoUJP/sRljn0VS3qXUa5OhbxzYl5u/086kksLiE=";
   };
 
   build-system = [ setuptools ];
 
+  pythonRelaxDeps = [
+    "aiohttp"
+  ];
+
   dependencies = [
+    aiohttp
     aiohttp-retry
     ical
     mashumaro
     pycryptodome
     python-dateutil
     pyyaml
-    requests
   ];
 
   __darwinAllowLocalNetworking = true;
@@ -51,14 +54,13 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     freezegun
     parameterized
-    (pytest-aiohttp.override { pytest-asyncio = pytest-asyncio_0; })
-    pytest-asyncio_0
+    pytest-aiohttp
+    pytest-asyncio
     pytest-cov-stub
     pytest-golden
     pytest-mock
     pytestCheckHook
-    requests-mock
-    responses
+    syrupy
   ];
 
   pythonImportsCheck = [ "pyrainbird" ];
