From: "samir" <samirbgno@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pynest2d: fix build by switching to sip6
Date: Thu, 26 Nov 2026 20:21:13 +0000
Message-ID: <593817.patch.2f994d6c884f@nixpkgs.nixlore.dev>
In-Reply-To: <593817@nixpkgs.nixlore.dev>
References: <593817@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593817/commits/2f994d6c884f1b221b182c0a8547ee13a1824c37
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit adbc987d3302ff16b7ec027957bd9e0ec92b9bc3)
---
 .../python-modules/pynest2d/default.nix       | 56 +++++++++++++------
 1 file changed, 39 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/python-modules/pynest2d/default.nix b/pkgs/development/python-modules/pynest2d/default.nix
index 92912a14f824..67b977a17073 100644
--- a/pkgs/development/python-modules/pynest2d/default.nix
+++ b/pkgs/development/python-modules/pynest2d/default.nix
@@ -2,18 +2,18 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
-  python,
-  cmake,
   libnest2d,
-  sip4,
+  sip,
+  setuptools,
+  wheel,
   clipper,
-  distutils,
+  pyqt6-sip,
 }:
 
 buildPythonPackage (finalAttrs: {
   version = "5.3.0";
   pname = "pynest2d";
-  pyproject = false;
+  pyproject = true;
 
   src = fetchFromGitHub {
     owner = "Ultimaker";
@@ -22,22 +22,44 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-J7QFzWvqOaUx4Gfi5VLLWi0hJIyfYc0Htu2CM7ze6xA=";
   };
 
-  propagatedBuildInputs = [
+  # upstream only ships a conan recipe that generates the pyproject.toml
+  postPatch = ''
+    cat > pyproject.toml <<'TOML'
+    [build-system]
+    requires = ["sip >=6, <7", "setuptools>=40.8.0", "wheel"]
+    build-backend = "sipbuild.api"
+
+    [project]
+    name = "pynest2d"
+    version = "${finalAttrs.version}"
+
+    [tool.sip.project]
+    sip-files-dir = "python"
+    sip-module = "PyQt6.sip"
+    abi-version = "13.10"
+
+    [tool.sip.bindings.pynest2d]
+    include-dirs = ["${libnest2d}/include", "${lib.getDev clipper}/include/polyclipping"]
+    libraries = ["polyclipping", "nlopt"]
+    define-macros = ["LIBNEST2D_GEOMETRIES_clipper", "LIBNEST2D_OPTIMIZER_nlopt", "LIBNEST2D_THREADING_std"]
+    extra-compile-args = ["-std=c++17"]
+    TOML
+  '';
+
+  build-system = [
+    sip
+    setuptools
+    wheel
+  ];
+
+  dependencies = [ pyqt6-sip ];
+
+  buildInputs = [
     libnest2d
-    sip4
     clipper
-    distutils
-  ];
-  nativeBuildInputs = [
-    cmake
-    sip4
   ];
 
-  env.CLIPPER_PATH = clipper.out;
-
-  postPatch = ''
-    sed -i 's#''${Python3_SITEARCH}#${placeholder "out"}/${python.sitePackages}#' cmake/SIPMacros.cmake
-  '';
+  pythonImportsCheck = [ "pynest2d" ];
 
   meta = {
     description = "Python bindings for libnest2d";
