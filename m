From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.actron-neo-api: 0.5.5 -> 0.5.11
Date: Sat, 02 May 2026 04:30:56 +0000
Message-ID: <515738.patch.9fa8e635a793@nixpkgs.nixlore.dev>
In-Reply-To: <515738@nixpkgs.nixlore.dev>
References: <515738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515738/commits/9fa8e635a793e422ff057f13da04063ce5e7d12b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kclif9/actronneoapi/compare/v0.5.5...v0.5.11

Changelog: https://github.com/kclif9/actronneoapi/releases/tag/v0.5.6
           https://github.com/kclif9/actronneoapi/releases/tag/v0.5.7
           https://github.com/kclif9/actronneoapi/releases/tag/v0.5.8
           https://github.com/kclif9/actronneoapi/releases/tag/v0.5.9
           https://github.com/kclif9/actronneoapi/releases/tag/v0.5.10
           https://github.com/kclif9/actronneoapi/releases/tag/v0.5.11
---
 .../python-modules/actron-neo-api/default.nix      | 14 ++++++++------
 1 file changed, 8 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/actron-neo-api/default.nix b/pkgs/development/python-modules/actron-neo-api/default.nix
index 91c56ade8efa..ee9c51f11d14 100644
--- a/pkgs/development/python-modules/actron-neo-api/default.nix
+++ b/pkgs/development/python-modules/actron-neo-api/default.nix
@@ -1,34 +1,36 @@
 {
   aiohttp,
+  aiomqtt,
   buildPythonPackage,
   fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
   lib,
   pydantic,
   pytest-asyncio,
   pytestCheckHook,
-  setuptools,
-  setuptools-scm,
 }:
 
 buildPythonPackage rec {
   pname = "actron-neo-api";
-  version = "0.5.5";
+  version = "0.5.11";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kclif9";
     repo = "actronneoapi";
     tag = "v${version}";
-    hash = "sha256-bBPhwiJQYDBEPZKA1Cq94X9LYAmBkOWCI+4afrQntmw=";
+    hash = "sha256-1cXYMYS8quBVtUbv+Wrcvm13I47VuSKTHwwlQKvGcRI=";
   };
 
   build-system = [
-    setuptools
-    setuptools-scm
+    hatch-vcs
+    hatchling
   ];
 
   dependencies = [
     aiohttp
+    aiomqtt
     pydantic
   ];
 
