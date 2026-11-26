From: "Jamie Magee" <jamie.magee@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.e3dc-ess-modbus: init at 0.2.0
Date: Thu, 26 Nov 2026 19:24:20 +0000
Message-ID: <593777.patch.b95eb1a2803d@nixpkgs.nixlore.dev>
In-Reply-To: <593777@nixpkgs.nixlore.dev>
References: <593777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593777/commits/b95eb1a2803d4e9b01d8f37d7012ed44df9cc1f8
X-GitHub-Login: JamieMagee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../e3dc-ess-modbus/default.nix               | 47 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/e3dc-ess-modbus/default.nix

diff --git a/pkgs/development/python-modules/e3dc-ess-modbus/default.nix b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
new file mode 100644
index 000000000000..58c06ed36459
--- /dev/null
+++ b/pkgs/development/python-modules/e3dc-ess-modbus/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  modbus-connection,
+  pyprojectVersionPatchHook,
+  pytest-asyncio,
+  pytestCheckHook,
+  pythonOlder,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "e3dc-ess-modbus";
+  version = "0.2.0";
+  pyproject = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "AlCalzone";
+    repo = "e3dc-ess-modbus";
+    tag = finalAttrs.version;
+    hash = "sha256-xlU7+XMnVQnulVUST3ZaZX/nCjGXMouv1DKVpZVYXgc=";
+  };
+
+  nativeBuildInputs = [ pyprojectVersionPatchHook ];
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
+  pythonImportsCheck = [ "e3dc_ess_modbus" ];
+
+  meta = {
+    description = "Read and control E3/DC home power stations over Modbus TCP";
+    homepage = "https://github.com/AlCalzone/e3dc-ess-modbus";
+    changelog = "https://github.com/AlCalzone/e3dc-ess-modbus/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = [ lib.maintainers.jamiemagee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index b7121237a7df..ada87641a3b6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -5466,6 +5466,8 @@ self: super: with self; {
 
   e3-core = callPackage ../development/python-modules/e3-core { };
 
+  e3dc-ess-modbus = callPackage ../development/python-modules/e3dc-ess-modbus { };
+
   e3nn = callPackage ../development/python-modules/e3nn { };
 
   eagle100 = callPackage ../development/python-modules/eagle100 { };
