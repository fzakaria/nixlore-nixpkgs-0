From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/29] python3Packages.bleak-esphome: 3.9.5 -> 3.9.7
Date: Fri, 10 Jul 2026 21:42:52 +0000
Message-ID: <540519.patch.d7cff14e56f8@nixpkgs.nixlore.dev>
In-Reply-To: <540519@nixpkgs.nixlore.dev>
References: <540519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540519/commits/d7cff14e56f8263ed74cd2cf9f839ff7ff44fabf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/bluetooth-devices/bleak-esphome/compare/v3.9.5...v3.9.7

Changelog: https://github.com/bluetooth-devices/bleak-esphome/blob/v3.9.7/CHANGELOG.md
---
 .../bluetooth-adapters-2.4.0-compat.patch     | 21 -------------------
 .../python-modules/bleak-esphome/default.nix  |  8 ++-----
 2 files changed, 2 insertions(+), 27 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch

diff --git a/pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch b/pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch
deleted file mode 100644
index 7eccf5dc5228..000000000000
--- a/pkgs/development/python-modules/bleak-esphome/bluetooth-adapters-2.4.0-compat.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/tests/conftest.py b/tests/conftest.py
-index 55defbe..551d19e 100644
---- a/tests/conftest.py
-+++ b/tests/conftest.py
-@@ -9,7 +9,7 @@ from aioesphomeapi import (
-     ReconnectLogic,
- )
- from bleak_retry_connector import BleakSlotManager
--from bluetooth_adapters import BluetoothAdapters
-+from bluetooth_adapters import get_adapters
- from habluetooth import (
-     BluetoothManager,
-     set_manager,
-@@ -20,7 +20,7 @@ from zeroconf import Zeroconf
- @pytest.fixture(scope="session", autouse=True)
- def manager():
-     slot_manager = BleakSlotManager()
--    bluetooth_adapters = BluetoothAdapters()
-+    bluetooth_adapters = get_adapters()
-     set_manager(BluetoothManager(bluetooth_adapters, slot_manager))
- 
diff --git a/pkgs/development/python-modules/bleak-esphome/default.nix b/pkgs/development/python-modules/bleak-esphome/default.nix
index 3e934714e5b0..3153981b2948 100644
--- a/pkgs/development/python-modules/bleak-esphome/default.nix
+++ b/pkgs/development/python-modules/bleak-esphome/default.nix
@@ -19,20 +19,16 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "bleak-esphome";
-  version = "3.9.5";
+  version = "3.9.7";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "bluetooth-devices";
     repo = "bleak-esphome";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-S4tYL/fq7wMjq81WRftZ1A+RVxs7kGpaM/TfVBNBgaI=";
+    hash = "sha256-MimbUCaGbzAs1qom2ET9dGn1WHjcoaWBWGcoqWVuaF8=";
   };
 
-  patches = [
-    ./bluetooth-adapters-2.4.0-compat.patch
-  ];
-
   postPatch = ''
     substituteInPlace pyproject.toml \
       --replace-fail "setuptools>=75.8.2" setuptools
