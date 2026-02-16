From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.victron-ble-ha-parser: init at 0.4.10
Date: Mon, 16 Feb 2026 18:06:02 +0000
Message-ID: <491110.patch.ae633233b577@nixpkgs.nixlore.dev>
In-Reply-To: <491110@nixpkgs.nixlore.dev>
References: <491110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491110/commits/ae633233b5771462ebc43335d35d094ae7808ddc
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Parser for Victron BLE messages suitable for use with Home Assistant.
---
 .../victron-ble-ha-parser/default.nix         | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/victron-ble-ha-parser/default.nix

diff --git a/pkgs/development/python-modules/victron-ble-ha-parser/default.nix b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
new file mode 100644
index 000000000000..8967675c5135
--- /dev/null
+++ b/pkgs/development/python-modules/victron-ble-ha-parser/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  bluetooth-sensor-state-data,
+  buildPythonPackage,
+  fetchFromGitHub,
+  sensor-state-data,
+  setuptools,
+  victron-ble,
+}:
+
+buildPythonPackage rec {
+  pname = "victron-ble-ha-parser";
+  version = "0.4.10";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "rajlaud";
+    repo = "victron-ble-ha-parser";
+    tag = "v${version}";
+    hash = "sha256-mvQrY1f3Da621yMgTzxduZQ0pxCJN6j7+6pgFwgl4Rs=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bluetooth-sensor-state-data
+    sensor-state-data
+    victron-ble
+  ];
+
+  # upstream has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [ "victron_ble_ha_parser" ];
+
+  meta = {
+    description = "Parser for Victron BLE messages suitable for use with Home Assistant";
+    homepage = "https://github.com/rajlaud/victron-ble-ha-parser";
+    changelog = "https://github.com/rajlaud/victron-ble-ha-parser/releases/tag/${src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
