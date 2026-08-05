From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.silabs-ble-ota: init at 0.1.0
Date: Wed, 05 Aug 2026 17:37:41 +0000
Message-ID: <549606.patch.16d6ddd9671a@nixpkgs.nixlore.dev>
In-Reply-To: <549606@nixpkgs.nixlore.dev>
References: <549606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549606/commits/16d6ddd9671ab89ecedfe31fb60bd11a951741d8
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

New dependency for py-opendisplay.
---
 .../python-modules/silabs-ble-ota/default.nix | 53 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 55 insertions(+)
 create mode 100644 pkgs/development/python-modules/silabs-ble-ota/default.nix

diff --git a/pkgs/development/python-modules/silabs-ble-ota/default.nix b/pkgs/development/python-modules/silabs-ble-ota/default.nix
new file mode 100644
index 000000000000..2a79e36a76e9
--- /dev/null
+++ b/pkgs/development/python-modules/silabs-ble-ota/default.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  bleak,
+  bleak-retry-connector,
+  pytestCheckHook,
+  pytest-asyncio,
+  pytest-cov-stub,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "silabs-ble-ota";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "OpenDisplay";
+    repo = "silabs-ble-ota";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0CRTeXWdWvBFECVyfq7K38iN4nLphzgJ0H5tCjHnVkw=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    pytest-cov-stub
+  ];
+
+  pythonImportsCheck = [
+    "silabs_ble_ota"
+  ];
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Flash firmware to Silicon Labs EFR32 devices over BLE";
+    homepage = "https://github.com/OpenDisplay/silabs-ble-ota";
+    changelog = "https://github.com/OpenDisplay/silabs-ble-ota/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ hexa ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ffcbf9294843..f792d912e4dc 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18652,6 +18652,8 @@ self: super: with self; {
 
   sigtools = callPackage ../development/python-modules/sigtools { };
 
+  silabs-ble-ota = callPackage ../development/python-modules/silabs-ble-ota { };
+
   silero-vad = callPackage ../development/python-modules/silero-vad { };
 
   silver-platter = callPackage ../development/python-modules/silver-platter { };
