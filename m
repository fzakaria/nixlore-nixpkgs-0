From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 61/91] python3Packages.dsmr-parser: 1.5 -> 1.7.0
Date: Wed, 03 Jun 2026 02:53:56 +0000
Message-ID: <527384.patch.c2f2b8674a4e@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/c2f2b8674a4edf2016bc0a87c6339b0959017844
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/ndokter/dsmr_parser/compare/v.1.5...v1.7.0

Changelog: https://github.com/ndokter/dsmr_parser/releases/tag/v1.7.0
---
 .../python-modules/dsmr-parser/default.nix       | 16 +++++-----------
 1 file changed, 5 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/dsmr-parser/default.nix b/pkgs/development/python-modules/dsmr-parser/default.nix
index d9d95005fc8e..8f383bd1bb2b 100644
--- a/pkgs/development/python-modules/dsmr-parser/default.nix
+++ b/pkgs/development/python-modules/dsmr-parser/default.nix
@@ -3,25 +3,23 @@
   buildPythonPackage,
   dlms-cosem,
   fetchFromGitHub,
-  pyserial,
-  pyserial-asyncio-fast,
   pytestCheckHook,
   pythonAtLeast,
-  pytz,
+  serialx,
   setuptools,
   tailer,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "dsmr-parser";
-  version = "1.5";
+  version = "1.7.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "ndokter";
     repo = "dsmr_parser";
-    tag = "v.${finalAttrs.version}";
-    hash = "sha256-+dv9V06o1kI6pX/Bq05JmUUvW+KoqauLaWqY6xhs6PE=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-AnOnyvqmRRWYwJTeBLGgLSJT0/hkMXTmJQe8EJ6myFA=";
   };
 
   pythonRelaxDeps = [ "dlms_cosem" ];
@@ -30,16 +28,12 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     dlms-cosem
-    pyserial
-    pyserial-asyncio-fast
-    pytz
+    serialx
     tailer
   ];
 
   nativeCheckInputs = [ pytestCheckHook ];
 
-  disabledTests = lib.optionals (pythonAtLeast "3.12") [ "test_receive_packet" ];
-
   pythonImportsCheck = [ "dsmr_parser" ];
 
   meta = {
