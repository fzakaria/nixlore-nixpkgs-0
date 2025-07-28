From: "Phillip Seeber" <phillip.seeber@uni-jena.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/17] tblite: add option to build with cmake in addition to meson
Date: Mon, 28 Jul 2025 14:35:14 +0000
Message-ID: <429106.patch.a125985c79e7@nixpkgs.nixlore.dev>
In-Reply-To: <429106@nixpkgs.nixlore.dev>
References: <429106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/429106/commits/a125985c79e7af80f6af755ea7d565930892f99d
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/tblite/default.nix      | 33 +++++++++++++++++--
 .../science/chemistry/tblite/pkgconfig.patch  | 13 ++++++++
 2 files changed, 44 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/libraries/science/chemistry/tblite/pkgconfig.patch

diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
index 860a9f55d42f..9058a36df8a8 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/default.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/default.nix
@@ -3,8 +3,10 @@
   lib,
   fetchFromGitHub,
   gfortran,
+  buildType ? "meson",
   meson,
   ninja,
+  cmake,
   pkg-config,
   blas,
   lapack,
@@ -17,6 +19,12 @@
 }:
 
 assert !blas.isILP64 && !lapack.isILP64;
+assert (
+  builtins.elem buildType [
+    "meson"
+    "cmake"
+  ]
+);
 
 stdenv.mkDerivation rec {
   pname = "tblite";
@@ -29,11 +37,23 @@ stdenv.mkDerivation rec {
     hash = "sha256-KV2fxB+SF4LilN/87YCvxUt4wsY4YyIV4tqnn+3/0oI=";
   };
 
+  patches = [
+    ./0001-fix-multicharge-dep-needed-for-static-compilation.patch
+
+    # Fix wrong paths in pkg-config file
+    ./pkgconfig.patch
+  ];
+
   nativeBuildInputs = [
     gfortran
+    pkg-config
+  ]
+  ++ lib.optionals (buildType == "meson") [
     meson
     ninja
-    pkg-config
+  ]
+  ++ lib.optionals (buildType == "cmake") [
+    cmake
   ];
 
   buildInputs = [
@@ -52,7 +72,16 @@ stdenv.mkDerivation rec {
     "dev"
   ];
 
-  doCheck = true;
+  checkInputs = [
+    python3
+  ];
+
+  checkFlags = [
+    "-j1" # Tests hang when multiple are run in parallel
+  ];
+
+  doCheck = buildType == "meson";
+
   preCheck = ''
     export OMP_NUM_THREADS=2
   '';
diff --git a/pkgs/development/libraries/science/chemistry/tblite/pkgconfig.patch b/pkgs/development/libraries/science/chemistry/tblite/pkgconfig.patch
new file mode 100644
index 000000000000..00c7e907733b
--- /dev/null
+++ b/pkgs/development/libraries/science/chemistry/tblite/pkgconfig.patch
@@ -0,0 +1,13 @@
+diff --git a/config/template.pc b/config/template.pc
+index 3d6efbb..e338a42 100644
+--- a/config/template.pc
++++ b/config/template.pc
+@@ -1,6 +1,6 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-libdir=${prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@CMAKE_INSTALL_FULL_LIBDIR@
++includedir=@CMAKE_INSTALL_FULL_INCLUDEDIR@
+ 
+ Name: @PROJECT_NAME@
+ Description: @PROJECT_DESCRIPTION@
