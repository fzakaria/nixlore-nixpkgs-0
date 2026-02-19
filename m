From: "Marcin Serwin" <marcin@serwin.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] WIP: zlib: switch to CMake
Date: Thu, 19 Feb 2026 18:05:31 +0000
Message-ID: <492194.patch.dccd226a0b3d@nixpkgs.nixlore.dev>
In-Reply-To: <492194@nixpkgs.nixlore.dev>
References: <492194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492194/commits/dccd226a0b3d1792cf3f7bfad90d29f694a3124e
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Marcin Serwin <marcin@serwin.dev>
---
 ...-coverage-tests-if-gcov-is-not-found.patch |  64 +++++++++
 ...x-pkg-config-file-generated-by-CMake.patch | 104 +++++++++++++++
 pkgs/development/libraries/zlib/default.nix   | 125 +++---------------
 .../zlib/specify-cmake-prefix-in-tests.patch  |  36 +++++
 4 files changed, 224 insertions(+), 105 deletions(-)
 create mode 100644 pkgs/development/libraries/zlib/0001-Don-t-add-coverage-tests-if-gcov-is-not-found.patch
 create mode 100644 pkgs/development/libraries/zlib/0001-Fix-pkg-config-file-generated-by-CMake.patch
 create mode 100644 pkgs/development/libraries/zlib/specify-cmake-prefix-in-tests.patch

