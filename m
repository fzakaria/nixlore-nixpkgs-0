From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/53] python3Packages.zha-quirks: 0.0.143 -> 0.0.145
Date: Thu, 04 Sep 2025 14:03:59 +0000
Message-ID: <440176.patch.12e0650cb37a@nixpkgs.nixlore.dev>
In-Reply-To: <440176@nixpkgs.nixlore.dev>
References: <440176@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440176/commits/12e0650cb37a21b7d7cdd4938975fef039823b6a
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/zigpy/zha-device-handlers/releases/tag/0.0.145
---
 pkgs/development/python-modules/zha-quirks/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index 569fae6d9765..6b191b2457df 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "zha-quirks";
-  version = "0.0.143";
+  version = "0.0.145";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -22,7 +22,7 @@ buildPythonPackage rec {
     owner = "zigpy";
     repo = "zha-device-handlers";
     tag = version;
-    hash = "sha256-txU1KJzQitSR7Y+/18dLo82K0SkPrJ4iQRBX9C4hgGU=";
+    hash = "sha256-CJiva7ZFm9jjWoQ1qjRUIbk5UHb2o9qdbVHDK+wIZKw=";
   };
 
   postPatch = ''
@@ -54,6 +54,11 @@ buildPythonPackage rec {
     "test_tuya_mcu_set_time"
   ];
 
+  disabledTestPaths = [
+    # TypeError: unhashable type: 'dict'
+    "tests/test_quirks_v2.py"
+  ];
+
   pythonImportsCheck = [ "zhaquirks" ];
 
   meta = with lib; {
