From: "Timo Gottszky" <timogottszky+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.openexr: init at 3.4.13
Date: Sun, 26 Jul 2026 18:19:33 +0000
Message-ID: <546021.patch.092a66fa0093@nixpkgs.nixlore.dev>
In-Reply-To: <546021@nixpkgs.nixlore.dev>
References: <546021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546021/commits/092a66fa0093ded39ce6b248b9a7ec3a53fdb30a
X-GitHub-Login: Ambossmann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/openexr/3.nix      |  3 +
 .../python-modules/openexr/default.nix        | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 3 files changed, 69 insertions(+)
 create mode 100644 pkgs/development/python-modules/openexr/default.nix

diff --git a/pkgs/development/libraries/openexr/3.nix b/pkgs/development/libraries/openexr/3.nix
index 511d7bb1a344..13ffc87832fd 100644
--- a/pkgs/development/libraries/openexr/3.nix
+++ b/pkgs/development/libraries/openexr/3.nix
@@ -9,6 +9,7 @@
   pkg-config,
   libjxl,
   pkgsCross,
+  python3Packages,
 }:
 
 stdenv.mkDerivation rec {
@@ -91,11 +92,13 @@ stdenv.mkDerivation rec {
   passthru.tests = {
     inherit libjxl;
     musl = pkgsCross.musl64.openexr;
+    python = python3Packages.openexr;
   };
 
   meta = {
     description = "High dynamic-range (HDR) image file format";
     homepage = "https://www.openexr.com";
+    changelog = "https://github.com/AcademySoftwareFoundation/OpenEXR/blob/v${version}/CHANGES.md";
     license = lib.licenses.bsd3;
     maintainers = with lib.maintainers; [ paperdigits ];
     platforms = lib.platforms.all;
diff --git a/pkgs/development/python-modules/openexr/default.nix b/pkgs/development/python-modules/openexr/default.nix
new file mode 100644
index 000000000000..6eeb95f17208
--- /dev/null
+++ b/pkgs/development/python-modules/openexr/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  pytestCheckHook,
+  pkgs,
+  cmake,
+  ninja,
+  numpy,
+  pybind11,
+  scikit-build-core,
+  imath,
+}:
+
+buildPythonPackage {
+  pname = "openexr";
+  inherit (pkgs.openexr) version src;
+  pyproject = true;
+  __structuredAttrs = true;
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail "==" ">=" \
+      --replace-fail "cmake.targets" "build.targets"
+  '';
+
+  cmakeFlags = [
+    "-DOPENEXR_FORCE_INTERNAL_IMATH=OFF"
+  ];
+
+  build-system = [
+    cmake
+    ninja
+    pybind11
+    scikit-build-core
+  ];
+
+  dontUseCmakeConfigure = true;
+
+  buildInputs = [
+    imath
+  ];
+
+  dependencies = [
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "src/wrappers/python/tests"
+  ];
+
+  pythonImportsCheck = [
+    "OpenEXR"
+  ];
+
+  meta = {
+    description = "Python bindings for the OpenEXR image file format";
+    inherit (pkgs.openexr.meta) homepage changelog license;
+    maintainers = with lib.maintainers; [ ambossmann ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index befd954b2254..9d91a395c98f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12348,6 +12348,8 @@ self: super: with self; {
 
   openevsewifi = callPackage ../development/python-modules/openevsewifi { };
 
+  openexr = callPackage ../development/python-modules/openexr { };
+
   openfga-sdk = callPackage ../development/python-modules/openfga-sdk { };
 
   openhomedevice = callPackage ../development/python-modules/openhomedevice { };
