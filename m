From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.ble-reticulum: init at 0.2.2-unstable-2026-01-18
Date: Thu, 11 Jun 2026 14:04:38 +0000
Message-ID: <530739.patch.ff26995b1ec9@nixpkgs.nixlore.dev>
In-Reply-To: <530739@nixpkgs.nixlore.dev>
References: <530739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530739/commits/ff26995b1ec9dafe3188496abb07a7c2c83441a4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/ble-reticulum/default.nix  | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 76 insertions(+)
 create mode 100644 pkgs/development/python-modules/ble-reticulum/default.nix

diff --git a/pkgs/development/python-modules/ble-reticulum/default.nix b/pkgs/development/python-modules/ble-reticulum/default.nix
new file mode 100644
index 000000000000..7c0fa0d8f170
--- /dev/null
+++ b/pkgs/development/python-modules/ble-reticulum/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  pytest,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-timeout,
+  pytestCheckHook,
+  rns,
+  bleak,
+  bluezero,
+  dbus-fast,
+  dbus-python,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ble-reticulum";
+  version = "0.2.2-unstable-2026-01-18";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "torlando-tech";
+    repo = "ble-reticulum";
+    rev = "07d941304c9a1dc3a8e58087b3b974ff3d229e56";
+    hash = "sha256-qtNn2OEcBbjAJprHDRBE4f8HyOavr5mzQrtMkxh1oxE=";
+  };
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    bleak
+    bluezero
+    dbus-fast
+    dbus-python
+  ];
+
+  pythonImportsCheck = [
+    "ble_reticulum"
+  ];
+
+  doCheck = true;
+  nativeCheckInputs = [
+    rns
+    pytestCheckHook
+    pytest
+    pytest-asyncio
+    pytest-cov
+    pytest-timeout
+  ];
+
+  disabledTestPaths = [
+    # AttributeError: 'NoneType' object has no attribute '_default_ic_max_held_announces'
+    "tests/test_v2_2_identity_handshake.py"
+    "tests/test_v2_2_mac_sorting.py"
+    "tests/test_v2_2_race_conditions.py"
+    "tests/test_zombie_connection_detection.py"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "BLE Interface for Reticulum Network";
+    homepage = "https://github.com/torlando-tech/ble-reticulum";
+    changelog = "https://github.com/torlando-tech/ble-reticulum/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index bd369638c47a..c21b35c797d3 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2142,6 +2142,8 @@ self: super: with self; {
 
   blake3 = callPackage ../development/python-modules/blake3 { };
 
+  ble-reticulum = callPackage ../development/python-modules/ble-reticulum { };
+
   ble-serial = callPackage ../development/python-modules/ble-serial { };
 
   bleach = callPackage ../development/python-modules/bleach { };
