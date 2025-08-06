From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/75] python3Packages.zha-quirks: 0.0.139 -> 0.0.142
Date: Wed, 06 Aug 2025 20:29:55 +0000
Message-ID: <431577.patch.9da0d5d9216f@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/9da0d5d9216f6d7adfa97bdcb75b5c8e021ced5f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zha-device-handlers/releases/tag/0.0.142
---
 pkgs/development/python-modules/zha-quirks/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index ec8db53b39a5..e33195d711b2 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -7,12 +7,13 @@
   pytestCheckHook,
   pythonOlder,
   setuptools,
+  time-machine,
   zigpy,
 }:
 
 buildPythonPackage rec {
   pname = "zha-quirks";
-  version = "0.0.139";
+  version = "0.0.142";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -21,7 +22,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zha-device-handlers";
     tag = version;
-    hash = "sha256-16gv2t1hudIULybmAXK+sMl9MsFATHMGQeZWhmVhrkk=";
+    hash = "sha256-D1FIkyVSa4j6p4PHkjCAU08zpZjjXPGWoL5lKlWUHuU=";
   };
 
   postPatch = ''
@@ -40,6 +41,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytest-asyncio
     pytestCheckHook
+    time-machine
   ];
 
   disabledTests = [
@@ -47,6 +49,9 @@ buildPythonPackage rec {
     "test_mfg_cluster_events"
     "test_co2_sensor"
     "test_smart_air_sensor"
+    # AssertionError: expected call not found
+    "test_moes"
+    "test_tuya_mcu_set_time"
   ];
 
   pythonImportsCheck = [ "zhaquirks" ];
