From: "Fabian Affolter" <fabian@affolter-engineering.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python313Packages.busylight-for-humans: 0.37.0 -> 0.45.2
Date: Sat, 27 Sep 2025 21:37:32 +0000
Message-ID: <446775.patch.385f435cc220@nixpkgs.nixlore.dev>
In-Reply-To: <446775@nixpkgs.nixlore.dev>
References: <446775@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446775/commits/385f435cc220c2d8c58e854dc4f19c2e8902d99e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/JnyJny/busylight/releases/tag/v0.45.2
---
 .../busylight-for-humans/default.nix          | 22 ++++++++++---------
 1 file changed, 12 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/busylight-for-humans/default.nix b/pkgs/development/python-modules/busylight-for-humans/default.nix
index 86fd257dc232..4f43864ea06f 100644
--- a/pkgs/development/python-modules/busylight-for-humans/default.nix
+++ b/pkgs/development/python-modules/busylight-for-humans/default.nix
@@ -2,39 +2,39 @@
   lib,
   bitvector-for-humans,
   buildPythonPackage,
-  fetchFromGitHub,
+  busylight-core,
   fastapi,
+  fetchFromGitHub,
+  hatchling,
   hidapi,
+  httpx,
   loguru,
-  poetry-core,
   pyserial,
   pytest-mock,
   pytestCheckHook,
-  pythonOlder,
   typer,
+  udevCheckHook,
   uvicorn,
   webcolors,
-  udevCheckHook,
 }:
 
 buildPythonPackage rec {
   pname = "busylight-for-humans";
-  version = "0.37.0";
+  version = "0.45.2";
   pyproject = true;
 
-  disabled = pythonOlder "3.9";
-
   src = fetchFromGitHub {
     owner = "JnyJny";
     repo = "busylight";
     tag = "v${version}";
-    hash = "sha256-uKuQy4ce6WTTpprAbQ6QE7WlotMlVacaDZ+dsvY1N58=";
+    hash = "sha256-G+l+jkHZzz3tX1CcC7Cq1iCFZPbeQ6CI4xCMkTWA5EE=";
   };
 
-  build-system = [ poetry-core ];
+  build-system = [ hatchling ];
 
   dependencies = [
     bitvector-for-humans
+    busylight-core
     hidapi
     loguru
     pyserial
@@ -50,10 +50,12 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
+    httpx
     pytestCheckHook
     pytest-mock
     udevCheckHook
-  ];
+  ]
+  ++ lib.flatten (builtins.attrValues optional-dependencies);
 
   disabledTestPaths = [ "tests/test_pydantic_models.py" ];
 
