From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] zlib: build with cmake
Date: Fri, 04 Dec 2026 17:51:32 +0000
Message-ID: <597588.patch.949346ac99b3@nixpkgs.nixlore.dev>
In-Reply-To: <597588@nixpkgs.nixlore.dev>
References: <597588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597588/commits/949346ac99b32928d32315c7e52431789630d71e
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/zl/zlib/mingw-shared.patch       |  13 --
 pkgs/by-name/zl/zlib/package.nix              | 129 ++++--------------
 .../zlib/set-cmake-prefix-path-in-tests.patch |  12 ++
 pkgs/top-level/all-packages.nix               |  13 +-
 4 files changed, 47 insertions(+), 120 deletions(-)
 delete mode 100644 pkgs/by-name/zl/zlib/mingw-shared.patch
 create mode 100644 pkgs/by-name/zl/zlib/set-cmake-prefix-path-in-tests.patch

diff --git a/pkgs/by-name/zl/zlib/mingw-shared.patch b/pkgs/by-name/zl/zlib/mingw-shared.patch
deleted file mode 100644
index 9f08476a3a26..000000000000
--- a/pkgs/by-name/zl/zlib/mingw-shared.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/configure b/configure
-index c55098a..07f7c08 100755
---- a/configure
-+++ b/configure
-@@ -243,6 +243,8 @@ if test "$gcc" -eq 1 && ($cc -c $test.c) >> configure.log 2>&1; then
-         echo "If this doesn't work for you, try win32/Makefile.gcc." | tee -a configure.log
-         LDSHARED=${LDSHARED-"$cc -shared"}
-         LDSHAREDLIBC=""
-+        shared_ext='.dll'
-+        SHAREDLIB='libz.dll'
-         EXE='.exe' ;;
-   QNX*) # This is for QNX6. I suppose that the QNX rule below is for QNX2,QNX4
-         # (alain.bonnefoy@icbt.com)
diff --git a/pkgs/by-name/zl/zlib/package.nix b/pkgs/by-name/zl/zlib/package.nix
index afc87f6aabf6..4dd0999b1558 100644
--- a/pkgs/by-name/zl/zlib/package.nix
+++ b/pkgs/by-name/zl/zlib/package.nix
@@ -2,23 +2,8 @@
   lib,
   stdenv,
   fetchurl,
+  cmakeMinimal,
   shared ? !stdenv.hostPlatform.isStatic,
-  # zlib's hand-written `./configure` script is a bit buggy, and it always
-  # builds the static library. The `--enable-shared` argument (alias to
-  # `--shared`) makes it build the shared library too. The `--static` argument
-  # is particularly confusing - if used after `--shared` it disables the build
-  # of the shared library. See also:
-  #
-  # - https://github.com/madler/zlib/pull/394
-  #
-  # Since --static is aliased to --disable-shared, we use this flag in the
-  # `configureFlags` below, along with a few more relevant arguments to
-  # `stdenv.mkDerivation`.
-  #
-  # We avoid the closure size penalty of this buggy upstream behavior by using
-  # a dedicated output for the static library, which is fortuenatly also
-  # supported by the `--libdir` argument to `./configure`.
-  splitStaticOutput ? shared && !(stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin),
   testers,
   minizip,
 }:
@@ -37,111 +22,43 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-At0Vl4NnenScBK290CtVuKK8x+BU9Rt2tUkZmpFq1YQ=";
   };
 
-  patches = [
-    # https://github.com/madler/zlib/pull/1296
-    ./mingw-shared.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace-fail '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
-      --replace-fail 'AR="libtool"' 'AR="${stdenv.cc.targetPrefix}ar"' \
-      --replace-fail 'ARFLAGS="-o"' 'ARFLAGS="-r"'
-    substituteInPlace win32/zlib.def \
-      --replace-fail 'gzopen_w' ""
-    substituteInPlace zlib.pc.in \
-      --replace-fail 'Libs: -L''${libdir} -L''${sharedlibdir} -lz' 'Libs: -L''${${lib.optionalString shared "shared"}libdir} -lz'
-  '';
+  patches = [ ./set-cmake-prefix-path-in-tests.patch ];
 
-  strictDeps = true;
   outputs = [
     "out"
     "dev"
-  ]
-  ++ lib.optional splitStaticOutput "static";
-  setOutputFlags = false;
-  outputDoc = "dev"; # single tiny man3 page
+    "doc"
+  ];
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    export CHOST=${stdenv.hostPlatform.config}
-  '';
+  strictDeps = true;
+  nativeBuildInputs = [ cmakeMinimal ];
 
