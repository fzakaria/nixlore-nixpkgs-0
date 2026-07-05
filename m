From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] python3Packages.bleak-esphome: fix bluetooth-adapters compat
Date: Sun, 05 Jul 2026 11:17:29 +0000
Message-ID: <538648.patch.ad687d5638a1@nixpkgs.nixlore.dev>
In-Reply-To: <538648@nixpkgs.nixlore.dev>
References: <538648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538648/commits/ad687d5638a19e9218fbddbf971a61085335c3f3
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

They made BluetoothAdapters an abstract class and bleak-esphome didn't
get the memo yet.
---
 .../bluetooth-adapters-2.4.0-compat.patch     | 21 +++++++++++++++++++
 .../python-modules/bleak-esphome/default.nix  |  4 ++++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch

diff --git a/pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch b/pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch
new file mode 100644
index 000000000000..7eccf5dc5228
--- /dev/null
+++ b/pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch
@@ -0,0 +1,21 @@
+diff --git a/tests/conftest.py b/tests/conftest.py
+index 55defbe..551d19e 100644
+--- a/tests/conftest.py
++++ b/tests/conftest.py
+@@ -9,7 +9,7 @@ from aioesphomeapi import (
+     ReconnectLogic,
+ )
+ from bleak_retry_connector import BleakSlotManager
+-from bluetooth_adapters import BluetoothAdapters
++from bluetooth_adapters import get_adapters
+ from habluetooth import (
+     BluetoothManager,
+     set_manager,
+@@ -20,7 +20,7 @@ from zeroconf import Zeroconf
+ @pytest.fixture(scope="session", autouse=True)
+ def manager():
+     slot_manager = BleakSlotManager()
+-    bluetooth_adapters = BluetoothAdapters()
++    bluetooth_adapters = get_adapters()
+     set_manager(BluetoothManager(bluetooth_adapters, slot_manager))
+ 
diff --git a/pkgs/development/python-modules/bleak-esphome/default.nix b/pkgs/development/python-modules/bleak-esphome/default.nix
index 7b6869cf7729..3e934714e5b0 100644
--- a/pkgs/development/python-modules/bleak-esphome/default.nix
+++ b/pkgs/development/python-modules/bleak-esphome/default.nix
@@ -29,6 +29,10 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-S4tYL/fq7wMjq81WRftZ1A+RVxs7kGpaM/TfVBNBgaI=";
   };
 
+  patches = [
+    ./bluetooth-adapters-2.4.0-compat.patch
+  ];
+
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools>=75.8.2" setuptools
