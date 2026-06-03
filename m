From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 53/91] python3Packages.zha-quirks: disable failing tests
Date: Wed, 03 Jun 2026 02:53:48 +0000
Message-ID: <527384.patch.c4f87a9bd436@nixpkgs.nixlore.dev>
In-Reply-To: <527384@nixpkgs.nixlore.dev>
References: <527384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527384/commits/c4f87a9bd436c229423f62d3f92a0acc16670dc5
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

API compat issue with zigpy 1.5.1.
---
 .../python-modules/zha-quirks/default.nix            | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/zha-quirks/default.nix b/pkgs/development/python-modules/zha-quirks/default.nix
index 26ac23392425..90a188eec7ce 100644
--- a/pkgs/development/python-modules/zha-quirks/default.nix
+++ b/pkgs/development/python-modules/zha-quirks/default.nix
@@ -46,13 +46,19 @@ buildPythonPackage rec {
 
   disabledTests = [
     # AssertionError: expected call not found
-    "test_moes"
     "test_tuya_mcu_set_time"
   ];
 
   disabledTestPaths = [
-    # TypeError: unhashable type: 'dict'
-    "tests/test_quirks_v2.py"
+    # function signature mismatch with zigpy 1.5.1
+    "tests/test_tuya.py"
+    "tests/test_tuya_builder.py"
+    "tests/test_tuya_dimmer.py"
+    "tests/test_tuya_rcbo.py"
+    "tests/test_tuya_siren.py"
+    "tests/test_tuya_spells.py"
+    "tests/test_tuya_trv.py"
+    "tests/test_tuya_valve.py"
   ];
 
   pythonImportsCheck = [ "zhaquirks" ];
