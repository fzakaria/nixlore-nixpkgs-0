From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kaco-modbus: init at 1.1.0
Date: Sun, 11 Oct 2026 23:26:42 +0000
Message-ID: <573011.patch.a7b5ab45c02d@nixpkgs.nixlore.dev>
In-Reply-To: <573011@nixpkgs.nixlore.dev>
References: <573011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573011/commits/a7b5ab45c02d9389ff5a9857a5f46b982f3672bd
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaco-modbus/default.nix    | 50 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 52 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaco-modbus/default.nix

diff --git a/pkgs/development/python-modules/kaco-modbus/default.nix b/pkgs/development/python-modules/kaco-modbus/default.nix
new file mode 100644
index 000000000000..c2e72833beac
--- /dev/null
+++ b/pkgs/development/python-modules/kaco-modbus/default.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  modbus-connection,
+  pytest-asyncio,
+  pytest-cov-stub,
+  pytestCheckHook,
+  rich,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kaco-modbus";
+  version = "1.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "g4bri3lDev";
+    repo = "kaco-modbus";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-qI+cUKZTX8rf/KBPDM6X6HJWPnU0c3yGQh02akeTTtw=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ modbus-connection ];
+
+  optional-dependencies.cli = [
+    rich
+  ]
+  ++ modbus-connection.optional-dependencies.tmodbus;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-cov-stub
+    pytestCheckHook
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.cli;
+
+  pythonImportsCheck = [ "kaco_modbus" ];
+
+  meta = {
+    description = "Read and control KACO solar inverters over SunSpec Modbus";
+    homepage = "https://github.com/g4bri3lDev/kaco-modbus";
+    changelog = "https://github.com/g4bri3lDev/kaco-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 46aabeeefd87..793e90edf1ae 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9107,6 +9107,8 @@ self: super: with self; {
 
   kaa-metadata = callPackage ../development/python-modules/kaa-metadata { };
 
+  kaco-modbus = callPackage ../development/python-modules/kaco-modbus { };
+
   kafka-python = callPackage ../development/python-modules/kafka-python { };
 
   kaggle = callPackage ../development/python-modules/kaggle { };
