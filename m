From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/73] python3Packages.vehicle: 2.2.2 -> 3.0.0
Date: Wed, 06 May 2026 16:41:57 +0000
Message-ID: <517365.patch.91b3e3593e25@nixpkgs.nixlore.dev>
In-Reply-To: <517365@nixpkgs.nixlore.dev>
References: <517365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517365/commits/91b3e3593e25fa751b7ffd4c3f1dcba9655193ca
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/frenck/python-vehicle/compare/v2.2.2...v3.0.0

Changelog: https://github.com/frenck/python-vehicle/releases/tag/v3.0.0
---
 .../python-modules/vehicle/default.nix        | 21 ++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/vehicle/default.nix b/pkgs/development/python-modules/vehicle/default.nix
index fc181961e98f..f93df8a084d2 100644
--- a/pkgs/development/python-modules/vehicle/default.nix
+++ b/pkgs/development/python-modules/vehicle/default.nix
@@ -1,7 +1,7 @@
 {
   lib,
   aiohttp,
-  aresponses,
+  aioresponses,
   buildPythonPackage,
   fetchFromGitHub,
   mashumaro,
@@ -10,20 +10,22 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytestCheckHook,
+  rich,
   syrupy,
+  typer,
   yarl,
 }:
 
 buildPythonPackage rec {
   pname = "vehicle";
-  version = "2.2.2";
+  version = "3.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "frenck";
     repo = "python-vehicle";
     tag = "v${version}";
-    hash = "sha256-MPK5Aim/kGXLMOapttkp5ygl8gIlHv0675sBBf6kyAA=";
+    hash = "sha256-gmLBm3ru525cayhdRJ0Ccwsq+juZRQAAjCQQq7g0m+0=";
   };
 
   postPatch = ''
@@ -41,13 +43,21 @@ buildPythonPackage rec {
     yarl
   ];
 
+  optional-dependencies = {
+    cli = [
+      rich
+      typer
+    ];
+  };
+
   nativeCheckInputs = [
-    aresponses
+    aioresponses
     pytest-asyncio
     pytest-cov-stub
     pytestCheckHook
     syrupy
-  ];
+  ]
+  ++ lib.concatAttrValues optional-dependencies;
 
   pythonImportsCheck = [ "vehicle" ];
 
@@ -56,6 +66,7 @@ buildPythonPackage rec {
     homepage = "https://github.com/frenck/python-vehicle";
     changelog = "https://github.com/frenck/python-vehicle/releases/tag/v${version}";
     license = lib.licenses.mit;
+    mainProgram = "vehicle";
     maintainers = with lib.maintainers; [ fab ];
   };
 }