-  configureFlags = [
-    "--includedir=${placeholder "dev"}/include"
-    "--sharedlibdir=${placeholder "out"}/${if stdenv.hostPlatform.isWindows then "bin" else "lib"}"
-    "--libdir=${placeholder (if splitStaticOutput then "static" else "out")}/lib"
-    # See comment near splitStaticOutput argument
-    (lib.enableFeature shared "shared")
+  cmakeFlags = [
+    (lib.cmakeBool "ZLIB_BUILD_SHARED" shared)
+    (lib.cmakeBool "ZLIB_BUILD_STATIC" (!shared))
+    (lib.cmakeBool "ZLIB_BUILD_TESTING" finalAttrs.finalPackage.doCheck)
   ];
-  dontDisableStatic = true;
-  dontAddStaticConfigureFlags = true;
-
-  # Note we don't need to set `dontDisableStatic`, because static-disabling
-  # works by grepping for `enable-static` in the `./configure` script
-  # (see `pkgs/stdenv/generic/setup.sh`), and zlib's handwritten one does
-  # not have such.
-  # It wouldn't hurt setting `dontDisableStatic = static && !splitStaticOutput`
-  # here (in case zlib ever switches to autoconf in the future),
-  # but we don't do it simply to avoid mass rebuilds.
 
-  postInstall =
-    # jww (2015-01-06): Sometimes this library install as a .so, even on
-    # Darwin; others time it installs as a .dylib.  I haven't yet figured out
-    # what causes this difference.
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      for file in $out/lib/*.so* $out/lib/*.dylib* ; do
-        ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
-      done
-    '';
+  doCheck = true;
 
   env =
     lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
-      # As zlib takes part in the stdenv building, we don't want references
+      # As zlib takes part in stdenv building, we don't want references
       # to the bootstrap-tools libgcc (as uses to happen on arm/mips)
-      NIX_CFLAGS_COMPILE = toString (
-        [ "-static-libgcc" ] ++ lib.optional stdenv.hostPlatform.isCygwin "-DHAVE_UNISTD_H"
-      );
+      NIX_CFLAGS_COMPILE = "-static-libgcc";
     }
-    //
-      lib.optionalAttrs
-        (
-          stdenv.cc.bintools.isLLVM
-          && lib.versionAtLeast stdenv.cc.bintools.version "17"
-          && !stdenv.hostPlatform.isMinGW
-        )
-        {
-          # https://reviews.llvm.org/D135402
-          # Without this flag configure decides that it cannot build shared libraries and does not make a libz.so
-          NIX_LDFLAGS = "--undefined-version";
-        };
-
-  # We don't strip on static cross-compilation because of reports that native
-  # stripping corrupted the target library; see commit 12e960f5 for the report.
-  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
-  configurePlatforms = [ ];
-
-  installFlags = lib.optionals (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin) [
-    "BINARY_PATH=$(out)/bin"
-    "INCLUDE_PATH=$(dev)/include"
-    "LIBRARY_PATH=$(out)/lib"
-  ];
-
-  enableParallelBuilding = true;
-  doCheck = true;
-
-  makeFlags = [
-    "PREFIX=${stdenv.cc.targetPrefix}"
-    "pkgconfigdir=${placeholder "dev"}/share/pkgconfig"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isCygwin [
-    "SHAREDLIB=cygz.dll"
-    "IMPLIB=libz.dll.a"
-  ];
+    // lib.optionalAttrs (stdenv.cc.bintools.isLLVM && !stdenv.hostPlatform.isMinGW) {
+      # https://reviews.llvm.org/D135402
+      # Without this flag configure decides that it cannot build shared libraries and does not make a libz.so
+      NIX_LDFLAGS = "--undefined-version";
+    };
 
   passthru.tests = {
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-    # uses `zlib` derivation:
-    inherit minizip;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
+    inherit minizip; # `inherit`s from zlib
   };
 
   __structuredAttrs = true;
diff --git a/pkgs/by-name/zl/zlib/set-cmake-prefix-path-in-tests.patch b/pkgs/by-name/zl/zlib/set-cmake-prefix-path-in-tests.patch
new file mode 100644
index 000000000000..1a6cb56aa8ce
--- /dev/null
+++ b/pkgs/by-name/zl/zlib/set-cmake-prefix-path-in-tests.patch
@@ -0,0 +1,12 @@
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index fc9944858a..2cc22c1a50 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -179,6 +179,7 @@ add_test(
+         -DCMAKE_C_FLAGS=${CMAKE_C_FLAGS}
+         "-DCMAKE_OSX_ARCHITECTURES=${CMAKE_OSX_ARCHITECTURES}"
+         "-DCMAKE_OSX_DEPLOYMENT_TARGET=${CMAKE_OSX_DEPLOYMENT_TARGET}"
++        -DCMAKE_PREFIX_PATH=${CMAKE_INSTALL_PREFIX}
+         -DCMAKE_INSTALL_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/test_install
+         $<$<VERSION_GREATER_EQUAL:${CMAKE_VERSION},3.24>:--fresh>
+         -G "${CMAKE_GENERATOR}"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 55f8666a5ce6..158b3e0cf315 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -563,7 +563,18 @@ with pkgs;
         curl = buildPackages.curlMinimal.override (old: rec {
           # break dependency cycles
           fetchurl = stdenv.fetchurlBoot;
-          zlib = buildPackages.zlib.override { fetchurl = stdenv.fetchurlBoot; };
+          zlib = buildPackages.zlib.override {
+            fetchurl = stdenv.fetchurlBoot;
+            cmakeMinimal = buildPackages.cmakeMinimal.override {
+              inherit pkg-config;
+              fetchurl = stdenv.fetchurlBoot;
+              darwin = buildPackages.darwin.overrideScope (
+                _: prev: {
+                  DarwinTools = prev.DarwinTools.override { fetchurl = stdenv.fetchurlBoot; };
+                }
+              );
+            };
+          };
           pkg-config = buildPackages.pkg-config.override (old: {
             pkg-config = old.pkg-config.override {
               fetchurl = stdenv.fetchurlBoot;
