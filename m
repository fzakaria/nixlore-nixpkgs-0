From: "Markus Kowalewski" <markus.kowalewski@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/34] hdf5_2: init at 2.1.1
Date: Sun, 05 Apr 2026 00:29:16 +0000
Message-ID: <506802.patch.576520e27650@nixpkgs.nixlore.dev>
In-Reply-To: <506802@nixpkgs.nixlore.dev>
References: <506802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506802/commits/576520e27650c5efc2e8660ab93d2305fc3acb14
X-GitHub-Login: qbisi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hd/hdf5_2/package.nix | 157 +++++++++++++++++++++++++++++
 1 file changed, 157 insertions(+)
 create mode 100644 pkgs/by-name/hd/hdf5_2/package.nix

diff --git a/pkgs/by-name/hd/hdf5_2/package.nix b/pkgs/by-name/hd/hdf5_2/package.nix
new file mode 100644
index 000000000000..c0ca579a944d
--- /dev/null
+++ b/pkgs/by-name/hd/hdf5_2/package.nix
@@ -0,0 +1,157 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  removeReferencesTo,
+  cppSupport ? true,
+  fortranSupport ? false,
+  gfortran,
+  zlibSupport ? true,
+  zlib,
+  szipSupport ? false,
+  szip,
+  libaec,
+  mpiSupport ? false,
+  mpi,
+  enableShared ? !stdenv.hostPlatform.isStatic,
+  enableStatic ? stdenv.hostPlatform.isStatic,
+  javaSupport ? false,
+  jdk,
+  threadsafe ? false,
+  apiVersion ? null,
+}:
+
+# cpp and mpi options are mutually exclusive
+# "-DALLOW_UNSUPPORTED=ON" could be used to force the build.
+assert !cppSupport || !mpiSupport;
+
+# See https://github.com/HDFGroup/hdf5/blob/develop/CMakeLists.txt
+# for valid versions
+assert lib.elem apiVersion [
+  "v16"
+  "v18"
+  "v110"
+  "v112"
+  "v114"
+  "v200"
+  null
+];
+
+let
+  inherit (lib) optional optionals;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.1.1";
+  pname =
+    "hdf5"
+    + lib.optionalString cppSupport "-cpp"
+    + lib.optionalString fortranSupport "-fortran"
+    + lib.optionalString mpiSupport "-mpi"
+    + lib.optionalString threadsafe "-threadsafe";
+
+  src = fetchFromGitHub {
+    owner = "HDFGroup";
+    repo = "hdf5";
+    rev = "${finalAttrs.version}";
+    hash = "sha256-vhsBjOQgzvz6+RbPrR6rRFBXFGkWJNCFjdzWFbu1/ik=";
+  };
+
+  passthru = {
+    inherit
+      cppSupport
+      fortranSupport
+      gfortran
+      zlibSupport
+      zlib
+      szipSupport
+      szip
+      mpiSupport
+      mpi
+      ;
+  };
+
+  outputs = [
+    "out"
+    "dev"
+    "bin"
+  ];
+
+  nativeBuildInputs = [
+    removeReferencesTo
+    cmake
+  ]
+  ++ optional fortranSupport gfortran;
+
+  buildInputs =
+    optional fortranSupport gfortran
+    ++ optionals szipSupport [
+      szip
+      libaec
+    ]
+    ++ optional javaSupport jdk;
+
+  propagatedBuildInputs = optional zlibSupport zlib ++ optional mpiSupport mpi;
+
+  cmakeFlags = [
+    "-DHDF5_INSTALL_CMAKE_DIR=${placeholder "dev"}/lib/cmake"
+    "-DBUILD_STATIC_LIBS=${lib.boolToString enableStatic}"
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin "-DHDF5_BUILD_WITH_INSTALL_NAME=ON"
+  ++ lib.optional cppSupport "-DHDF5_BUILD_CPP_LIB=ON"
+  ++ lib.optional fortranSupport "-DHDF5_ENABLE_FORTRAN=ON"
+  ++ lib.optional szipSupport "-DHDF5_ENABLE_SZIP_SUPPORT=ON"
+  ++ lib.optional zlibSupport "-DHDF5_ENABLE_ZLIB_SUPPORT=ON"
+  ++ lib.optionals mpiSupport [ "-DHDF5_ENABLE_PARALLEL=ON" ]
+  ++ lib.optional enableShared "-DBUILD_SHARED_LIBS=ON"
+  ++ lib.optional javaSupport "-DHDF5_BUILD_JAVA=ON"
+  ++ lib.optional (apiVersion != null) "-DDEFAULT_API_VERSION=${apiVersion}"
+  ++ lib.optionals threadsafe [
+    "-DHDF5_ENABLE_THREADSAFE:BOOL=ON"
+    "-DHDF5_BUILD_HL_LIB=OFF"
+  ]
+  # broken in nixpkgs since around 1.14.3 -> 1.14.4.3
+  # https://github.com/HDFGroup/hdf5/issues/4208#issuecomment-2098698567
+  ++ lib.optional (
+    stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isx86_64
+  ) "-DHDF5_ENABLE_NONSTANDARD_FEATURE_FLOAT16=OFF";
+
+  postInstall = ''
+    find "$out" -type f -exec remove-references-to -t ${stdenv.cc} '{}' +
+    moveToOutput 'bin/' "''${!outputBin}"
+    moveToOutput 'bin/h5cc' "''${!outputDev}"
+    moveToOutput 'bin/h5c++' "''${!outputDev}"
+    moveToOutput 'bin/h5fc' "''${!outputDev}"
+    moveToOutput 'bin/h5pcc' "''${!outputDev}"
+    moveToOutput 'bin/h5hlcc' "''${!outputDev}"
+    moveToOutput 'bin/h5hlc++' "''${!outputDev}"
+  ''
+  +
+    lib.optionalString enableShared
+      # The shared build creates binaries with -shared suffixes,
+      # so we remove these suffixes.
+      ''
+        pushd ''${!outputBin}/bin
+        for file in *-shared; do
+          mv "$file" "''${file%%-shared}"
+        done
+        popd
+      '';
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Data model, library, and file format for storing and managing data";
+    longDescription = ''
+      HDF5 supports an unlimited variety of datatypes, and is designed for flexible and efficient
+      I/O and for high volume and complex data. HDF5 is portable and is extensible, allowing
+      applications to evolve in their use of HDF5. The HDF5 Technology suite includes tools and
+      applications for managing, manipulating, viewing, and analyzing data in the HDF5 format.
+    '';
+    license = lib.licenses.bsd3; # Lawrence Berkeley National Labs BSD 3-Clause variant
+    maintainers = [ lib.maintainers.markuskowa ];
+    homepage = "https://www.hdfgroup.org/HDF5/";
+    platforms = lib.platforms.unix;
+  };
+})
