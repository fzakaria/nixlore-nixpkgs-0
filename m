From: "Kiran Shila" <me@kiranshila.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] casacpp: init at 6.7.5.18
Date: Tue, 07 Apr 2026 17:51:25 +0000
Message-ID: <507670.patch.51cf4a812553@nixpkgs.nixlore.dev>
In-Reply-To: <507670@nixpkgs.nixlore.dev>
References: <507670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507670/commits/51cf4a81255301948f324cf450f55e800c325b2b
X-GitHub-Login: activexray
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ca/casacpp/casacpp-pkgconfig.patch        |  22 ++++
 pkgs/by-name/ca/casacpp/package.nix           | 120 ++++++++++++++++++
 2 files changed, 142 insertions(+)
 create mode 100644 pkgs/by-name/ca/casacpp/casacpp-pkgconfig.patch
 create mode 100644 pkgs/by-name/ca/casacpp/package.nix

diff --git a/pkgs/by-name/ca/casacpp/casacpp-pkgconfig.patch b/pkgs/by-name/ca/casacpp/casacpp-pkgconfig.patch
new file mode 100644
index 000000000000..5856af18c55b
--- /dev/null
+++ b/pkgs/by-name/ca/casacpp/casacpp-pkgconfig.patch
@@ -0,0 +1,22 @@
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 4d3cae2326..7954107f8f 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -195,6 +195,7 @@ foreach(_component IN LISTS casacpp_all_components)
+ endforeach()
+ 
+ # Install pkg-config support file
++set(pc_req_public "casacore cfitsio libxml-2.0 gsl protobuf grpc++ fftw3 libsakura")
+ CONFIGURE_FILE("casacpp.pc.in" "casacpp.pc" @ONLY)
+ set(CASACPP_PKGCONFIG_INSTALL_PREFIX "${CMAKE_INSTALL_PREFIX}/lib/pkgconfig")
+ INSTALL(FILES "${CMAKE_CURRENT_BINARY_DIR}/casacpp.pc" DESTINATION "${CASACPP_PKGCONFIG_INSTALL_PREFIX}")
+diff --git a/casacpp.pc.in b/casacpp.pc.in
+index 08a996b2c3..699cfb7319 100644
+--- a/casacpp.pc.in
++++ b/casacpp.pc.in
+@@ -9,4 +9,4 @@ Version: @PROJECT_VERSION@
+ Requires: @pc_req_public@
+ Requires.private: @pc_req_private@
+ Libs: -L${libdir} @PRIVATE_LIBS@
+-Cflags: -DWITHOUT_ACS -DWITHOUT_BOOST -I${includedir}/casacpp -I${includedir}/casacpp/protobuf_generated -I@CASACORE_INCLUDE_DIRS@ -I@CFITSIO_INCLUDE_DIRS@ -I@LibXML_INCLUDE_DIRS@ -I@GSL_INCLUDE_DIRS@
++Cflags: -DWITHOUT_ACS -DWITHOUT_BOOST -I${includedir}/casacpp -I${includedir}/casacpp/protobuf_generated
diff --git a/pkgs/by-name/ca/casacpp/package.nix b/pkgs/by-name/ca/casacpp/package.nix
new file mode 100644
index 000000000000..f495ec40a467
--- /dev/null
+++ b/pkgs/by-name/ca/casacpp/package.nix
@@ -0,0 +1,120 @@
+{
+  lib,
+  stdenv,
+  fetchgit,
+  cmake,
+  common-updater-scripts,
+  curl,
+  gnugrep,
+  writeShellScript,
+  pkg-config,
+  flex,
+  bison,
+  gfortran,
+  casacore,
+  libsakura,
+  grpc,
+  protobuf,
+  gsl,
+  libxml2,
+  libxslt,
+  fftw,
+  fftwFloat,
+  sqlite,
+  openssl,
+  mpi,
+  mpiSupport ? false,
+}:
+let
+  casacppPackages = {
+    fftw = fftw.override {
+      inherit mpi;
+      enableMpi = mpiSupport;
+    };
+    fftwFloat = fftwFloat.override {
+      inherit mpi;
+      enableMpi = mpiSupport;
+    };
+    casacore = casacore.override {
+      inherit mpi mpiSupport;
+    };
+  };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "casacpp";
+  version = "6.7.5.18";
+
+  src = fetchgit {
+    url = "https://open-bitbucket.nrao.edu/scm/casa/casa6.git";
+    rev = "refs/tags/${finalAttrs.version}";
+    hash = "sha256-75oIlaNAyu70KWSjz38LoYAvV7RJgzH/X9uBnGpriF4=";
+    fetchSubmodules = false;
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/casatools/src/code";
+
+  patches = [
+    # Fix the generated .pc file: set Requires from a variable instead of
+    # leaving it empty, and remove hardcoded absolute cmake build paths from
+    # Cflags (which would embed /nix/store paths from the build environment).
+    ./casacpp-pkgconfig.patch
+  ];
+
+  postPatch = ''
+    sed -i '/execute_process(COMMAND/,/OUTPUT_VARIABLE CASACPP_VERSION)/c\set(CASACPP_VERSION "${finalAttrs.version}")' CMakeLists.txt
+    sed -i 's/string(REGEX MATCH.*CASACPP_VERSION)//' CMakeLists.txt
+    substituteInPlace CMakeLists.txt \
+      --replace-fail \
+        'find_package(gRPC QUIET)' \
+        'set(gRPC_FOUND 0)'
+  '';
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    flex
+    bison
+    gfortran
+    grpc # for grpc_cpp_plugin
+  ]
+  ++ lib.optional mpiSupport mpi;
+
+  buildInputs = [
+    libxslt
+    sqlite
+    openssl
+  ];
+
+  propagatedBuildInputs = [
+    casacppPackages.casacore
+    protobuf
+    grpc
+    casacppPackages.fftw
+    casacppPackages.fftwFloat
+    libsakura
+    gsl
+    libxml2
+  ];
+
+  cmakeFlags = lib.optionals stdenv.hostPlatform.isDarwin [
+    (lib.cmakeFeature "CMAKE_CXX_FLAGS" "-ffp-contract=off")
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = writeShellScript "update-casacpp" ''
+    version=$(${lib.getExe curl} -s https://pypi.org/pypi/casatasks/json | ${lib.getExe gnugrep} -oP '"version"\s*:\s*"\K[^"]+' | head -1)
+    ${lib.getExe' common-updater-scripts "update-source-version"} casacpp "$version"
+  '';
+
+  meta = {
+    description = "C++ core libraries for radio interferometry data reduction";
+    homepage = "https://casa.nrao.edu/";
+    license = lib.licenses.gpl2Only;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ kiranshila ];
+  };
+})
