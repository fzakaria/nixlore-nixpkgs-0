From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.zha-quirks: 2.1.1 -> 2.2.0
Date: Wed, 05 Aug 2026 17:38:11 +0000
Message-ID: <549606.patch.917c16cd39a8@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/917c16cd39a83de597f63b00facee4cf7396701c
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zha-device-handlers/releases/tag/2.2.0
---
 .../python-modules/zha-quirks/default.nix       | 17 +++--------------
 1 file changed, 3 insertions(+), 14 deletions(-)

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index a73b02404d21..4dc7f9254d93 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -14,7 +14,7 @@
 
 buildPythonPackage rec {
   pname = "zha-quirks";
-  version = "2.1.1";
+  version = "2.2.0";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -23,7 +23,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zha-device-handlers";
     tag = version;
-    hash = "sha256-FI0T8kxyZiZBrYd4yW8kpc44DZ6OthqEwxVJBf3ocEg=";
+    hash = "sha256-CHyp+uU6keMHoNL+mj5NhrwF/oQH2fEvWv1alHBLMg8=";
   };
 
   postPatch = ''
@@ -49,18 +49,7 @@ buildPythonPackage rec {
   disabledTests = [
     # AssertionError: expected call not found
     "test_tuya_mcu_set_time"
-  ];
-
-  disabledTestPaths = [
-    # function signature mismatch with zigpy 1.5.1
-    "tests/test_tuya.py"
-    "tests/test_tuya_builder.py"
-    "tests/test_tuya_dimmer.py"
-    "tests/test_tuya_rcbo.py"
-    "tests/test_tuya_siren.py"
-    "tests/test_tuya_spells.py"
-    "tests/test_tuya_trv.py"
-    "tests/test_tuya_valve.py"
+    "test_moes"
   ];
 
   pythonImportsCheck = [ "zhaquirks" ];
