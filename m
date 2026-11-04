From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pysnooz: 0.10.0 -> 0.10.1
Date: Wed, 04 Nov 2026 23:12:55 +0000
Message-ID: <583372.patch.ff267b6c86e0@nixpkgs.nixlore.dev>
In-Reply-To: <583372@nixpkgs.nixlore.dev>
References: <583372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583372/commits/ff267b6c86e0b623b467f5867e7d2238a5ead6ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/AustinBrunkhorst/pysnooz/compare/v0.10.0...v0.10.1

Changelog: https://github.com/AustinBrunkhorst/pysnooz/blob/v0.10.1/CHANGELOG.md
---
 .../python-modules/pysnooz/bleak-compat.patch | 39 -------------------
 .../python-modules/pysnooz/default.nix        |  9 +----
 2 files changed, 2 insertions(+), 46 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pysnooz/bleak-compat.patch

diff --git a/pkgs/development/python-modules/pysnooz/bleak-compat.patch b/pkgs/development/python-modules/pysnooz/bleak-compat.patch
deleted file mode 100644
index 1f5c1c2ed070..000000000000
--- a/pkgs/development/python-modules/pysnooz/bleak-compat.patch
+++ /dev/null
@@ -1,39 +0,0 @@
-diff --git a/tests/test_api.py b/tests/test_api.py
-index 3289252..30388b2 100644
---- a/tests/test_api.py
-+++ b/tests/test_api.py
-@@ -25,7 +25,7 @@ DBUS_ERROR_UNKNOWN = BleakDBusError("org.bluez.Error.SomethingNotHandled", [])
- @pytest.fixture()
- def mock_client() -> MockSnoozClient:
-     return MockSnoozClient(
--        BLEDevice("Snooz-ABCD", "00:00:00:00:12:34", [], 0), SnoozDeviceModel.ORIGINAL
-+        BLEDevice("Snooz-ABCD", "00:00:00:00:12:34", []), SnoozDeviceModel.ORIGINAL
-     )
- 
- 
-diff --git a/tests/test_device.py b/tests/test_device.py
-index f24a7c6..38240e4 100644
---- a/tests/test_device.py
-+++ b/tests/test_device.py
-@@ -127,7 +127,7 @@ def snooz(
-     model_name = (
-         MODEL_NAME_BREEZ if model == SnoozDeviceModel.BREEZ else MODEL_NAME_SNOOZ
-     )
--    device = BLEDevice("AA:BB:CC:DD:EE:FF", f"{model_name}-EEFF", [], 0)
-+    device = BLEDevice("AA:BB:CC:DD:EE:FF", f"{model_name}-EEFF", [])
-     password = "AABBCCDDEEFF"
-     adv_data = SnoozAdvertisementData(
-         model,
-diff --git a/tests/test_testing.py b/tests/test_testing.py
-index d8ce6f2..7a1002d 100644
---- a/tests/test_testing.py
-+++ b/tests/test_testing.py
-@@ -22,7 +22,7 @@ from pysnooz.testing import MockSnoozClient, MockSnoozDevice
- 
- from . import SUPPORTED_MODELS
- 
--TEST_BLE_DEVICE = BLEDevice("00:00:00:00:AB:CD", "Snooz-ABCD", [], 0)
-+TEST_BLE_DEVICE = BLEDevice("00:00:00:00:AB:CD", "Snooz-ABCD", [])
- 
- 
- @pytest.mark.asyncio
diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index dc45ff97f095..95691a83f315 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -18,21 +18,16 @@
 
 buildPythonPackage rec {
   pname = "pysnooz";
-  version = "0.10.0";
+  version = "0.10.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AustinBrunkhorst";
     repo = "pysnooz";
     tag = "v${version}";
-    hash = "sha256-jOXmaJprU35sdNRrBBx/YUyiDyyaE1qodWksXkTSEe0=";
+    hash = "sha256-5QaLmwVTYlbztGgRVSdGFTFExsxDj6wtihNNv+qk1X4=";
   };
 
-  patches = [
-    # https://github.com/AustinBrunkhorst/pysnooz/pull/20
-    ./bleak-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail 'transitions = "^0.8.11"' 'transitions = ">=0.8.11"' \