diff --git a/pkgs/development/libraries/zlib/0001-Don-t-add-coverage-tests-if-gcov-is-not-found.patch b/pkgs/development/libraries/zlib/0001-Don-t-add-coverage-tests-if-gcov-is-not-found.patch
new file mode 100644
index 000000000000..66c62ce04393
--- /dev/null
+++ b/pkgs/development/libraries/zlib/0001-Don-t-add-coverage-tests-if-gcov-is-not-found.patch
@@ -0,0 +1,64 @@
+From dfd8f7a0b8274c35ab1af875f43e55798556632d Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Wed, 18 Feb 2026 18:57:07 +0100
+Subject: [PATCH] Don't add coverage tests if gcov is not found
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ test/CMakeLists.txt | 40 +++++++++++++++++++++-------------------
+ 1 file changed, 21 insertions(+), 19 deletions(-)
+
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index 61da30d..b2b6b07 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -92,25 +92,27 @@ if(ZLIB_BUILD_STATIC)
+             set(llvm_option "gcov")
+         endif(${CMAKE_C_COMPILER_ID} STREQUAL "Clang")
+ 
+-        add_executable(infcover infcover.c)
+-        target_link_libraries(infcover ZLIB::ZLIBSTATIC)
+-        target_compile_options(infcover PRIVATE -coverage)
+-        target_link_options(infcover PRIVATE -coverage)
+-        target_compile_definitions(
+-            infcover PRIVATE $<$<BOOL:${HAVE___ATTR__VIS_HIDDEN}>:HAVE_HIDDEN>)
+-        add_test(NAME zlib_coverage COMMAND infcover)
+-        set(INFCOVER_DIR ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/infcover.dir)
+-        add_test(
+-            NAME zlib_coverage-summary
+-            COMMAND
+-                ${GCOV_EXECUTABLE} ${llvm_option}
+-                ${CMAKE_CURRENT_SOURCE_DIR}/infcover.c -o
+-                ${INFCOVER_DIR}/infcover.c.gcda)
+-        set_tests_properties(zlib_coverage-summary PROPERTIES DEPENDS
+-                                                              zlib-coverage)
+-        set(CMAKE_C_FLAGS
+-            ${CFLAGS_OLD}
+-            CACHE STRING "" FORCE)
++        if (GCOV_EXECUTABLE)
++            add_executable(infcover infcover.c)
++            target_link_libraries(infcover ZLIB::ZLIBSTATIC)
++            target_compile_options(infcover PRIVATE -coverage)
++            target_link_options(infcover PRIVATE -coverage)
++            target_compile_definitions(
++                infcover PRIVATE $<$<BOOL:${HAVE___ATTR__VIS_HIDDEN}>:HAVE_HIDDEN>)
++            add_test(NAME zlib_coverage COMMAND infcover)
++            set(INFCOVER_DIR ${CMAKE_CURRENT_BINARY_DIR}/CMakeFiles/infcover.dir)
++            add_test(
++                NAME zlib_coverage-summary
++                COMMAND
++                    ${GCOV_EXECUTABLE} ${llvm_option}
++                    ${CMAKE_CURRENT_SOURCE_DIR}/infcover.c -o
++                    ${INFCOVER_DIR}/infcover.c.gcda)
++            set_tests_properties(zlib_coverage-summary PROPERTIES DEPENDS
++                                                                  zlib-coverage)
++            set(CMAKE_C_FLAGS
++                ${CFLAGS_OLD}
++                CACHE STRING "" FORCE)
++        endif(GCOV_EXECUTABLE)
+     endif(${CMAKE_C_COMPILER_ID} STREQUAL "GNU" OR ${CMAKE_C_COMPILER_ID}
+                                                    STREQUAL "Clang")
+ 
+-- 
+2.52.0
+
diff --git a/pkgs/development/libraries/zlib/0001-Fix-pkg-config-file-generated-by-CMake.patch b/pkgs/development/libraries/zlib/0001-Fix-pkg-config-file-generated-by-CMake.patch
new file mode 100644
index 000000000000..27b4e4b1816e
--- /dev/null
+++ b/pkgs/development/libraries/zlib/0001-Fix-pkg-config-file-generated-by-CMake.patch
@@ -0,0 +1,104 @@
+From 13092ab4cf9ddfa46352796904d7c187071c7ca1 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Wed, 18 Feb 2026 18:07:07 +0100
+Subject: [PATCH 1/3] Define exec_prefix to be the same as prefix in pc file
+
+This makes it easier to relocate the package since only one variable
+needs to be overriden.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ zlib.pc.cmakein | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/zlib.pc.cmakein b/zlib.pc.cmakein
+index a392727c5..699a33424 100644
+--- a/zlib.pc.cmakein
++++ b/zlib.pc.cmakein
+@@ -1,5 +1,5 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+-exec_prefix=@CMAKE_INSTALL_PREFIX@
++exec_prefix=${prefix}
+ libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+ sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+ includedir=${exec_prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+
+From ca541a9863f3793acbe11de0466cfc568a313987 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Wed, 18 Feb 2026 18:08:39 +0100
+Subject: [PATCH 2/3] Use prefix for includedir in pc file
+
+The exec_prefix is meant for machine-specific files and headers are
+machine-independent.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ zlib.pc.cmakein | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/zlib.pc.cmakein b/zlib.pc.cmakein
+index 699a33424..6f1947316 100644
+--- a/zlib.pc.cmakein
++++ b/zlib.pc.cmakein
+@@ -2,7 +2,7 @@ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+ libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+ sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${exec_prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
+ 
+ Name: zlib
+ Description: zlib compression library
+
+From 7c20e37b41f1267bd2d07648acf71c4d5a464289 Mon Sep 17 00:00:00 2001
+From: Marcin Serwin <marcin@serwin.dev>
+Date: Wed, 18 Feb 2026 18:20:57 +0100
+Subject: [PATCH 3/3] Emit correct pc file variables when install dirs are
+ absolute
+
+The CMAKE_INSTALL_*DIR variables can be absolute and in this case they
+should not be appended to the prefix.
+
+Signed-off-by: Marcin Serwin <marcin@serwin.dev>
+---
+ CMakeLists.txt  | 10 ++++++++++
+ zlib.pc.cmakein |  6 +++---
+ 2 files changed, 13 insertions(+), 3 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index e103c409a..6ef5e1440 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -112,6 +112,16 @@ check_c_source_compiles(
+ 
+ unset(CMAKE_COMPILE_FLAGS)
+ set(ZLIB_PC ${zlib_BINARY_DIR}/zlib.pc)
++if(IS_ABSOLUTE "${CMAKE_INSTALL_INCLUDEDIR}")
++    set(pc_includedir "${CMAKE_INSTALL_INCLUDEDIR}")
++else()
++    set(pc_includedir "\${prefix}/${CMAKE_INSTALL_INCLUDEDIR}")
++endif()
++if(IS_ABSOLUTE "${CMAKE_INSTALL_LIBDIR}")
++    set(pc_libdir "${CMAKE_INSTALL_LIBDIR}")
++else()
++    set(pc_libdir "\${exec_prefix}/${CMAKE_INSTALL_LIBDIR}")
++endif()
+ configure_file(${zlib_SOURCE_DIR}/zlib.pc.cmakein ${ZLIB_PC} @ONLY)
+ configure_file(${zlib_BINARY_DIR}/zconf.h.cmakein ${zlib_BINARY_DIR}/zconf.h)
+ 
+diff --git a/zlib.pc.cmakein b/zlib.pc.cmakein
+index 6f1947316..c8edaf65d 100644
+--- a/zlib.pc.cmakein
++++ b/zlib.pc.cmakein
+@@ -1,8 +1,8 @@
+ prefix=@CMAKE_INSTALL_PREFIX@
+ exec_prefix=${prefix}
+-libdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-sharedlibdir=${exec_prefix}/@CMAKE_INSTALL_LIBDIR@
+-includedir=${prefix}/@CMAKE_INSTALL_INCLUDEDIR@
++libdir=@pc_libdir@
++sharedlibdir=${libdir}
++includedir=@pc_includedir@
+ 
+ Name: zlib
+ Description: zlib compression library
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 28a45600a66b..012eab518606 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -3,25 +3,14 @@
   stdenv,
   fetchurl,
   shared ? !stdenv.hostPlatform.isStatic,
-  static ? true,
-  # If true, a separate .static output is created and the .a is moved there.
-  # If false, and if `{ static = true; }`, the .a stays in the main output.
-  splitStaticOutput ? shared && static && !stdenv.hostPlatform.isWindows,
   testers,
   minizip,
+  cmakeMinimal,
 }:
-
-# Without either the build will actually still succeed because the build
-# system makes an arbitrary choice, but we shouldn't be so indecisive.
-assert shared || static;
-
 # Note: this package is used for bootstrapping fetchurl, and thus
 # cannot use fetchpatch! All mutable patches (generated by GitHub or
 # cgit) that are needed here should be included directly in Nixpkgs as
 # files.
-
-assert splitStaticOutput -> static;
-
 stdenv.mkDerivation (finalAttrs: {
   pname = "zlib";
   version = "1.3.2";
@@ -40,79 +29,32 @@ stdenv.mkDerivation (finalAttrs: {
       hash = "sha256-uzKaCizQJ00FUZ1hxmfAYuBpkNcuEl7i36jeZPARnRY=";
     };
 
-  postPatch =
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      substituteInPlace configure \
-        --replace '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
-        --replace 'AR="libtool"' 'AR="${stdenv.cc.targetPrefix}ar"' \
-        --replace 'ARFLAGS="-o"' 'ARFLAGS="-r"'
-    ''
-    + lib.optionalString stdenv.hostPlatform.isCygwin ''
-      substituteInPlace win32/zlib.def \
-        --replace-fail 'gzopen_w' ""
-    '';
-
   strictDeps = true;
   outputs = [
     "out"
     "dev"
-  ]
-  ++ lib.optional splitStaticOutput "static";
-  setOutputFlags = false;
-  outputDoc = "dev"; # single tiny man3 page
+    "man"
+  ] ++ lib.optional (!stdenv.hostPlatform.isWindows) "static";
+  nativeBuildInputs = [ cmakeMinimal ];
+  patches = [
+    # https://github.com/madler/zlib/pull/1172
+    ./0001-Fix-pkg-config-file-generated-by-CMake.patch
+    # https://github.com/madler/zlib/pull/1174
+    ./0001-Don-t-add-coverage-tests-if-gcov-is-not-found.patch
+    # TODO: explain
+    ./specify-cmake-prefix-in-tests.patch
+  ];
 
-  dontConfigure = (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin);
+  cmakeFlags = [
+    (lib.cmakeBool "ZLIB_BUILD_STATIC" (true))
+    (lib.cmakeBool "ZLIB_BUILD_SHARED" shared)
+  ];
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    export CHOST=${stdenv.hostPlatform.config}
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isWindows) ''
+    mkdir -p $static/lib
+    mv $out/lib/libz.a $static/lib
   '';
 
-  configureFlags = [
-    "--includedir=${placeholder "dev"}/include"
-    "--sharedlibdir=${placeholder "out"}/lib"
-    "--libdir=${placeholder (if splitStaticOutput then "static" else "out")}/lib"
-  ]
-  # For zlib's ./configure (as of version 1.2.11), the order
-  # of --static/--shared flags matters!
-  # `--shared --static` builds only static libs, while
-  # `--static --shared` builds both.
-  # So we use the latter order to be able to build both.
-  # Also, giving just `--shared` builds both,
-  # giving just `--static` builds only static,
-  # and giving nothing builds both.
-  # So we have 3 possible ways to build both:
-  # `--static --shared`, `--shared` and giving nothing.
-  # Of these, we choose `--static --shared`, for clarity and simpler
-  # conditions.
-  ++ lib.optional static "--static"
-  ++ lib.optional shared "--shared";
-  # We do the right thing manually, above, so don't need these.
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
-
-  postInstall =
-    # jww (2015-01-06): Sometimes this library install as a .so, even on
-    # Darwin; others time it installs as a .dylib.  I haven't yet figured out
-    # what causes this difference.
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      for file in $out/lib/*.so* $out/lib/*.dylib* ; do
-        ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
-      done
-    ''
-    # Non-typical naming confuses libtool which then refuses to use zlib's DLL
-    # in some cases, e.g. when compiling libpng.
-    + lib.optionalString (stdenv.hostPlatform.isMinGW && shared) ''
-      ln -s zlib1.dll $out/bin/libz.dll
-    '';
-
   env =
     lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
       # As zlib takes part in the stdenv building, we don't want references
@@ -130,36 +72,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   # We don't strip on static cross-compilation because of reports that native
   # stripping corrupted the target library; see commit 12e960f5 for the report.
-  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform && static;
-  configurePlatforms = [ ];
-
-  installFlags = lib.optionals (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin) [
-    "BINARY_PATH=$(out)/bin"
-    "INCLUDE_PATH=$(dev)/include"
-    "LIBRARY_PATH=$(out)/lib"
-  ];
-
-  enableParallelBuilding = true;
+  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
   doCheck = true;
 
-  makeFlags = [
-    "PREFIX=${stdenv.cc.targetPrefix}"
-    "pkgconfigdir=${placeholder "dev"}/share/pkgconfig"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin) [
-    "-f"
-    "win32/Makefile.gcc"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isCygwin [
-    "SHAREDLIB=cygz.dll"
-    "IMPLIB=libz.dll.a"
-  ]
-  ++ lib.optionals shared [
-    # Note that as of writing (zlib 1.2.11), this flag only has an effect
-    # for Windows as it is specific to `win32/Makefile.gcc`.
-    "SHARED_MODE=1"
-  ];
-
   passthru.tests = {
     pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
     # uses `zlib` derivation:
diff --git a/pkgs/development/libraries/zlib/specify-cmake-prefix-in-tests.patch b/pkgs/development/libraries/zlib/specify-cmake-prefix-in-tests.patch
new file mode 100644
index 000000000000..e8ad10900efd
--- /dev/null
+++ b/pkgs/development/libraries/zlib/specify-cmake-prefix-in-tests.patch
@@ -0,0 +1,36 @@
+diff --git a/test/CMakeLists.txt b/test/CMakeLists.txt
+index 61da30d..73c972d 100644
+--- a/test/CMakeLists.txt
++++ b/test/CMakeLists.txt
+@@ -176,6 +176,7 @@ add_test(
+         -B${CMAKE_CURRENT_BINARY_DIR}/findpackage_test_build
+         -DCMAKE_BUILD_TYPE=$<CONFIG> -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER}
+         -DCMAKE_C_FLAGS=${CMAKE_C_FLAGS}
++        -DCMAKE_PREFIX_PATH=${CMAKE_INSTALL_PREFIX}
+         -DCMAKE_INSTALL_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/test_install --fresh
+         -G "${CMAKE_GENERATOR}" -S${CMAKE_CURRENT_BINARY_DIR}/findpackage_test)
+ 
+@@ -211,6 +212,7 @@ add_test(
+         -B${CMAKE_CURRENT_BINARY_DIR}/findpackage_no_components_test_build
+         -DCMAKE_BUILD_TYPE=$<CONFIG> -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER}
+         -DCMAKE_C_FLAGS=${CMAKE_C_FLAGS}
++        -DCMAKE_PREFIX_PATH=${CMAKE_INSTALL_PREFIX}
+         -DCMAKE_INSTALL_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/test_install --fresh
+         -G "${CMAKE_GENERATOR}"
+         -S${CMAKE_CURRENT_BINARY_DIR}/findpackage_no_components_test)
+@@ -254,6 +256,7 @@ add_test(
+         -B${CMAKE_CURRENT_BINARY_DIR}/add_subdirectory_test_build
+         -DCMAKE_BUILD_TYPE=$<CONFIG> -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER}
+         -DCMAKE_C_FLAGS=${CMAKE_C_FLAGS}
++        -DCMAKE_PREFIX_PATH=${CMAKE_INSTALL_PREFIX}
+         -DCMAKE_INSTALL_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/test_install --fresh
+         -G "${CMAKE_GENERATOR}" -S${CMAKE_CURRENT_BINARY_DIR}/findpackage_test)
+ 
+@@ -289,6 +292,7 @@ add_test(
+         -B${CMAKE_CURRENT_BINARY_DIR}/add_subdirectory_exclude_test_build
+         -DCMAKE_BUILD_TYPE=$<CONFIG> -DCMAKE_C_COMPILER=${CMAKE_C_COMPILER}
+         -DCMAKE_C_FLAGS=${CMAKE_C_FLAGS}
++        -DCMAKE_PREFIX_PATH=${CMAKE_INSTALL_PREFIX}
+         -DCMAKE_INSTALL_PREFIX=${CMAKE_CURRENT_BINARY_DIR}/test_install --fresh
+         -G "${CMAKE_GENERATOR}" -S${CMAKE_CURRENT_BINARY_DIR}/findpackage_test)
+ 
