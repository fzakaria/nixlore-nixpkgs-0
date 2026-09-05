From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.fronius-modbus: init at 0.2.0
Date: Sat, 05 Sep 2026 01:47:30 +0000
Message-ID: <560075.patch.1d8b3c02428e@nixpkgs.nixlore.dev>
In-Reply-To: <560075@nixpkgs.nixlore.dev>
References: <560075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560075/commits/1d8b3c02428e1681e1ce2b00bba5def84f306fe9
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/fronius-modbus/default.nix | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/fronius-modbus/default.nix

diff --git a/pkgs/development/python-modules/fronius-modbus/default.nix b/pkgs/development/python-modules/fronius-modbus/default.nix
new file mode 100644
index 000000000000..c07fe56d6c1c
--- /dev/null
+++ b/pkgs/development/python-modules/fronius-modbus/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatch-vcs,
+  hatchling,
+  modbus-connection,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fronius-modbus";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "farmio";
+    repo = "fronius-modbus";
+    tag = finalAttrs.version;
+    hash = "sha256-P7zTFB3xpuJ7oEQqwd/Vbn+Kush5eVjpYPlgZO8O9vE=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    modbus-connection
+  ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "fronius_modbus" ];
+
+  meta = {
+    description = "Library for Fronius inverter Modbus TCP (SunSpec) interfaces, built on modbus-connection";
+    homepage = "https://github.com/farmio/fronius-modbus";
+    changelog = "https://github.com/farmio/fronius-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Plus;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..402e3b58b90f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6494,6 +6494,8 @@ self: super: with self; {
 
   fritzconnection = callPackage ../development/python-modules/fritzconnection { };
 
+  fronius-modbus = callPackage ../development/python-modules/fronius-modbus { };
+
   frozendict = callPackage ../development/python-modules/frozendict { };
 
   frozenlist = callPackage ../development/python-modules/frozenlist { };
