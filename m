From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.zigpy-zboss: 1.2.0 -> 2.0.0
Date: Sun, 07 Jun 2026 04:33:21 +0000
Message-ID: <529019.patch.a20c578c437c@nixpkgs.nixlore.dev>
In-Reply-To: <529019@nixpkgs.nixlore.dev>
References: <529019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529019/commits/a20c578c437c187b26f5c681e2c708acaf9a75ae
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/kardia-as/zigpy-zboss/compare/v1.2.0...v2.0.0

Changelog: https://github.com/kardia-as/zigpy-zboss/releases/tag/v2.0.0
---
 .../python-modules/zigpy-zboss/default.nix    | 46 +++----------------
 1 file changed, 6 insertions(+), 40 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-zboss/default.nix b/pkgs/development/python-modules/zigpy-zboss/default.nix
index a1090a5ddc14..7bc825ffb50f 100644
--- a/pkgs/development/python-modules/zigpy-zboss/default.nix
+++ b/pkgs/development/python-modules/zigpy-zboss/default.nix
@@ -2,12 +2,12 @@
   buildPythonPackage,
   coloredlogs,
   fetchFromGitHub,
-  fetchpatch,
   jsonschema,
   lib,
-  pytest-asyncio_0,
+  pytest-asyncio,
   pytest-mock,
   pytestCheckHook,
+  serialx,
   setuptools,
   voluptuous,
   zigpy,
@@ -15,39 +15,22 @@
 
 buildPythonPackage rec {
   pname = "zigpy-zboss";
-  version = "1.2.0";
+  version = "2.0.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kardia-as";
     repo = "zigpy-zboss";
     tag = "v${version}";
-    hash = "sha256-T2R291GeFIsnDRI1tAydTlLamA3LF5tKxKFhPtcEUus=";
+    hash = "sha256-mVOuBy/uf4NsWqSfpL/ETLMnUDF5H8x1n8XoNjH5DNY=";
   };
 
-  patches = [
-    # https://github.com/kardia-as/zigpy-zboss/pull/66
-    (fetchpatch {
-      name = "replace-async-timeout-with-asyncio-timeout.patch";
-      url = "https://github.com/kardia-as/zigpy-zboss/commit/91688873ddbcd0c2196f0da69a857b2e2bec75a6.patch";
-      excludes = [ "setup.cfg" ];
-      hash = "sha256-aC0+FbbtuHDW3ApJDnTG3TUeNWhzecEYVuiSOik03uU=";
-    })
-    (fetchpatch {
-      # https://github.com/kardia-as/zigpy-zboss/pull/67
-      name = "replace-pyserial-asyncio-with-pyserial-asyncio-fast.patch";
-      url = "https://github.com/kardia-as/zigpy-zboss/commit/d44ceb537dc16ce020f8c60a0ff35e88672f3455.patch";
-      hash = "sha256-aXWRtBLDr9NLIMNK/xtsYuy/hEB2zHU3YYcRKbguTTo=";
-    })
-  ];
-
-  pythonRemoveDeps = [ "async_timeout" ];
-
   build-system = [ setuptools ];
 
   dependencies = [
     coloredlogs
     jsonschema
+    serialx
     voluptuous
     zigpy
   ];
@@ -55,28 +38,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "zigpy_zboss" ];
 
   nativeCheckInputs = [
-    pytest-asyncio_0
+    pytest-asyncio
     pytest-mock
     pytestCheckHook
   ];
 
-  disabledTestPaths = [
-    # AttributeError: 'Ledvance' object has no attribute 'get'
-    "tests/application/test_connect.py"
-    "tests/application/test_join.py"
-    "tests/application/test_requests.py"
-    "tests/application/test_startup.py"
-    "tests/application/test_zdo_requests.py"
-    "tests/application/test_zigpy_callbacks.py"
-    # This hasn't been updated in 2 years, and we're getting new failing tests. Best I can do for now is disable them.
-    # If this recieves an update, please give reenabling these tests a try.
-    "tests/api/test_listeners.py"
-    "tests/api/test_request.py"
-    "tests/api/test_response.py"
-    "tests/api/test_connect.py"
-    "tests/test_uart.py"
-  ];
-
   meta = {
     changelog = "https://github.com/kardia-as/zigpy-zboss/releases/tag/v${version}";
     description = "Library for zigpy which communicates with Nordic nRF52 radios";
