From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 73/75] python3Packages.smpclient: fix bleak 1.0.0 compat
Date: Wed, 06 Aug 2025 20:30:31 +0000
Message-ID: <431577.patch.13aa6a7f5942@nixpkgs.nixlore.dev>
In-Reply-To: <431577@nixpkgs.nixlore.dev>
References: <431577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431577/commits/13aa6a7f5942e568e62b6902fe18f715b3f92ec3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../smpclient/bleak-compat.patch               | 18 ++++++++++++++++++
 .../python-modules/smpclient/default.nix       |  7 ++++++-
 2 files changed, 24 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/development/python-modules/smpclient/bleak-compat.patch

diff --git a/pkgs/development/python-modules/smpclient/bleak-compat.patch b/pkgs/development/python-modules/smpclient/bleak-compat.patch
new file mode 100644
index 000000000000..b05dac07d3dc
--- /dev/null
+++ b/pkgs/development/python-modules/smpclient/bleak-compat.patch
@@ -0,0 +1,18 @@
+diff --git a/tests/test_smp_ble_transport.py b/tests/test_smp_ble_transport.py
+index 95a7ade..f469438 100644
+--- a/tests/test_smp_ble_transport.py
++++ b/tests/test_smp_ble_transport.py
+@@ -73,11 +73,11 @@ def test_SMP_gatt_consts() -> None:
+ 
+ @patch(
+     "smpclient.transport.ble.BleakScanner.find_device_by_address",
+-    return_value=BLEDevice("address", "name", None, -60),
++    return_value=BLEDevice("address", "name", None),
+ )
+ @patch(
+     "smpclient.transport.ble.BleakScanner.find_device_by_name",
+-    return_value=BLEDevice("address", "name", None, -60),
++    return_value=BLEDevice("address", "name", None),
+ )
+ @patch("smpclient.transport.ble.BleakClient", new=MockBleakClient)
+ @pytest.mark.asyncio
diff --git a/pkgs/development/python-modules/smpclient/default.nix b/pkgs/development/python-modules/smpclient/default.nix
index 2e339d7e3f33..c9c61cef2cf6 100644
--- a/pkgs/development/python-modules/smpclient/default.nix
+++ b/pkgs/development/python-modules/smpclient/default.nix
@@ -25,7 +25,10 @@ buildPythonPackage rec {
     hash = "sha256-NQRVEvi/B+KdhPIzw8pm22uXpYPkoaatkCNFnEcibzo=";
   };
 
-  pythonRelaxDeps = [ "smp" ];
+  pythonRelaxDeps = [
+    "bleak"
+    "smp"
+  ];
 
   build-system = [
     poetry-core
@@ -45,6 +48,8 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  patches = [ ./bleak-compat.patch ];
+
   pythonImportsCheck = [ "smpclient" ];
 
   meta = {
