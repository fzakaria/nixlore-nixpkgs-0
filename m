From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.uuid6: 2024.7.10 -> 2025.0.1
Date: Wed, 13 Aug 2025 01:22:40 +0000
Message-ID: <433248.patch.a53b1fd17a93@nixpkgs.nixlore.dev>
In-Reply-To: <433248@nixpkgs.nixlore.dev>
References: <433248@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433248/commits/a53b1fd17a9341181c1155179209849c916acaf1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/oittaa/uuid6-python/compare/refs/tags/2024.7.10...refs/tags/2025.0.1

Changelog: https://github.com/oittaa/uuid6-python/releases/tag/2025.0.1
---
 .../python-modules/uuid6/default.nix          | 26 +++++++------------
 1 file changed, 10 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/uuid6/default.nix b/pkgs/development/python-modules/uuid6/default.nix
index 256816442b56..967da8ae707d 100644
--- a/pkgs/development/python-modules/uuid6/default.nix
+++ b/pkgs/development/python-modules/uuid6/default.nix
@@ -1,44 +1,38 @@
 {
   lib,
   buildPythonPackage,
-  fetchPypi,
+  fetchFromGitHub,
   setuptools,
+  setuptools-scm,
   pytestCheckHook,
 }:
 buildPythonPackage rec {
   pname = "uuid6";
-  version = "2024.7.10";
+  version = "2025.0.1";
   pyproject = true;
 
-  src = fetchPypi {
-    inherit pname version;
-    hash = "sha256-LSnX9j9ZPKruoODQ3QrYEpycZjsp4ZvfiC6GS+3xj7A=";
+  src = fetchFromGitHub {
+    owner = "oittaa";
+    repo = "uuid6-python";
+    tag = version;
+    hash = "sha256-E8oBbD52zTDcpRCBsJXfSgpF7FPNSVB43uxvsA62XHU=";
   };
 
-  # https://github.com/oittaa/uuid6-python/blob/e647035428d984452b9906b75bb007198533dfb1/setup.py#L12-L19
-  env.GITHUB_REF = "refs/tags/${version}";
-
   build-system = [
     setuptools
+    setuptools-scm
   ];
 
   nativeCheckInputs = [
     pytestCheckHook
   ];
 
-  enabledTestPaths = [
-    "test/"
-  ];
-
-  disabledTestPaths = [
-    "test/test_uuid6.py"
-  ];
-
   pythonImportsCheck = [
     "uuid6"
   ];
 
   meta = {
+    changelog = "https://github.com/oittaa/uuid6-python/releases/tag/${src.tag}";
     description = "New time-based UUID formats which are suited for use as a database key";
     homepage = "https://github.com/oittaa/uuid6-python";
     license = lib.licenses.mit;
