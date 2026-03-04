From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 40/53] python3Packages.victron-ble: init at 0.9.3
Date: Wed, 04 Mar 2026 01:57:38 +0000
Message-ID: <496442.patch.2456b827e9e3@nixpkgs.nixlore.dev>
In-Reply-To: <496442@nixpkgs.nixlore.dev>
References: <496442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496442/commits/2456b827e9e35dfb478c1530366041e3a27c2972
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Python library to parse Instant Readout advertisement data from Victron
devices via BLE.
---
 .../python-modules/victron-ble/default.nix    | 43 +++++++++++++++++++
 1 file changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/victron-ble/default.nix

diff --git a/pkgs/development/python-modules/victron-ble/default.nix b/pkgs/development/python-modules/victron-ble/default.nix
new file mode 100644
index 000000000000..021ea67a2f22
--- /dev/null
+++ b/pkgs/development/python-modules/victron-ble/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  bleak,
+  buildPythonPackage,
+  click,
+  fetchFromGitHub,
+  pycryptodome,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage rec {
+  pname = "victron-ble";
+  version = "0.9.3";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "keshavdv";
+    repo = "victron-ble";
+    tag = "v${version}";
+    hash = "sha256-ALdNM6U9bEX/KHcQu+7vM8Z42dEdxYtuxQRZMf10DyI=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    bleak
+    click
+    pycryptodome
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "victron_ble" ];
+
+  meta = {
+    description = "Python library to parse Instant Readout advertisement data from Victron devices";
+    homepage = "https://github.com/keshavdv/victron-ble";
+    changelog = "https://github.com/keshavdv/victron-ble/releases/tag/${src.tag}";
+    license = lib.licenses.unlicense;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
