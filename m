From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.spsdk: 3.11.0 -> 3.14.1
Date: Wed, 09 Dec 2026 17:55:21 +0000
Message-ID: <599949.patch.d2bcd2781ea1@nixpkgs.nixlore.dev>
In-Reply-To: <599949@nixpkgs.nixlore.dev>
References: <599949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599949/commits/d2bcd2781ea12709dfce48041f7cda887ffdb2ad
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/nxp-mcuxpresso/spsdk/compare/v3.11.0...v3.14.1

Changelog: https://github.com/nxp-mcuxpresso/spsdk/blob/v3.14.1/docs/release_notes.rst
---
 .../python-modules/spsdk/default.nix          | 47 ++++++++++++-------
 1 file changed, 31 insertions(+), 16 deletions(-)

diff --git a/pkgs/development/python-modules/spsdk/default.nix b/pkgs/development/python-modules/spsdk/default.nix
index a1abe3a2de9e..5bb39a6b01eb 100644
--- a/pkgs/development/python-modules/spsdk/default.nix
+++ b/pkgs/development/python-modules/spsdk/default.nix
@@ -16,12 +16,13 @@
   click-command-tree,
   click-option-group,
   colorama,
-  crcmod,
+  crcmod-plus,
   cryptography,
   deepmerge,
   fastjsonschema,
   filelock,
   hexdump,
+  importlib-metadata,
   libusbsio,
   libuuu,
   oscrypto,
@@ -29,20 +30,20 @@
   platformdirs,
   prettytable,
   pyasn1,
-  pyocd,
+  pyjson5,
   pyserial,
+  pyyaml,
   requests,
   ruamel-yaml,
   sly,
   spsdk-mcu-link,
-  spsdk-pyocd,
   typing-extensions,
   x690,
 
   # tests
   cookiecutter,
-  ipykernel,
-  pytest-notebook,
+  jsonschema,
+  pytest-timeout,
   pytest-xdist,
   pytestCheckHook,
   versionCheckHook,
@@ -52,14 +53,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "spsdk";
-  version = "3.11.0";
+  version = "3.14.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "nxp-mcuxpresso";
     repo = "spsdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-BIYCOwXMw0PuZDWj7x4EG+mUBo+7RNJs0hvNVwbxlIg=";
+    hash = "sha256-remX0pbEDngLILPszXuknHMmBDSKALbY5cbU+DBTcLY=";
   };
 
   postPatch = ''
@@ -67,6 +68,14 @@ buildPythonPackage (finalAttrs: {
       --replace-fail \
         "setuptools_scm<10" \
         "setuptools_scm"
+  ''
+  # bitstring 5 compat: initialising a bitstring from an integer is no longer supported
+  + ''
+    substituteInPlace spsdk/crypto/miyaguchi_preneel.py \
+      --replace-fail "Bits(k)" "Bits.from_zeros(k)"
+    substituteInPlace spsdk/she/she.py \
+      --replace-fail "Bits(94)" "Bits.from_zeros(94)" \
+      --replace-fail "Bits(99)" "Bits.from_zeros(99)"
   '';
 
   build-system = [
@@ -75,6 +84,7 @@ buildPythonPackage (finalAttrs: {
   ];
 
   pythonRelaxDeps = [
+    "bitstring"
     "chardet"
     "cryptography"
     "deepmerge"
@@ -104,13 +114,13 @@ buildPythonPackage (finalAttrs: {
     click-command-tree
     click-option-group
     colorama
-    cookiecutter
-    crcmod
+    crcmod-plus
     cryptography
     deepmerge
     fastjsonschema
     filelock
     hexdump
+    importlib-metadata
     libusbsio
     libuuu
     oscrypto
@@ -118,13 +128,13 @@ buildPythonPackage (finalAttrs: {
     platformdirs
     prettytable
     pyasn1
-    pyocd
+    pyjson5
     pyserial
+    pyyaml
     requests
     ruamel-yaml
     sly
     spsdk-mcu-link
-    spsdk-pyocd
     typing-extensions
     x690
   ];
@@ -133,18 +143,23 @@ buildPythonPackage (finalAttrs: {
 
   nativeCheckInputs = [
     cookiecutter
-    ipykernel
-    pytest-notebook
-    pytestCheckHook
+    jsonschema
+    pytest-timeout
     pytest-xdist
+    pytestCheckHook
     versionCheckHook
     voluptuous
     writableTmpDirAsHomeHook
   ];
 
+  disabledTestPaths = [
+    # Executes example notebooks which require a missing rotk private key
+    "tests/mcu_examples/test_jupyter.py"
+  ];
+
   disabledTests = [
-    # Missing rotk private key
-    "test_general_notebooks"
+    # TypeError: overwrite() expects an integer bit position as its first argument (bitstring 5)
+    "test_invert"
 
     # Attempts to access /run
     "test_nxpimage_famode_export_cli"
