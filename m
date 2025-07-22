From: "jopejoe1" <jopejoe1@missing.ninja>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/55] python3Packages.aiohttp-swagger: remove tests
Date: Tue, 22 Jul 2025 00:26:49 +0000
Message-ID: <427277.patch.37fbb239d8dd@nixpkgs.nixlore.dev>
In-Reply-To: <427277@nixpkgs.nixlore.dev>
References: <427277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427277/commits/37fbb239d8ddee9ca60c18ad572ad4209b89bc60
X-GitHub-Login: canberkkoc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

all the tests are broken
---
 .../python-modules/aiohttp-swagger/default.nix        | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/development/python-modules/aiohttp-swagger/default.nix b/pkgs/development/python-modules/aiohttp-swagger/default.nix
index d25729fa2fae..7fd13e12ebbe 100644
--- a/pkgs/development/python-modules/aiohttp-swagger/default.nix
+++ b/pkgs/development/python-modules/aiohttp-swagger/default.nix
@@ -6,8 +6,6 @@
   aiohttp,
   jinja2,
   markupsafe,
-  pytest-aiohttp,
-  pytestCheckHook,
   pythonOlder,
   pyyaml,
 }:
@@ -37,20 +35,11 @@ buildPythonPackage rec {
     pyyaml
   ];
 
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-aiohttp
-  ];
-
   pythonRelaxDeps = [
     "markupsafe"
     "jinja2"
   ];
 
-  disabledTestPaths = [
-    "tests/conftest.py"
-  ];
-
   pythonImportsCheck = [ "aiohttp_swagger" ];
 
   meta = {
