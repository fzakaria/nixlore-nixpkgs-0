From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.homematicip: 2.22.0 -> 2.23.1
Date: Thu, 03 Dec 2026 01:25:04 +0000
Message-ID: <596878.patch.358f1fc2e506@nixpkgs.nixlore.dev>
In-Reply-To: <596878@nixpkgs.nixlore.dev>
References: <596878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596878/commits/358f1fc2e5062610c97520c44fbea619fe294bc7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/hahn-th/homematicip-rest-api/compare/2.22.0...2.23.1

Changelog: https://github.com/hahn-th/homematicip-rest-api/releases/tag/2.23.1
---
 .../python-modules/homematicip/default.nix    | 44 ++++---------------
 1 file changed, 8 insertions(+), 36 deletions(-)

diff --git a/pkgs/development/python-modules/homematicip/default.nix b/pkgs/development/python-modules/homematicip/default.nix
index e990fa138ead..3a1fcf246f00 100644
--- a/pkgs/development/python-modules/homematicip/default.nix
+++ b/pkgs/development/python-modules/homematicip/default.nix
@@ -3,19 +3,17 @@
   aiohttp,
   buildPythonPackage,
   fetchFromGitHub,
-  httpx,
+  httpx2,
   pytest-aiohttp,
   pytest-mock,
   pytestCheckHook,
-  requests,
   setuptools-scm,
   setuptools,
-  websockets,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "homematicip";
-  version = "2.22.0";
+  version = "2.23.1";
   pyproject = true;
 
   __darwinAllowLocalNetworking = true;
@@ -24,7 +22,7 @@ buildPythonPackage (finalAttrs: {
     owner = "hahn-th";
     repo = "homematicip-rest-api";
     tag = finalAttrs.version;
-    hash = "sha256-1O6KcEJIUseCcJye0j374osNRvSsTkngTGn89hX4RY8=";
+    hash = "sha256-IYCsk5nZ0VTH9vRtOBA95/M+FhrMw98JQjTy5BQYhfE=";
   };
 
   build-system = [
@@ -32,11 +30,13 @@ buildPythonPackage (finalAttrs: {
     setuptools-scm
   ];
 
+  pythonRelaxDeps = [
+    "httpx2"
+  ];
+
   dependencies = [
     aiohttp
-    httpx
-    requests
-    websockets
+    httpx2
   ];
 
   nativeCheckInputs = [
@@ -45,34 +45,6 @@ buildPythonPackage (finalAttrs: {
     pytestCheckHook
   ];
 
-  pytestFlags = [ "--asyncio-mode=auto" ];
-
-  disabledTests = [
-    # Assert issues with datetime
-    "test_contact_interface_device"
-    "test_dimmer"
-    "test_external_device"
-    "test_heating_failure_alert_group"
-    "test_heating"
-    "test_humidity_warning_rule_group"
-    "test_meta_group"
-    "test_pluggable_switch_measuring"
-    "test_rotary_handle_sensor"
-    "test_security_group"
-    "test_security_zone"
-    "test_shutter_device"
-    "test_smoke_detector"
-    "test_switching_group"
-    "test_temperature_humidity_sensor_outdoor"
-    "test_wall_mounted_thermostat_pro"
-    "test_weather_sensor"
-    # Random failures
-    "test_home_getSecurityJournal"
-    "test_home_unknown_types"
-    # Requires network access
-    "test_websocket"
-  ];
-
   pythonImportsCheck = [ "homematicip" ];
 
   meta = {
