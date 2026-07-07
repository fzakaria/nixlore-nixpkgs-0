From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nwchem: migrate to by-name
Date: Tue, 07 Jul 2026 23:37:44 +0000
Message-ID: <539409.patch.675204a0816f@nixpkgs.nixlore.dev>
In-Reply-To: <539409@nixpkgs.nixlore.dev>
References: <539409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539409/commits/675204a0816f04aada2de59ff1d6906e7876b054
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/chemistry/nwchem/default.nix      | 245 ------------------
 pkgs/by-name/nw/nwchem/package.nix            | 245 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 245 insertions(+), 247 deletions(-)
 delete mode 100644 pkgs/applications/science/chemistry/nwchem/default.nix
 create mode 100644 pkgs/by-name/nw/nwchem/package.nix

diff --git a/pkgs/applications/science/chemistry/nwchem/default.nix b/pkgs/applications/science/chemistry/nwchem/default.nix
deleted file mode 100644
index a11d651b3d7a..000000000000
--- a/pkgs/applications/science/chemistry/nwchem/default.nix
+++ /dev/null
@@ -1,245 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchurl,
-  mpiCheckPhaseHook,
-  which,
-  openssh,
-  gcc,
-  gfortran,
-  perl,
-  mpi,
-  blas-ilp64,
-  lapack-ilp64,
-  scalapack-ilp64,
-  libxc,
-  python3,
-  tcsh,
-  automake,
-  autoconf,
-  libtool,
-  makeWrapper,
-  mpich,
-}:
-
-assert blas-ilp64.isILP64 == lapack-ilp64.isILP64;
-assert blas-ilp64.isILP64 == scalapack-ilp64.isILP64;
-
-let
-  versionGA = "5.8.2"; # Fixed by nwchem
-
-  gaSrc = fetchFromGitHub {
-    owner = "GlobalArrays";
-    repo = "ga";
-    rev = "v${versionGA}";
-    hash = "sha256-2ffQIg9topqKX7ygnWaa/UunL9d0Lj9qr9xucsjLuoY=";
-  };
-
-  dftd3Src = fetchurl {
-    url = "https://www.chemie.uni-bonn.de/grimme/software/dft-d3/dftd3.tgz";
-    hash = "sha256-2Xz5dY9hqoH9hUJUSPv0pujOB8EukjZzmDGjrzKID1k=";
-  };
-
-  plumedSrc = fetchFromGitHub {
-    owner = "edoapra";
-    repo = "plumed2";
-    rev = "88f06db71173e7893713a582e5ada7193e8ae1c9";
-    hash = "sha256-p5XNxHcE/QkJ5WdQH/xPp2EyrqCNjA/w/e1R2fkwYts=";
-  };
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "nwchem";
-  version = "7.2.3";
-
-  src = fetchFromGitHub {
-    owner = "nwchemgit";
-    repo = "nwchem";
-    tag = "v${finalAttrs.version}-release";
-    hash = "sha256-2qc4kLb/WmUJuJGonIyS7pgCfyt8yXdcpDAKU0RMY58=";
-  };
-
-  strictDeps = true;
-  __structuredAttrs = true;
-
-  outputs = [
-    "out"
-    "dev"
-  ];
-
-  nativeBuildInputs = [
-    perl
-    automake
-    autoconf
-    libtool
-    makeWrapper
-    gfortran
-    which
-    mpich
-    python3
-    openssh
-  ];
-  buildInputs = [
-    tcsh
-    blas-ilp64
-    lapack-ilp64
-    scalapack-ilp64
-    libxc
-    python3
-  ];
-  propagatedBuildInputs = [ mpi ];
-  propagatedUserEnvPkgs = [ mpi ];
-
-  postUnpack = ''
-    # These run 'configure' in source tree and
-    # require a writable directory
-    cp -r ${gaSrc}/ source/src/tools/ga-${versionGA}
-    chmod -R u+w source/src/tools/ga-${versionGA}
-
-    cp -r ${plumedSrc} source/src/libext/plumed/plumed2
-    chmod -R u+w source/src/libext/plumed/plumed2
-
-    # Provide tarball in expected location
-    ln -s ${dftd3Src} source/src/nwpw/nwpwlib/nwpwxc/dftd3.tgz
-  '';
-
-  postPatch = ''
-    find -type f -executable -exec sed -i "s:/bin/csh:${tcsh}/bin/tcsh:" \{} \;
-    find -type f -name "GNUmakefile" -exec sed -i "s:/usr/bin/gcc:${gcc}/bin/gcc:" \{} \;
-    find -type f -name "GNUmakefile" -exec sed -i "s:/bin/rm:rm:" \{} \;
-    find -type f -executable -exec sed -i "s:/bin/rm:rm:" \{} \;
-    find -type f -name "makelib.h" -exec sed -i "s:/bin/rm:rm:" \{} \;
-
-    # Overwrite script, skipping the download
-    echo -e '#!/bin/sh\n cd ga-${versionGA};autoreconf -ivf' > src/tools/get-tools-github
-
-    # /usr/bin/env bash fails in sandbox/Makefile setting
-    substituteInPlace src/config/makefile.h --replace '/usr/bin/env bash' "${stdenv.shell}"
-
-    patchShebangs ./
-  '';
-
-  # There is no configure script. Instead the build is controlled via
-  # environment variables passed to the Makefile
-  configurePhase = ''
-    runHook preConfigure
-
-    # config parameters
-    export NWCHEM_TARGET="LINUX64"
-
-    export ARMCI_NETWORK="MPI-PR"
-    export USE_MPI="y"
-    export USE_MPIF="y"
-
-    export NWCHEM_MODULES="all python"
-
-    export USE_PYTHONCONFIG="y"
-    export USE_PYTHON64="n"
-    export PYTHONLIBTYPE="so"
-    export PYTHONHOME="${python3}"
-    export PYTHONVERSION=${lib.versions.majorMinor python3.version}
-
-    export BLASOPT="-L${blas-ilp64}/lib -lblas"
-    export LAPACK_LIB="-L${lapack-ilp64}/lib -llapack"
-    export BLAS_SIZE=${if blas-ilp64.isILP64 then "8" else "4"}
-    export USE_SCALAPACK="y"
-    export SCALAPACK="-L${scalapack-ilp64}/lib -lscalapack"
-    export SCALAPACK_SIZE=${if scalapack-ilp64.isILP64 then "8" else "4"}
-
-    export LIBXC_INCLUDE="${lib.getDev libxc}/include"
-    export LIBXC_MODDIR="${lib.getDev libxc}/include"
-    export LIBXC_LIB="${lib.getLib libxc}/lib"
-
-    # extra TCE related options
-    export MRCC_METHODS="y"
-    export EACCSD="y"
-    export IPCCSD="y"
-
-    export CCSDTQ="y"
-
-    export NWCHEM_TOP="$(pwd)"
-
-    runHook postConfigure
-  '';
-
-  # Required for build with gcc-14
-  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int -std=gnu17";
-
-  enableParallelBuilding = true;
-
-  preBuild = ''
-    ln -s ${gaSrc} src/tools/ga-${versionGA}.tar.gz
-    cd src
-    make nwchem_config
-    ${lib.optionalString (!blas-ilp64.isILP64) "make 64_to_32"}
-  '';
-
-  postBuild = ''
-    cd $NWCHEM_TOP/src/util
-    make version
-    make
-    cd $NWCHEM_TOP/src
-    make link
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    mkdir -p $out/bin $out/share/nwchem
-
-    cp $NWCHEM_TOP/bin/LINUX64/nwchem $out/bin/nwchem
-    cp -r $NWCHEM_TOP/src/data $out/share/nwchem/
-    cp -r $NWCHEM_TOP/src/basis/libraries $out/share/nwchem/data
-    cp -r $NWCHEM_TOP/src/nwpw/libraryps $out/share/nwchem/data
-
-    wrapProgram $out/bin/nwchem \
-      --set-default NWCHEM_BASIS_LIBRARY $out/share/nwchem/data/libraries/
-
-    cat > $out/share/nwchem/nwchemrc << EOF
-    nwchem_basis_library $out/share/nwchem/data/libraries/
-    nwchem_nwpw_library $out/share/nwchem//data/libraryps/
-    ffield amber
-    amber_1 $out/share/nwchem/data/amber_s/
-    amber_2 $out/share/nwchem/data/amber_q/
-    amber_3 $out/share/nwchem/data/amber_x/
-    amber_4 $out/share/nwchem/data/amber_u/
-    spce    $out/share/nwchem/data/solvents/spce.rst
-    charmm_s $out/share/nwchem/data/charmm_s/
-    charmm_x $out/share/nwchem/data/charmm_x/
-    EOF
-
-    runHook postInstall
-  '';
-
-  doCheck = false;
-
-  doInstallCheck = true;
-  nativeInstallCheckInputs = [ mpiCheckPhaseHook ];
-  installCheckPhase = ''
-    runHook preInstallCheck
-
-    # run a simple water test
-    mpirun -np 2 $out/bin/nwchem $NWCHEM_TOP/QA/tests/h2o/h2o.nw > h2o.out
-    grep "Total SCF energy" h2o.out  | grep 76.010538
-
-    runHook postInstallCheck
-  '';
-
-  passthru = { inherit mpi; };
-
-  meta = {
-    description = "Open Source High-Performance Computational Chemistry";
-    mainProgram = "nwchem";
-    platforms = [
-      "x86_64-linux"
-      "aarch64-linux"
-    ];
-    maintainers = with lib.maintainers; [
-      sheepforce
-      markuskowa
-    ];
-    homepage = "https://nwchemgit.github.io";
-    license = lib.licenses.ecl20;
-  };
-})
diff --git a/pkgs/by-name/nw/nwchem/package.nix b/pkgs/by-name/nw/nwchem/package.nix
new file mode 100644
index 000000000000..a11d651b3d7a
--- /dev/null
+++ b/pkgs/by-name/nw/nwchem/package.nix
@@ -0,0 +1,245 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  fetchurl,
+  mpiCheckPhaseHook,
+  which,
+  openssh,
+  gcc,
+  gfortran,
+  perl,
+  mpi,
+  blas-ilp64,
+  lapack-ilp64,
+  scalapack-ilp64,
+  libxc,
+  python3,
+  tcsh,
+  automake,
+  autoconf,
+  libtool,
+  makeWrapper,
+  mpich,
+}:
+
+assert blas-ilp64.isILP64 == lapack-ilp64.isILP64;
+assert blas-ilp64.isILP64 == scalapack-ilp64.isILP64;
+
+let
+  versionGA = "5.8.2"; # Fixed by nwchem
+
+  gaSrc = fetchFromGitHub {
+    owner = "GlobalArrays";
+    repo = "ga";
+    rev = "v${versionGA}";
+    hash = "sha256-2ffQIg9topqKX7ygnWaa/UunL9d0Lj9qr9xucsjLuoY=";
+  };
+
+  dftd3Src = fetchurl {
+    url = "https://www.chemie.uni-bonn.de/grimme/software/dft-d3/dftd3.tgz";
+    hash = "sha256-2Xz5dY9hqoH9hUJUSPv0pujOB8EukjZzmDGjrzKID1k=";
+  };
+
+  plumedSrc = fetchFromGitHub {
+    owner = "edoapra";
+    repo = "plumed2";
+    rev = "88f06db71173e7893713a582e5ada7193e8ae1c9";
+    hash = "sha256-p5XNxHcE/QkJ5WdQH/xPp2EyrqCNjA/w/e1R2fkwYts=";
+  };
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "nwchem";
+  version = "7.2.3";
+
+  src = fetchFromGitHub {
+    owner = "nwchemgit";
+    repo = "nwchem";
+    tag = "v${finalAttrs.version}-release";
+    hash = "sha256-2qc4kLb/WmUJuJGonIyS7pgCfyt8yXdcpDAKU0RMY58=";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  nativeBuildInputs = [
+    perl
+    automake
+    autoconf
+    libtool
+    makeWrapper
+    gfortran
+    which
+    mpich
+    python3
+    openssh
+  ];
+  buildInputs = [
+    tcsh
+    blas-ilp64
+    lapack-ilp64
+    scalapack-ilp64
+    libxc
+    python3
+  ];
+  propagatedBuildInputs = [ mpi ];
+  propagatedUserEnvPkgs = [ mpi ];
+
+  postUnpack = ''
+    # These run 'configure' in source tree and
+    # require a writable directory
+    cp -r ${gaSrc}/ source/src/tools/ga-${versionGA}
+    chmod -R u+w source/src/tools/ga-${versionGA}
+
+    cp -r ${plumedSrc} source/src/libext/plumed/plumed2
+    chmod -R u+w source/src/libext/plumed/plumed2
+
+    # Provide tarball in expected location
+    ln -s ${dftd3Src} source/src/nwpw/nwpwlib/nwpwxc/dftd3.tgz
+  '';
+
+  postPatch = ''
+    find -type f -executable -exec sed -i "s:/bin/csh:${tcsh}/bin/tcsh:" \{} \;
+    find -type f -name "GNUmakefile" -exec sed -i "s:/usr/bin/gcc:${gcc}/bin/gcc:" \{} \;
+    find -type f -name "GNUmakefile" -exec sed -i "s:/bin/rm:rm:" \{} \;
+    find -type f -executable -exec sed -i "s:/bin/rm:rm:" \{} \;
+    find -type f -name "makelib.h" -exec sed -i "s:/bin/rm:rm:" \{} \;
+
+    # Overwrite script, skipping the download
+    echo -e '#!/bin/sh\n cd ga-${versionGA};autoreconf -ivf' > src/tools/get-tools-github
+
+    # /usr/bin/env bash fails in sandbox/Makefile setting
+    substituteInPlace src/config/makefile.h --replace '/usr/bin/env bash' "${stdenv.shell}"
+
+    patchShebangs ./
+  '';
+
+  # There is no configure script. Instead the build is controlled via
+  # environment variables passed to the Makefile
+  configurePhase = ''
+    runHook preConfigure
+
+    # config parameters
+    export NWCHEM_TARGET="LINUX64"
+
+    export ARMCI_NETWORK="MPI-PR"
+    export USE_MPI="y"
+    export USE_MPIF="y"
+
+    export NWCHEM_MODULES="all python"
+
+    export USE_PYTHONCONFIG="y"
+    export USE_PYTHON64="n"
+    export PYTHONLIBTYPE="so"
+    export PYTHONHOME="${python3}"
+    export PYTHONVERSION=${lib.versions.majorMinor python3.version}
+
+    export BLASOPT="-L${blas-ilp64}/lib -lblas"
+    export LAPACK_LIB="-L${lapack-ilp64}/lib -llapack"
+    export BLAS_SIZE=${if blas-ilp64.isILP64 then "8" else "4"}
+    export USE_SCALAPACK="y"
+    export SCALAPACK="-L${scalapack-ilp64}/lib -lscalapack"
+    export SCALAPACK_SIZE=${if scalapack-ilp64.isILP64 then "8" else "4"}
+
+    export LIBXC_INCLUDE="${lib.getDev libxc}/include"
+    export LIBXC_MODDIR="${lib.getDev libxc}/include"
+    export LIBXC_LIB="${lib.getLib libxc}/lib"
+
+    # extra TCE related options
+    export MRCC_METHODS="y"
+    export EACCSD="y"
+    export IPCCSD="y"
+
+    export CCSDTQ="y"
+
+    export NWCHEM_TOP="$(pwd)"
+
+    runHook postConfigure
+  '';
+
+  # Required for build with gcc-14
+  env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-int -std=gnu17";
+
+  enableParallelBuilding = true;
+
+  preBuild = ''
+    ln -s ${gaSrc} src/tools/ga-${versionGA}.tar.gz
+    cd src
+    make nwchem_config
+    ${lib.optionalString (!blas-ilp64.isILP64) "make 64_to_32"}
+  '';
+
+  postBuild = ''
+    cd $NWCHEM_TOP/src/util
+    make version
+    make
+    cd $NWCHEM_TOP/src
+    make link
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    mkdir -p $out/bin $out/share/nwchem
+
+    cp $NWCHEM_TOP/bin/LINUX64/nwchem $out/bin/nwchem
+    cp -r $NWCHEM_TOP/src/data $out/share/nwchem/
+    cp -r $NWCHEM_TOP/src/basis/libraries $out/share/nwchem/data
+    cp -r $NWCHEM_TOP/src/nwpw/libraryps $out/share/nwchem/data
+
+    wrapProgram $out/bin/nwchem \
+      --set-default NWCHEM_BASIS_LIBRARY $out/share/nwchem/data/libraries/
+
+    cat > $out/share/nwchem/nwchemrc << EOF
+    nwchem_basis_library $out/share/nwchem/data/libraries/
+    nwchem_nwpw_library $out/share/nwchem//data/libraryps/
+    ffield amber
+    amber_1 $out/share/nwchem/data/amber_s/
+    amber_2 $out/share/nwchem/data/amber_q/
+    amber_3 $out/share/nwchem/data/amber_x/
+    amber_4 $out/share/nwchem/data/amber_u/
+    spce    $out/share/nwchem/data/solvents/spce.rst
+    charmm_s $out/share/nwchem/data/charmm_s/
+    charmm_x $out/share/nwchem/data/charmm_x/
+    EOF
+
+    runHook postInstall
+  '';
+
+  doCheck = false;
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ mpiCheckPhaseHook ];
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # run a simple water test
+    mpirun -np 2 $out/bin/nwchem $NWCHEM_TOP/QA/tests/h2o/h2o.nw > h2o.out
+    grep "Total SCF energy" h2o.out  | grep 76.010538
+
+    runHook postInstallCheck
+  '';
+
+  passthru = { inherit mpi; };
+
+  meta = {
+    description = "Open Source High-Performance Computational Chemistry";
+    mainProgram = "nwchem";
+    platforms = [
+      "x86_64-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [
+      sheepforce
+      markuskowa
+    ];
+    homepage = "https://nwchemgit.github.io";
+    license = lib.licenses.ecl20;
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index c2ef35a3286e..4ee9ae8f1fef 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10315,8 +10315,6 @@ with pkgs;
 
   molbar = with python3Packages; toPythonApplication molbar;
 
-  nwchem = callPackage ../applications/science/chemistry/nwchem { };
-
   pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
 
   quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
