From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.medcom-ble: init at 0.1.1
Date: Mon, 18 Aug 2025 02:09:16 +0000
Message-ID: <434612.patch.03d9644c3a00@nixpkgs.nixlore.dev>
In-Reply-To: <434612@nixpkgs.nixlore.dev>
References: <434612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434612/commits/03d9644c3a003e2d83b9c2b71e77b99044b48599
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/medcom-ble/default.nix     | 44 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/development/python-modules/medcom-ble/default.nix

diff --git a/pkgs/development/python-modules/medcom-ble/default.nix b/pkgs/development/python-modules/medcom-ble/default.nix
new file mode 100644
index 000000000000..12462859840c
--- /dev/null
+++ b/pkgs/development/python-modules/medcom-ble/default.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  poetry-core,
+  bleak,
+  bleak-retry-connector,
+}:
+
+buildPythonPackage rec {
+  pname = "medcom-ble";
+  version = "0.1.1";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "medcom_ble";
+    inherit version;
+    hash = "sha256-PQ0ZOFLGVllz/Jxw2CN6D5Ypza5/Ck3dtk3DuB+eHiA=";
+  };
+
+  build-system = [
+    poetry-core
+  ];
+
+  dependencies = [
+    bleak
+    bleak-retry-connector
+  ];
+
+  # Package has no tests
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "medcom_ble"
+  ];
+
+  meta = {
+    description = "Library to communicate with Medcom BLE radiation monitors";
+    homepage = "https://github.com/elafargue/medcom-ble";
+    changelog = "https://github.com/elafargue/medcom-ble/blob/main/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 897ed22dd676..3fbfea337b11 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9080,6 +9080,8 @@ self: super: with self; {
 
   medallion = callPackage ../development/python-modules/medallion { };
 
+  medcom-ble = callPackage ../development/python-modules/medcom-ble { };
+
   mediafile = callPackage ../development/python-modules/mediafile { };
 
   mediafire-dl = callPackage ../development/python-modules/mediafire-dl { };
