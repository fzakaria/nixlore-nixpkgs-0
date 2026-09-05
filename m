From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.flexit-modbus: init at 0.1.0
Date: Sat, 05 Sep 2026 00:33:30 +0000
Message-ID: <560059.patch.8548e3412a34@nixpkgs.nixlore.dev>
In-Reply-To: <560059@nixpkgs.nixlore.dev>
References: <560059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560059/commits/8548e3412a345b4d80ccf72782a2edf35a7bdb7a
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/flexit-modbus/default.nix  | 41 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 43 insertions(+)
 create mode 100644 pkgs/development/python-modules/flexit-modbus/default.nix

diff --git a/pkgs/development/python-modules/flexit-modbus/default.nix b/pkgs/development/python-modules/flexit-modbus/default.nix
new file mode 100644
index 000000000000..e9a84bb1cfb2
--- /dev/null
+++ b/pkgs/development/python-modules/flexit-modbus/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  modbus-connection,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "flexit-modbus";
+  version = "0.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "troelde";
+    repo = "flexit-modbus";
+    tag = finalAttrs.version;
+    hash = "sha256-/Cbqpd/hWGnX1nqG0tZn/BtM9V0xXFCZw3EcqiYO1fc=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ modbus-connection ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "flexit_modbus" ];
+
+  meta = {
+    description = "Read and control a Flexit air handling unit with a CI66 Modbus adapter";
+    homepage = "https://github.com/troelde/flexit-modbus";
+    changelog = "https://github.com/troelde/flexit-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 085921e791cd..4637aeb077e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6325,6 +6325,8 @@ self: super: with self; {
 
   flexit-bacnet = callPackage ../development/python-modules/flexit-bacnet { };
 
+  flexit-modbus = callPackage ../development/python-modules/flexit-modbus { };
+
   flexmock = callPackage ../development/python-modules/flexmock { };
 
   flexparser = callPackage ../development/python-modules/flexparser { };
