From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/76] python3Packages.aiotedee: 0.2.27 -> 0.3.0
Date: Mon, 30 Mar 2026 05:26:21 +0000
Message-ID: <504899.patch.e753018af739@nixpkgs.nixlore.dev>
In-Reply-To: <504899@nixpkgs.nixlore.dev>
References: <504899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504899/commits/e753018af73996344e1e397a26e054f551a2cc96
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/zweckj/aiotedee/compare/v0.2.27...v0.3.0

Changelog: https://github.com/zweckj/aiotedee/releases/tag/v0.3.0
---
 .../python-modules/aiotedee/default.nix       | 20 ++++++++++++++-----
 1 file changed, 15 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/aiotedee/default.nix b/pkgs/development/python-modules/aiotedee/default.nix
index 51e9fa355e31..e1493f5d2261 100644
--- a/pkgs/development/python-modules/aiotedee/default.nix
+++ b/pkgs/development/python-modules/aiotedee/default.nix
@@ -1,31 +1,41 @@
 {
   lib,
   aiohttp,
+  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
+  mashumaro,
+  pytest-asyncio,
+  pytestCheckHook,
   setuptools,
 }:
 
 buildPythonPackage rec {
   pname = "aiotedee";
-  version = "0.2.27";
+  version = "0.3.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "aiotedee";
     tag = "v${version}";
-    hash = "sha256-yN5v/kZ3oX3HYqgQR33gyCkGkHaAdPpP1Q9Q0eavJJs=";
+    hash = "sha256-0+wUQRsMb9y8XUwwUX3exIzkaAFLYNUpsAr0MgnkMIo=";
   };
 
   build-system = [ setuptools ];
 
-  dependencies = [ aiohttp ];
+  dependencies = [
+    aiohttp
+    mashumaro
+  ];
 
   pythonImportsCheck = [ "aiotedee" ];
 
-  # Module has no tests
-  doCheck = false;
+  nativeCheckInputs = [
+    aioresponses
+    pytest-asyncio
+    pytestCheckHook
+  ];
 
   meta = {
     description = "Module to interact with Tedee locks";
