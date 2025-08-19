From: "Ben Darwin" <bcdarwin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python313Packages.pylibjpeg-rle: init at 2.1.0
Date: Tue, 19 Aug 2025 01:13:26 +0000
Message-ID: <434880.patch.834b44782952@nixpkgs.nixlore.dev>
In-Reply-To: <434880@nixpkgs.nixlore.dev>
References: <434880@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434880/commits/834b447829521fa1368ed4edd4a9e184f747820a
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydicom/default.nix        |  2 +-
 .../python-modules/pylibjpeg-rle/default.nix  | 66 +++++++++++++++++++
 .../python-modules/pylibjpeg/default.nix      | 15 +++--
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 79 insertions(+), 6 deletions(-)
 create mode 100644 pkgs/development/python-modules/pylibjpeg-rle/default.nix

diff --git a/pkgs/development/python-modules/pydicom/default.nix b/pkgs/development/python-modules/pydicom/default.nix
index bfab7cb2f30f..999dce4733c4 100644
--- a/pkgs/development/python-modules/pydicom/default.nix
+++ b/pkgs/development/python-modules/pydicom/default.nix
@@ -46,7 +46,7 @@ buildPythonPackage rec {
       pillow
       #pyjpegls # not in nixpkgs
       #pylibjpeg.optional-dependencies.openjpeg # infinite recursion
-      #pylibjpeg.optional-dependencies.rle # not in nixpkgs
+      #pylibjpeg.optional-dependencies.rle # infinite recursion
       pylibjpeg-libjpeg
       gdcm
     ];
diff --git a/pkgs/development/python-modules/pylibjpeg-rle/default.nix b/pkgs/development/python-modules/pylibjpeg-rle/default.nix
new file mode 100644
index 000000000000..6b167dc4e5d3
--- /dev/null
+++ b/pkgs/development/python-modules/pylibjpeg-rle/default.nix
@@ -0,0 +1,66 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  cargo,
+  rustPlatform,
+  rustc,
+  numpy,
+  pydicom,
+  pylibjpeg-data,
+  pytestCheckHook,
+}:
+
+buildPythonPackage rec {
+  pname = "pylibjpeg-rle";
+  version = "2.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "pydicom";
+    repo = "pylibjpeg-rle";
+    tag = "v${version}";
+    hash = "sha256-S9QBZEYfM9cwhwycF9TDpHv44z6fXTu3wBr4ZZHxXR8=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit pname version src;
+    hash = "sha256-ZkaDnG7wXQeaefASdsUFxuDKxjLukczyJeUgfG9uIyo=";
+  };
+
+  build-system = [
+    cargo
+    rustPlatform.cargoSetupHook
+    rustPlatform.maturinBuildHook
+    rustc
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pydicom
+    pylibjpeg-data
+    pytestCheckHook
+  ];
+
+  preCheck = ''
+    mv rle/tests .
+    rm -r rle
+  '';
+
+  pythonImportsCheck = [
+    "rle"
+    "rle.rle"
+    "rle.utils"
+  ];
+
+  meta = {
+    description = "Fast DICOM RLE plugin for pylibjpeg";
+    homepage = "https://github.com/pydicom/pylibjpeg-rle";
+    changelog = "https://github.com/pydicom/pylibjpeg-rle/releases/tag/${src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ bcdarwin ];
+  };
+}
diff --git a/pkgs/development/python-modules/pylibjpeg/default.nix b/pkgs/development/python-modules/pylibjpeg/default.nix
index f557efcff292..7dcb45f49247 100644
--- a/pkgs/development/python-modules/pylibjpeg/default.nix
+++ b/pkgs/development/python-modules/pylibjpeg/default.nix
@@ -10,6 +10,7 @@
   pylibjpeg-data,
   pylibjpeg-libjpeg,
   pylibjpeg-openjpeg,
+  pylibjpeg-rle,
 }:
 
 buildPythonPackage rec {
@@ -30,11 +31,15 @@ buildPythonPackage rec {
 
   dependencies = [ numpy ];
 
-  optional-dependencies = {
-    libjpeg = [ pylibjpeg-libjpeg ];
-    openjpeg = [ pylibjpeg-openjpeg ];
-    #rle = [ pylibjpeg-rle ]; # not in Nixpkgs
-  };
+  optional-dependencies =
+    let
+      extras = {
+        libjpeg = [ pylibjpeg-libjpeg ];
+        openjpeg = [ pylibjpeg-openjpeg ];
+        rle = [ pylibjpeg-rle ];
+      };
+    in
+    extras // { all = lib.concatLists (lib.attrValues extras); };
 
   nativeCheckInputs = [
     pytestCheckHook
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2e20d69b6d51..e6f7fa40a576 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13208,6 +13208,8 @@ self: super: with self; {
 
   pylibjpeg-openjpeg = callPackage ../development/python-modules/pylibjpeg-openjpeg { };
 
+  pylibjpeg-rle = callPackage ../development/python-modules/pylibjpeg-rle { };
+
   pyliblo3 = callPackage ../development/python-modules/pyliblo3 { };
 
   pylibmc = callPackage ../development/python-modules/pylibmc { };
