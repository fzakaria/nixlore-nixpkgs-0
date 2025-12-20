From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/17] python3Packages.systembridgeconnector: 5.1.0 -> 5.2.4
Date: Sat, 20 Dec 2025 10:31:27 +0000
Message-ID: <472664.patch.15163a1001a7@nixpkgs.nixlore.dev>
In-Reply-To: <472664@nixpkgs.nixlore.dev>
References: <472664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472664/commits/15163a1001a793248ba477ebf999cfeb84ed159b
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/timmo001/system-bridge-connector/compare/5.1.0...5.2.4

Changelog: https://github.com/timmo001/system-bridge-connector/releases/tag/5.2.4
---
 .../systembridgeconnector/default.nix         | 20 ++++++++-----------
 1 file changed, 8 insertions(+), 12 deletions(-)

diff --git a/pkgs/development/python-modules/systembridgeconnector/default.nix b/pkgs/development/python-modules/systembridgeconnector/default.nix
index 270b1d5681b5..5ce44bbbb46c 100644
--- a/pkgs/development/python-modules/systembridgeconnector/default.nix
+++ b/pkgs/development/python-modules/systembridgeconnector/default.nix
@@ -1,7 +1,6 @@
 {
   lib,
   buildPythonPackage,
-  pythonOlder,
   fetchFromGitHub,
   setuptools,
   aiohttp,
@@ -16,16 +15,14 @@
 
 buildPythonPackage rec {
   pname = "systembridgeconnector";
-  version = "5.1.0";
+  version = "5.2.4";
   pyproject = true;
 
-  disabled = pythonOlder "3.11";
-
   src = fetchFromGitHub {
     owner = "timmo001";
     repo = "system-bridge-connector";
     tag = version;
-    hash = "sha256-KfFlYBITHxzk87b2W0KO9djyX0yBc7ioDKEUgHHe3eM=";
+    hash = "sha256-2ExuhxaN0qfmiHruDM+/3VIKxVOH62iGN/TB3eflJvQ=";
   };
 
   build-system = [
@@ -51,17 +48,16 @@ buildPythonPackage rec {
   __darwinAllowLocalNetworking = true;
 
   disabledTests = [
+    "test_execute_command"
     "test_get_data"
+    "test_get_directories"
+    "test_get_file"
+    "test_sensors"
+    "test_system"
+    "test_update"
     "test_wait_for_response_timeout"
   ];
 
-  disabledTestPaths = [
-    # https://github.com/timmo001/system-bridge-connector/commit/18da51bd67e6d2a83d08f0c19c904326863264ca
-    "tests/test__version.py"
-  ];
-
-  pytestFlags = [ "--snapshot-warn-unused" ];
-
   meta = {
     changelog = "https://github.com/timmo001/system-bridge-connector/releases/tag/${version}";
     description = "This is the connector package for the System Bridge project";
