From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.enocean-async: 0.4.2 -> 0.20.1
Date: Thu, 03 Dec 2026 01:24:51 +0000
Message-ID: <596878.patch.cca341cc1d98@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/cca341cc1d98aa8b773fc580316020111531444b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henningkerstan/enocean-async/compare/v0.4.2...v0.20.1

Changelog: https://github.com/henningkerstan/enocean-async/blob/v0.20.1/CHANGELOG.md
---
 .../python-modules/enocean-async/default.nix        | 13 ++++---------
 1 file changed, 4 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/enocean-async/default.nix b/pkgs/development/python-modules/enocean-async/default.nix
index fa23095331c0..e49701fcc098 100644
--- a/pkgs/development/python-modules/enocean-async/default.nix
+++ b/pkgs/development/python-modules/enocean-async/default.nix
@@ -3,16 +3,16 @@
   fetchFromGitHub,
   fetchpatch,
   lib,
-  pyserial-asyncio-fast,
   pytest-asyncio,
   pytestCheckHook,
   pythonOlder,
+  serialx,
   setuptools,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "enocean-async";
-  version = "0.4.2";
+  version = "0.20.1";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,13 +21,13 @@ buildPythonPackage (finalAttrs: {
     owner = "henningkerstan";
     repo = "enocean-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VBBZwNPBgJ9rXUaAVtRzgdebeDtfJCt7R1zOu3Eom80=";
+    hash = "sha256-kVV6JE9M2UNdwl07qADg1kcUUB/+UV0i/B74NNjbn04=";
   };
 
   build-system = [ setuptools ];
 
   dependencies = [
-    pyserial-asyncio-fast
+    serialx
   ];
 
   pythonImportsCheck = [ "enocean_async" ];
@@ -37,11 +37,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # tests have broken imports, fixed in 0.12.4
-    "tests/test_eep.py"
-  ];
-
   meta = {
     changelog = "https://github.com/henningkerstan/enocean-async/blob/${finalAttrs.src.tag}/CHANGELOG.md";
     description = "Async implementation of the EnOcean Serial Protocol Version 3";
