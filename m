From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.aerosmart-modbus: init at 0.3.5
Date: Sun, 15 Nov 2026 22:58:45 +0000
Message-ID: <588786.patch.9bffc60cf62a@nixpkgs.nixlore.dev>
In-Reply-To: <588786@nixpkgs.nixlore.dev>
References: <588786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588786/commits/9bffc60cf62ada598975e08f5ebdc212d0440312
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../aerosmart-modbus/default.nix              | 54 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 56 insertions(+)
 create mode 100644 pkgs/development/python-modules/aerosmart-modbus/default.nix

diff --git a/pkgs/development/python-modules/aerosmart-modbus/default.nix b/pkgs/development/python-modules/aerosmart-modbus/default.nix
new file mode 100644
index 000000000000..4f1be8e5956d
--- /dev/null
+++ b/pkgs/development/python-modules/aerosmart-modbus/default.nix
@@ -0,0 +1,54 @@
+{
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  modbus-connection,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "aerosmart-modbus";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "kayloehmann";
+    repo = "aerosmart-modbus";
+    tag = finalAttrs.version;
+    hash = "sha256-LSBkEnH22llPmUO7UNrAFdoLDNmivneRd1SpvfQAFzU=";
+  };
+
+  nativeBuildInputs = [
+    pyprojectVersionPatchHook
+  ];
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    modbus-connection
+  ];
+
+  optional-dependencies.cli = modbus-connection.optional-dependencies.pymodbus;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [
+    "aerosmart_modbus"
+  ];
+
+  meta = {
+    description = "Typed Modbus device model for aerosmart ventilation and heat-pump units";
+    homepage = "https://github.com/kayloehmann/aerosmart-modbus";
+    changelog = "https://github.com/kayloehmann/aerosmart-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 21c8eb89cc46..9b52d338ef16 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -130,6 +130,8 @@ self: super: with self; {
 
   aerosandbox = callPackage ../development/python-modules/aerosandbox { };
 
+  aerosmart-modbus = callPackage ../development/python-modules/aerosmart-modbus { };
+
   aesedb = callPackage ../development/python-modules/aesedb { };
 
   aetcd = callPackage ../development/python-modules/aetcd { };
