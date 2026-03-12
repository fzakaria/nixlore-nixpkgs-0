From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.smpclient: remove upstreamed patch
Date: Thu, 12 Mar 2026 05:51:36 +0000
Message-ID: <499154.patch.7c976d4e806a@nixpkgs.nixlore.dev>
In-Reply-To: <499154@nixpkgs.nixlore.dev>
References: <499154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/499154/commits/7c976d4e806aeaca5661027f30c155005354a4c9
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../smpclient/bleak-compat.patch               | 18 ------------------
 .../python-modules/smpclient/default.nix       |  2 --
 2 files changed, 20 deletions(-)
 delete mode 100644 pkgs/development/python-modules/smpclient/bleak-compat.patch

diff --git a/pkgs/development/python-modules/smpclient/bleak-compat.patch b/pkgs/development/python-modules/smpclient/bleak-compat.patch
deleted file mode 100644
index b05dac07d3dc..000000000000
--- a/pkgs/development/python-modules/smpclient/bleak-compat.patch
+++ /dev/null
@@ -1,18 +0,0 @@
-diff --git a/tests/test_smp_ble_transport.py b/tests/test_smp_ble_transport.py
-index 95a7ade..f469438 100644
---- a/tests/test_smp_ble_transport.py
-+++ b/tests/test_smp_ble_transport.py
-@@ -73,11 +73,11 @@ def test_SMP_gatt_consts() -> None:
- 
- @patch(
-     "smpclient.transport.ble.BleakScanner.find_device_by_address",
--    return_value=BLEDevice("address", "name", None, -60),
-+    return_value=BLEDevice("address", "name", None),
- )
- @patch(
-     "smpclient.transport.ble.BleakScanner.find_device_by_name",
--    return_value=BLEDevice("address", "name", None, -60),
-+    return_value=BLEDevice("address", "name", None),
- )
- @patch("smpclient.transport.ble.BleakClient", new=MockBleakClient)
- @pytest.mark.asyncio
diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
index bf9b5569426e..f5e44edb8469 100644
--- a/pkgs/development/python-modules/smpclient/default.nix
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -48,8 +48,6 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-  patches = [ ./bleak-compat.patch ];
-
   pythonImportsCheck = [ "smpclient" ];
 
   meta = {
