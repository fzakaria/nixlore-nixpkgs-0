From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/23] python3Packages.validate-pyproject-schema-store: init at 2026.08.15
Date: Tue, 18 Aug 2026 15:18:05 +0000
Message-ID: <553966.patch.bac399d25440@nixpkgs.nixlore.dev>
In-Reply-To: <553966@nixpkgs.nixlore.dev>
References: <553966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553966/commits/bac399d25440b3ef22d11834bd9c5247c971f58d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Daily automatic mirror of SchemaStore for validate-pyproject

https://github.com/henryiii/validate-pyproject-schema-store
---
 .../default.nix                               | 43 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  6 +++
 2 files changed, 49 insertions(+)
 create mode 100644 pkgs/development/python-modules/validate-pyproject-schema-store/default.nix

diff --git a/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
new file mode 100644
index 000000000000..bad3807fb0fc
--- /dev/null
+++ b/pkgs/development/python-modules/validate-pyproject-schema-store/default.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  buildPythonPackage,
+  fastjsonschema,
+  fetchFromGitHub,
+  hatchling,
+  nix-update-script,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "validate-pyproject-schema-store";
+  version = "2026.08.15";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "henryiii";
+    repo = "validate-pyproject-schema-store";
+    tag = finalAttrs.version;
+    hash = "sha256-iiBTEMP+vhvOQFS500LhBuf2epEahqN+jHheHUR5kCA=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [ fastjsonschema ];
+
+  # Circular dependency with validate-pyproject
+  doCheck = false;
+
+  pythonImportsCheck = [ "validate_pyproject_schema_store" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Daily automatic mirror of SchemaStore for validate-pyproject";
+    homepage = "https://github.com/henryiii/validate-pyproject-schema-store";
+    changelog = "https://github.com/henryiii/validate-pyproject-schema-store/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 1f64756574ea..d60509d4b235 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -22058,6 +22058,12 @@ self: super: with self; {
 
   validate-email = callPackage ../development/python-modules/validate-email { };
 
+  validate-pyproject = callPackage ../development/python-modules/validate-pyproject { };
+
+  validate-pyproject-schema-store =
+    callPackage ../development/python-modules/validate-pyproject-schema-store
+      { };
+
   validator-collection = callPackage ../development/python-modules/validator-collection { };
 
   validators = callPackage ../development/python-modules/validators { };
