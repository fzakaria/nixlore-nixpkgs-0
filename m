From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.zigpy-znp: run tests
Date: Sun, 28 Sep 2025 10:17:35 +0000
Message-ID: <446876.patch.cc38e0a7002a@nixpkgs.nixlore.dev>
In-Reply-To: <446876@nixpkgs.nixlore.dev>
References: <446876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446876/commits/cc38e0a7002a77148ad72dff5fc10ed314cac8f2
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/zigpy-znp/default.nix      | 19 +++----------------
 1 file changed, 3 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/zigpy-znp/default.nix b/pkgs/development/python-modules/zigpy-znp/default.nix
index 094530d4bb9e..618ada6fbbad 100644
--- a/pkgs/development/python-modules/zigpy-znp/default.nix
+++ b/pkgs/development/python-modules/zigpy-znp/default.nix
@@ -22,8 +22,6 @@ buildPythonPackage rec {
   version = "0.14.1";
   pyproject = true;
 
-  disabled = pythonOlder "3.7";
-
   src = fetchFromGitHub {
     owner = "zigpy";
     repo = "zigpy-znp";
@@ -41,15 +39,15 @@ buildPythonPackage rec {
   build-system = [ setuptools ];
 
   dependencies = [
-    async-timeout
     coloredlogs
     jsonschema
     voluptuous
     zigpy
+  ]
+  ++ lib.optionals (pythonOlder "3.11") [
+    async-timeout
   ];
 
-  doCheck = false; # tests are not compatible with zigpy 0.65.3
-
   nativeCheckInputs = [
     pytest-asyncio
     pytest-mock
@@ -61,17 +59,6 @@ buildPythonPackage rec {
 
   pytestFlags = [ "--reruns=3" ];
 
-  disabledTests = [
-    # failing since zigpy 0.60.0
-    "test_join_device"
-    "test_nonstandard_profile"
-    "test_permit_join"
-    "test_request_recovery_route_rediscovery_zdo"
-    "test_watchdog"
-    "test_zigpy_request"
-    "test_zigpy_request_failure"
-  ];
-
   pythonImportsCheck = [ "zigpy_znp" ];
 
   meta = with lib; {
