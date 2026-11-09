From: "sheepforce" <phillip.seeber@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/12] tblite: enable HDF5, trexio, ddX and add optional MPI support
Date: Mon, 09 Nov 2026 15:33:58 +0000
Message-ID: <585531.patch.bed1868b5731@nixpkgs.nixlore.dev>
In-Reply-To: <585531@nixpkgs.nixlore.dev>
References: <585531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/585531/commits/bed1868b5731c34dd8f63b3592f440bafd8fc2ab
X-GitHub-Login: sheepforce
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: GLM-5.2 in Kilo-Code 7.8.8
---
 .../science/chemistry/tblite/default.nix      | 37 +++++++++++++++++--
 .../science/chemistry/tblite/python.nix       |  6 +++
 2 files changed, 39 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/science/chemistry/tblite/default.nix b/pkgs/development/libraries/science/chemistry/tblite/default.nix
index 9715bca5c274..d0df82ad0671 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/default.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/default.nix
@@ -16,7 +16,14 @@
   multicharge,
   dftd4,
   simple-dftd3,
+  ddx,
+  hdf5-fortran,
+  trexio,
   python3,
+  mpi,
+  scalapack,
+  mpiCheckPhaseHook,
+  enableMpi ? false,
 }:
 
 assert !blas.isILP64 && !lapack.isILP64;
@@ -76,12 +83,33 @@ stdenv.mkDerivation (finalAttrs: {
     multicharge
     dftd4
     simple-dftd3
+    ddx
+    hdf5-fortran
+    trexio
+  ]
+  ++ lib.optionals enableMpi [
+    mpi
+    scalapack
   ];
 
+  propagatedBuildInputs = lib.optional enableMpi mpi;
+
+  propagatedUserEnvPkgs = lib.optional enableMpi mpi;
+
   mesonFlags = [
-    "-Dddx=false"
-    "-Dhdf5=disabled"
-    "-Dtrexio=disabled"
+    (lib.mesonBool "ddx" true)
+    (lib.mesonEnable "hdf5" true)
+    (lib.mesonEnable "trexio" true)
+    (lib.mesonBool "mpi" enableMpi)
+    (lib.mesonBool "scalapack" enableMpi)
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "TBLITE_WITH_DDX" true)
+    (lib.cmakeBool "TBLITE_WITH_HDF5" true)
+    (lib.cmakeBool "TBLITE_WITH_TREXIO" true)
+    (lib.cmakeBool "TBLITE_WITH_MPI" enableMpi)
+    (lib.cmakeBool "TBLITE_WITH_SCALAPACK" enableMpi)
   ];
 
   outputs = [
@@ -93,7 +121,8 @@ stdenv.mkDerivation (finalAttrs: {
     # Runs python test drivers (test/*/tester.py) during checkPhase, so it must be available on the
     # build host (strictDeps)
     python3
-  ];
+  ]
+  ++ lib.optional enableMpi mpiCheckPhaseHook;
 
   checkPhase = ''
     runHook preCheck
diff --git a/pkgs/development/libraries/science/chemistry/tblite/python.nix b/pkgs/development/libraries/science/chemistry/tblite/python.nix
index d08a6d981b00..abb179836d1f 100644
--- a/pkgs/development/libraries/science/chemistry/tblite/python.nix
+++ b/pkgs/development/libraries/science/chemistry/tblite/python.nix
@@ -17,6 +17,9 @@
   toml-f,
   multicharge,
   dftd4,
+  ddx,
+  hdf5-fortran,
+  trexio,
   simple-dftd3,
 }:
 
@@ -59,6 +62,9 @@ buildPythonPackage {
     toml-f
     multicharge
     dftd4
+    ddx
+    hdf5-fortran
+    trexio
   ];
 
   pythonImportsCheck = [
