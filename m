From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.kaco-serial: init at 1.0.3
Date: Sun, 22 Nov 2026 23:43:01 +0000
Message-ID: <591909.patch.44a3a2688ec0@nixpkgs.nixlore.dev>
In-Reply-To: <591909@nixpkgs.nixlore.dev>
References: <591909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591909/commits/44a3a2688ec01db1e92c950853745bcd7c7accd5
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kaco-serial/default.nix    | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/kaco-serial/default.nix

diff --git a/pkgs/development/python-modules/kaco-serial/default.nix b/pkgs/development/python-modules/kaco-serial/default.nix
new file mode 100644
index 000000000000..4ebe848a5ba6
--- /dev/null
+++ b/pkgs/development/python-modules/kaco-serial/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+  serialx,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "kaco-serial";
+  version = "1.0.3";
+  pyproject = true;
+
+  disabled = pythonOlder "3.13";
+
+  src = fetchFromGitHub {
+    owner = "g4bri3lDev";
+    repo = "kaco-rs485";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-cNe68p2xiL3ZRpvfdA+RQCZL+fqYpAWp8XiRuUZ3ciY=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ serialx ];
+
+  optional-dependencies.cli = serialx.optional-dependencies.esphome;
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "kaco_rs485" ];
+
+  meta = {
+    description = "Read KACO Powador xi-series inverters over RS485, locally or via an ESPHome serial proxy";
+    homepage = "https://github.com/g4bri3lDev/kaco-rs485";
+    changelog = "https://github.com/g4bri3lDev/kaco-rs485/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+    mainProgram = "kaco-rs485";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index a6c7a7b0cc87..6a8b50fe4928 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -9217,6 +9217,8 @@ self: super: with self; {
 
   kaco-modbus = callPackage ../development/python-modules/kaco-modbus { };
 
+  kaco-serial = callPackage ../development/python-modules/kaco-serial { };
+
   kafka-python = callPackage ../development/python-modules/kafka-python { };
 
   kaggle = callPackage ../development/python-modules/kaggle { };
