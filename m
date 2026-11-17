From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.bluetti-modbus: init at 0.52.0
Date: Tue, 17 Nov 2026 03:36:42 +0000
Message-ID: <589297.patch.8a7020ce8b10@nixpkgs.nixlore.dev>
In-Reply-To: <589297@nixpkgs.nixlore.dev>
References: <589297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589297/commits/8a7020ce8b10b0e4b3b138dd3bc9fa5058a8f9f8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bluetti-modbus/default.nix | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/bluetti-modbus/default.nix

diff --git a/pkgs/development/python-modules/bluetti-modbus/default.nix b/pkgs/development/python-modules/bluetti-modbus/default.nix
new file mode 100644
index 000000000000..98c453763966
--- /dev/null
+++ b/pkgs/development/python-modules/bluetti-modbus/default.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  modbus-connection,
+  probatio,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bluetti-modbus";
+  version = "0.52.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "bluetti-community";
+    repo = "bluetti-modbus";
+    tag = finalAttrs.version;
+    hash = "sha256-A8A9LsqFcVRav1ANXVDuaOB0R15vn+ADexR+cwuTt2c=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    modbus-connection
+    probatio
+  ];
+
+  optional-dependencies = {
+    cli = modbus-connection.optional-dependencies.tmodbus;
+    cli-pymodbus = modbus-connection.optional-dependencies.pymodbus;
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  pythonImportsCheck = [ "bluetti_modbus_lib" ];
+
+  meta = {
+    description = "Unofficial library for basic communication to BLUETTI Power Stations via Modbus";
+    homepage = "https://github.com/bluetti-community/bluetti-modbus";
+    changelog = "https://github.com/bluetti-community/bluetti-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 412dfadddcca..baa48dc834f6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2609,6 +2609,8 @@ self: super: with self; {
     callPackage ../development/python-modules/bluetooth-sensor-state-data
       { };
 
+  bluetti-modbus = callPackage ../development/python-modules/bluetti-modbus { };
+
   bluezero = callPackage ../development/python-modules/bluezero { };
 
   blurhash = callPackage ../development/python-modules/blurhash { };
