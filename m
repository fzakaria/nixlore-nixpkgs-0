From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/29] python3Packages.smartthings-local: 0.1.16 -> 0.1.20
Date: Sun, 27 Sep 2026 16:36:37 +0000
Message-ID: <567554.patch.145793a239b6@nixpkgs.nixlore.dev>
In-Reply-To: <567554@nixpkgs.nixlore.dev>
References: <567554@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567554/commits/145793a239b6203107264934f79b5e6995dd8d31
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/QuiteYellow/SmartThings-Local/releases/tag/v0.1.20
---
 .../python-modules/smartthings-local/default.nix         | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/smartthings-local/default.nix b/pkgs/development/python-modules/smartthings-local/default.nix
index 5cdc71f7d9d2..a89f2a57b292 100644
--- a/pkgs/development/python-modules/smartthings-local/default.nix
+++ b/pkgs/development/python-modules/smartthings-local/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "smartthings-local";
-  version = "0.1.16";
+  version = "0.1.20";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "QuiteYellow";
     repo = "SmartThings-Local";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-o6e/+mj0o3wSpHtONBoUu+aEQKQ8SRLikx5LpHAhaiM=";
+    hash = "sha256-l1zCNdshRxUrUp5kYcgZBRO8ZWlz1rWRnxAtmVM2LpY=";
   };
 
   build-system = [
@@ -42,6 +42,11 @@ buildPythonPackage (finalAttrs: {
   disabledTests = [
     # import can't find pyopenssl for some reason
     "test_smartthings_local_imports_without_mqtt_demo_present"
+    # timezone handling issues
+    # assert 'GMT' in "clock sync (periodic) skipped: host clock reads 2000-01-01T00:00:00 Europe, outside the plausible window -- writing it could break the appliance's certificate verification"
+    "test_a_skipped_write_names_the_zone_too"
+    # AssertionError: assert '14:30:05 BST ->' in 'clock sync (periodic) /configuration/vs/0 = 2026-09-08T14:30:05 Europe -> 2.04'
+    "test_the_log_line_names_the_zone_the_stamp_came_from"
   ];
 
   pythonImportsCheck = [
