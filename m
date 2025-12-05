From: "chillcicada" <2210227279@qq.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] siesta: 5.2.2 -> 5.4.1; migrate to by-name
Date: Fri, 05 Dec 2025 05:14:41 +0000
Message-ID: <468008.patch.172a6157aa15@nixpkgs.nixlore.dev>
In-Reply-To: <468008@nixpkgs.nixlore.dev>
References: <468008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468008/commits/172a6157aa15891cfe306f33b6856381e03debf2
X-GitHub-Login: chillcicada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/siesta/default.nix      | 107 ------------------
 pkgs/by-name/si/siesta/package.nix            | 101 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   4 +-
 3 files changed, 102 insertions(+), 110 deletions(-)
 delete mode 100644 pkgs/applications/science/chemistry/siesta/default.nix
 create mode 100644 pkgs/by-name/si/siesta/package.nix

diff --git a/pkgs/applications/science/chemistry/siesta/default.nix b/pkgs/applications/science/chemistry/siesta/default.nix
deleted file mode 100644
index 348fdaee60f4..000000000000
--- a/pkgs/applications/science/chemistry/siesta/default.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{
-  lib,
-  stdenv,
-  gfortran,
-  blas,
-  lapack,
-  scalapack,
-  useMpi ? false,
-  mpi,
-  fetchFromGitLab,
-  cmake,
-  pkg-config,
-  readline,
-  ninja,
-  elpa,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "siesta";
-  version = "5.2.2";
-
-  src = fetchFromGitLab {
-    owner = "siesta-project";
-    repo = "siesta";
-    tag = finalAttrs.version;
-    hash = "sha256-pud8RlJAT+0TwyPRsbf5D/8FfLjZvPYPf84Xb7UH6os=";
-    fetchSubmodules = true;
-  };
-
-  passthru = {
-    inherit mpi;
-  };
-
-  nativeBuildInputs = [
-    ninja
-    gfortran
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    blas
-    lapack
-    readline
-    elpa
-  ]
-  ++ lib.optionals useMpi [
-    mpi
-    scalapack
-  ];
-
-  NIX_LDFLAGS = "-lm";
-
-  cmakeFlags = [
-    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
-    "-DCMAKE_INSTALL_INCLUDEDIR=include"
-    "-DCMAKE_INSTALL_LIBDIR=lib"
-  ];
-
-  enableParallelBuilding = false; # Started making trouble with gcc-11
-
-  preBuild = ''
-    # See https://gitlab.com/siesta-project/siesta/-/commit/a10bf1628e7141ba263841889c3503c263de1582
-    # This may be fixed in the next release.
-    makeFlagsArray=(
-        FFLAGS="-fallow-argument-mismatch"
-    )
-  ''
-  + (
-    if useMpi then
-      ''
-        makeFlagsArray+=(
-            CC="mpicc" FC="mpifort"
-            FPPFLAGS="-DMPI" MPI_INTERFACE="libmpi_f90.a" MPI_INCLUDE="."
-            COMP_LIBS="" LIBS="-lblas -llapack -lscalapack"
-        );
-      ''
-    else
-      ''
-        makeFlagsArray+=(
-          COMP_LIBS="" LIBS="-lblas -llapack"
-        );
-      ''
-  );
-
-  meta = {
-    description = "First-principles materials simulation code using DFT";
-    mainProgram = "siesta";
-    longDescription = ''
-      SIESTA is both a method and its computer program
-      implementation, to perform efficient electronic structure
-      calculations and ab initio molecular dynamics simulations of
-      molecules and solids. SIESTA's efficiency stems from the use
-      of strictly localized basis sets and from the implementation
-      of linear-scaling algorithms which can be applied to suitable
-      systems. A very important feature of the code is that its
-      accuracy and cost can be tuned in a wide range, from quick
-      exploratory calculations to highly accurate simulations
-      matching the quality of other approaches, such as plane-wave
-      and all-electron methods.
-    '';
-    homepage = "https://siesta-project.org/siesta/";
-    license = lib.licenses.gpl2;
-    platforms = [ "x86_64-linux" ];
-    maintainers = [ lib.maintainers.costrouc ];
-  };
-})
diff --git a/pkgs/by-name/si/siesta/package.nix b/pkgs/by-name/si/siesta/package.nix
new file mode 100644
index 000000000000..36a6c07e3b82
--- /dev/null
+++ b/pkgs/by-name/si/siesta/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  stdenv,
+  gfortran,
+  blas,
+  lapack,
+  scalapack,
+  useMpi ? false,
+  mpi,
+  fetchFromGitLab,
+  cmake,
+  pkg-config,
+  readline,
+  ninja,
+  elpa,
+  nix-update-script,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "siesta";
+  version = "5.4.1";
+
+  src = fetchFromGitLab {
+    owner = "siesta-project";
+    repo = "siesta";
+    tag = finalAttrs.version;
+    hash = "sha256-pud8RlJAT+0TwyPRsbf5D/8FfLjZvPYPf84Xb7UH6os=";
+    fetchSubmodules = true;
+  };
+
+  passthru = {
+    inherit mpi;
+    updateScript = nix-update-script { };
+  };
+
+  nativeBuildInputs = [
+    ninja
+    gfortran
+    cmake
+    pkg-config
+  ];
+
+  buildInputs = [
+    blas
+    lapack
+    readline
+    elpa
+  ]
+  ++ lib.optionals useMpi [
+    mpi
+    scalapack
+  ];
+
+  NIX_LDFLAGS = "-lm";
+
+  cmakeFlags = [
+    "-DCMAKE_POLICY_VERSION_MINIMUM=3.5"
+    "-DCMAKE_INSTALL_INCLUDEDIR=include"
+    "-DCMAKE_INSTALL_LIBDIR=lib"
+  ];
+
+  enableParallelBuilding = false; # Started making trouble with gcc-11
+
+  preBuild =
+    if useMpi then
+      ''
+        makeFlagsArray+=(
+            CC="mpicc" FC="mpifort"
+            FPPFLAGS="-DMPI" MPI_INTERFACE="libmpi_f90.a" MPI_INCLUDE="."
+            COMP_LIBS="" LIBS="-lblas -llapack -lscalapack"
+        );
+      ''
+    else
+      ''
+        makeFlagsArray+=(
+          COMP_LIBS="" LIBS="-lblas -llapack"
+        );
+      '';
+
+  meta = {
+    description = "First-principles materials simulation code using DFT";
+    mainProgram = "siesta";
+    longDescription = ''
+      SIESTA is both a method and its computer program
+      implementation, to perform efficient electronic structure
+      calculations and ab initio molecular dynamics simulations of
+      molecules and solids. SIESTA's efficiency stems from the use
+      of strictly localized basis sets and from the implementation
+      of linear-scaling algorithms which can be applied to suitable
+      systems. A very important feature of the code is that its
+      accuracy and cost can be tuned in a wide range, from quick
+      exploratory calculations to highly accurate simulations
+      matching the quality of other approaches, such as plane-wave
+      and all-electron methods.
+    '';
+    homepage = "https://siesta-project.org/siesta/";
+    license = lib.licenses.gpl2;
+    platforms = [ "x86_64-linux" ];
+    maintainers = [ lib.maintainers.costrouc ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 33abc69ae03f..b99714478f4c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13338,9 +13338,7 @@ with pkgs;
     hdf5 = hdf5-fortran;
   };
 
-  siesta = callPackage ../applications/science/chemistry/siesta { };
-
-  siesta-mpi = callPackage ../applications/science/chemistry/siesta { useMpi = true; };
+  siesta-mpi = callPackage ../by-name/si/siesta/package.nix { useMpi = true; };
 
   cp2k = callPackage ../by-name/cp/cp2k/package.nix {
     libxc = pkgs.libxc_7;
