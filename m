From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 021/100] swiftPackages_ng.swift-foundation: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:42 +0000
Message-ID: <557896.patch.4bfeb0192b57@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/4bfeb0192b57744a47195789687a84169bf4b0a1
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftFoundationConfig.cmake         |  23 ++++
 .../by-name/sw/swift-foundation/package.nix   | 124 ++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       |  40 ++++++
 .../0002-Devendor-SwiftFoundationICU.patch    |  48 +++++++
 .../compilers/swift_ng/sources-6.2.json       |   3 +
 5 files changed, 238 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0001-gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0002-Devendor-SwiftFoundationICU.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
new file mode 100644
index 000000000000..e7c671a2c516
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/files/SwiftFoundationConfig.cmake
@@ -0,0 +1,23 @@
+if (NOT TARGET SwiftCollections::_RopeModule)
+    find_package(SwiftCollections)
+endif()
+
+add_library(FoundationEssentials @buildType@ IMPORTED)
+set_target_properties(FoundationEssentials PROPERTIES
+        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationEssentials${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift;@dev@/lib/swift/@swiftPlatform@"
+)
+
+if (NOT TARGET _FoundationICU)
+    find_package(_FoundationICU)
+endif()
+
+add_library(FoundationInternationalization @buildType@ IMPORTED)
+set_target_properties(FoundationInternationalization PROPERTIES
+        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}FoundationInternationalization${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/@swiftPlatform@"
+)
+
+target_link_libraries(FoundationEssentials INTERFACE
+        _FoundationICU
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/package.nix
new file mode 100644
index 000000000000..2dff1dbf304b
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/package.nix
@@ -0,0 +1,124 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  ninja,
+  stdenv,
+  swift-collections,
+  swift-foundation-icu,
+  swift-minimal,
+  swift-syntax,
+  swift_release,
+  swift_sources,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-foundation";
+  version = swift_release;
+
+  outputs = [ "out" ] ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [ "dev" ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-foundation";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-foundation) hash;
+  };
+
+  patches = [
+    ./patches/0001-gnu-install-dirs.patch
+    ./patches/0002-Devendor-SwiftFoundationICU.patch
+  ];
+
+  postPatch = ''
+    # Build FoundationMacros as a dylib instead of as an executable.
+    substituteInPlace Sources/FoundationEssentials/CMakeLists.txt \
+      --replace-fail 'set(FoundationMacros_BuildLocalExecutable YES)' 'set(FoundationMacros_BuildLocalExecutable NO)'
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # Darwin needs to build FoundationMacros as if it’s building the system frameworks, so that they can be used with
+    # the system frameworks and SDK.
+    substituteInPlace Sources/FoundationMacros/CMakeLists.txt \
+      --replace-fail 'target_compile_definitions(FoundationMacros PRIVATE FOUNDATION_MACROS_LIBRARY)' 'target_compile_definitions(FoundationMacros PRIVATE FOUNDATION_FRAMEWORK FOUNDATION_MACROS_LIBRARY)'
+  '';
+
+  strictDeps = true;
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift-minimal
+  ];
+
+  buildInputs = [
+    swift-foundation-icu
+    swift-syntax
+  ];
+
+  cmakeFlags = [
+    # Defaults to not building shared libs.
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    # Swift Foundation vendors a private copy of Swift Collections as the `_FoundationCollections` module.
+    # We don’t want Swift Collections in the toolchain’s modules folder, so we don’t devendor it.
+    (lib.cmakeFeature "_SwiftCollections_SourceDIR" (lib.toString swift-collections.src))
+  ];
+
+  # Trying to do a full framework build on Darwin causes the compiler to crash, but fortunately only macros are needed.
+  ninjaFlags = lib.optionalString stdenv.hostPlatform.isDarwin "FoundationMacros";
+
+  installPhase = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    runHook preInstall
+
+    install -D lib/libFoundationMacros.dylib -t "$out/lib/swift/host/plugins"
+    install_name_tool "$out/lib/swift/host/plugins/libFoundationMacros.dylib" -id "$out/lib/swift/host/plugins/libFoundationMacros"
+
+    runHook postInstall
+  '';
+
+  postInstall = (
+    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+      moveToOutput lib/swift/host "''${!outputDev}"
+      moveToOutput lib/swift/_FoundationCShims "''${!outputDev}"
+
+      rmdir "''${!outputDev}/include"
+
+      # Install CMake config file for the Swift Foundation library.
+      mkdir -p "''${!outputDev}/lib/cmake/SwiftFoundation"
+      substitute ${./files/SwiftFoundationConfig.cmake} "''${!outputDev}/lib/cmake/SwiftFoundation/SwiftFoundationConfig.cmake" \
+        --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+        --replace-fail '@dev@' "''${!outputDev}" \
+        --replace-fail '@lib@' "''${!outputLib}" \
+        --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
+
+      # Copy the _FoundationCollections module. It’s not installed by default.
+      moduleDir=''${!outputDev}/lib/swift/${stdenv.hostPlatform.swift.platform}/_FoundationCollections.swiftmodule
+      mkdir -p "$moduleDir"
+      cp swift/_FoundationCollections.swiftmodule "$moduleDir/${stdenv.hostPlatform.swift.triple}.swiftmodule"
+    ''
+    + lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
+      # Make sure Swift Foundation has an rpath pointing at the stdlib (since it is installed outside of it).
+      for so in FoundationEssentials FoundationInternationalization; do
+        patchelf --add-rpath ${
+          lib.escapeShellArg (
+            lib.makeSearchPathOutput "out" "lib/swift/${stdenv.hostPlatform.swift.platform}" [ swift-minimal ]
+          )
+        } "$out/lib/lib$so${stdenv.hostPlatform.extensions.sharedLibrary}"
+      done
+    ''
+  );
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Swift implementation of Foundation frameworks";
+    homepage = "https://github.com/swiftlang/swift-foundation";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..da9428a293bd
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,40 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 27 Jun 2026 22:02:03 -0400
+Subject: [PATCH 1/3] gnu-install-dirs
+
+---
+ cmake/modules/SwiftFoundationSwiftSupport.cmake | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/cmake/modules/SwiftFoundationSwiftSupport.cmake b/cmake/modules/SwiftFoundationSwiftSupport.cmake
+index cbdfc2a..9418500 100644
+--- a/cmake/modules/SwiftFoundationSwiftSupport.cmake
++++ b/cmake/modules/SwiftFoundationSwiftSupport.cmake
+@@ -21,8 +21,8 @@ function(_swift_foundation_install_target module)
+   endif()
+ 
+   install(TARGETS ${module}
+-    ARCHIVE DESTINATION lib/${swift}/${swift_os}
+-    LIBRARY DESTINATION lib/${swift}/${swift_os}
++    ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
+     RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR})
+   if(type STREQUAL EXECUTABLE)
+     return()
+@@ -45,10 +45,10 @@ function(_swift_foundation_install_target module)
+   endif()
+ 
+   install(FILES $<TARGET_PROPERTY:${module},Swift_MODULE_DIRECTORY>/${module_name}.swiftdoc
+-    DESTINATION lib/${swift}/${swift_os}/${module_name}.swiftmodule
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/../lib/${swift}/${swift_os}/${module_name}.swiftmodule
+     RENAME ${SwiftFoundation_MODULE_TRIPLE}.swiftdoc)
+   install(FILES $<TARGET_PROPERTY:${module},Swift_MODULE_DIRECTORY>/${module_name}.swiftmodule
+-    DESTINATION lib/${swift}/${swift_os}/${module_name}.swiftmodule
++    DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/../lib/${swift}/${swift_os}/${module_name}.swiftmodule
+     RENAME ${SwiftFoundation_MODULE_TRIPLE}.swiftmodule)
+ 
+ endfunction()
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0002-Devendor-SwiftFoundationICU.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0002-Devendor-SwiftFoundationICU.patch
new file mode 100644
index 000000000000..07bbb665bc3d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-foundation/patches/0002-Devendor-SwiftFoundationICU.patch
@@ -0,0 +1,48 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 27 Jun 2026 20:50:03 -0400
+Subject: [PATCH 2/3] Devendor SwiftFoundationICU
+MIME-Version: 1.0
+Content-Type: text/plain; charset=UTF-8
+Content-Transfer-Encoding: 8bit
+
+Swift Collections is not devendored because its module needs to be in
+the toolchain, and we don’t want to leak Swift Collections into it.
+---
+ CMakeLists.txt | 13 ++-----------
+ 1 file changed, 2 insertions(+), 11 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 8b4f45e..f71be26 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -67,16 +67,7 @@ set(SwiftFoundation_MACRO "" CACHE STRING "Path to Foundation macro plugin")
+ 
+ # Make sure our dependencies exists
+ include(FetchContent)
+-if (_SwiftFoundationICU_SourceDIR)
+-    message(STATUS "_SwiftFoundationICU_SourceDIR provided, using swift-foundation-icu checkout at ${_SwiftFoundationICU_SourceDIR}")
+-    FetchContent_Declare(SwiftFoundationICU
+-        SOURCE_DIR ${_SwiftFoundationICU_SourceDIR})
+-else()
+-    message(STATUS "_SwiftFoundationICU_SourceDIR not provided, checking out local copy of swift-foundation-icu")
+-    FetchContent_Declare(SwiftFoundationICU
+-        GIT_REPOSITORY https://github.com/apple/swift-foundation-icu.git
+-        GIT_TAG release/6.2)
+-endif()
++find_package(SwiftFoundationICU)
+ 
+ if (_SwiftCollections_SourceDIR)
+     message(STATUS "_SwiftCollections_SourceDIR provided, using swift-foundation-icu checkout at ${_SwiftCollections_SourceDIR}")
+@@ -88,7 +79,7 @@ else()
+         GIT_REPOSITORY https://github.com/apple/swift-collections.git
+         GIT_TAG 1.1.2)
+ endif()
+-FetchContent_MakeAvailable(SwiftFoundationICU SwiftCollections)
++FetchContent_MakeAvailable(SwiftCollections)
+ 
+ list(APPEND CMAKE_MODULE_PATH ${SwiftFoundation_SOURCE_DIR}/cmake/modules)
+ 
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index f5443d1abc95..cf15fde41571 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -11,6 +11,9 @@
   "swift-experimental-string-processing": {
     "hash": "sha256-WtLLqdvYTmLWSS5q42b8yXFrJcC+dUy4uTuCeIflRFs="
   },
+  "swift-foundation": {
+    "hash": "sha256-otE5EGG53zadZVZ0P67rr+4h4x/c3rWWEdZyL23Mxio="
+  },
   "swift-foundation-icu": {
     "hash": "sha256-C2rq5Q0F1id89mTN4+B/fKSvX1SEAf3/Zgvb/3IdsJ8="
   },
