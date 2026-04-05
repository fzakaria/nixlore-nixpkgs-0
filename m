From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Packages.pyhidra: drop
Date: Sun, 05 Apr 2026 23:43:27 +0000
Message-ID: <507105.patch.36f3208413b6@nixpkgs.nixlore.dev>
In-Reply-To: <507105@nixpkgs.nixlore.dev>
References: <507105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507105/commits/36f3208413b6fa8e104e120dde7db918c153f9ae
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pyhidra/default.nix        | 57 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 59 deletions(-)
 delete mode 100644 pkgs/development/python-modules/pyhidra/default.nix

diff --git a/pkgs/development/python-modules/pyhidra/default.nix b/pkgs/development/python-modules/pyhidra/default.nix
deleted file mode 100644
index 0afc76e3e63c..000000000000
--- a/pkgs/development/python-modules/pyhidra/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  jpype1,
-  pytest-datadir,
-  pytestCheckHook,
-  setuptools,
-}:
-
-buildPythonPackage rec {
-  pname = "pyhidra";
-  version = "1.3.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "dod-cyber-crime-center";
-    repo = "pyhidra";
-    tag = version;
-    hash = "sha256-8xouU+S7Apy1ySIlvOLPerTApqKy/MNdl9vuBdt+9Vk=";
-  };
-
-  build-system = [ setuptools ];
-
-  dependencies = [ jpype1 ];
-
-  nativeCheckInputs = [
-    pytest-datadir
-    pytestCheckHook
-  ];
-
-  pythonImportsCheck = [ "pyhidra" ];
-
-  disabledTests = [
-    # Tests require a running Ghidra instance
-    "test_invalid_jpype_keyword_arg"
-    "test_invalid_vm_arg_succeed"
-    "test_run_script"
-    "test_open_program"
-    "test_no_compiler"
-    "test_no_language_with_compiler"
-    "test_loader"
-    "test_invalid_loader_type"
-    "test_no_project"
-    "test_no_program"
-    "test_import_script"
-    "test_import_ghidra_base_java_packages"
-  ];
-
-  meta = {
-    description = "Provides direct access to the Ghidra API within a native CPython interpreter using jpype";
-    homepage = "https://github.com/dod-cyber-crime-center/pyhidra";
-    changelog = "https://github.com/dod-cyber-crime-center/pyhidra/blob/${src.tag}/CHANGELOG.md";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ scoder12 ];
-  };
-}
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 5dc3ae361d00..0c9f9a81f1c8 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -411,6 +411,7 @@ mapAliases {
   pygls_2 = pygls; # added 2026-01-05
   pygtk = throw "pygtk has been removed because it was not supported by python3"; # Added 2026-01-14
   pyheif = throw "pyheif has been removed due to lack of upstream maintenance and breakage. Use `pillow-heif` instead."; # added 2025-09-17
+  pyhidra = throw "'pyhidra' has been removed as it was incorporated into upstream and renamed 'pyghidra'"; # Added 2026-04-21
   pyhiveapi = throw "'pyhiveapi' has been renamed to/replaced by 'pyhive-integration'"; # Converted to throw 2025-10-29
   pyialarmxr = throw "'pyialarmxr' has been renamed to/replaced by 'pyialarmxr-homeassistant'"; # Converted to throw 2025-10-29
   PyICU = throw "'PyICU' has been renamed to/replaced by 'pyicu'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 57fa745aa87d..cadba9fbe839 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13900,8 +13900,6 @@ self: super: with self; {
 
   pyhibp = callPackage ../development/python-modules/pyhibp { };
 
-  pyhidra = callPackage ../development/python-modules/pyhidra { };
-
   pyhik = callPackage ../development/python-modules/pyhik { };
 
   pyhive-integration = callPackage ../development/python-modules/pyhive-integration { };
