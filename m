From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] swiftPackages_ng.swift-corelibs-foundation: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:43 +0000
Message-ID: <557896.patch.57fbb23103b9@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/57fbb23103b963f9d8f5c0a6c8b2314d000b714c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/FoundationConfig.cmake              |  25 ++++
 .../sw/swift-corelibs-foundation/package.nix  | 118 ++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       |  40 ++++++
 ...iftFoundation-and-SwiftFoundationICU.patch |  45 +++++++
 .../compilers/swift_ng/sources-6.2.json       |   3 +
 5 files changed, 231 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0001-gnu-install-dirs.patch
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0002-Devendor-SwiftFoundation-and-SwiftFoundationICU.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake
new file mode 100644
index 000000000000..159354b71c3e
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/files/FoundationConfig.cmake
@@ -0,0 +1,25 @@
+if (NOT TARGET _FoundationICU)
+    find_package(_FoundationICU)
+endif ()
+
+if (NOT TARGET SwiftCollections::_RopeModule)
+    find_package(SwiftCollections)
+endif ()
+
+if (NOT TARGET FoundationEssentials)
+    find_package(SwiftFoundation)
+endif ()
+
+add_library(Foundation @buildType@ IMPORTED)
+set_target_properties(Foundation PROPERTIES
+        IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}Foundation${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift;@dev@/lib/swift/@swiftPlatform@"
+)
+target_link_libraries(FoundationEssentials INTERFACE
+        _FoundationICU
+        FoundationEssentials
+        FoundationInternationalization
+        SwiftCollections::_RopeModule
+        SwiftCollections::InternalCollectionsUtilities
+        SwiftCollections::OrderedCollections
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/package.nix
new file mode 100644
index 000000000000..3e544bb2cbcd
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/package.nix
@@ -0,0 +1,118 @@
+{
+  lib,
+  cmake,
+  curl,
+  fetchFromGitHub,
+  libxml2,
+  ninja,
+  stdenv,
+  swift-corelibs-libdispatch,
+  swift-foundation,
+  swift-foundation-icu,
+  swift-minimal,
+  swift_release,
+  swift_sources,
+}:
+
+let
+  doInstallCheck = stdenv.buildPlatform.canExecute stdenv.hostPlatform;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-corelibs-foundation";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-corelibs-foundation";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-corelibs-foundation) hash;
+  };
+
+  patches = [
+    ./patches/0001-gnu-install-dirs.patch
+    ./patches/0002-Devendor-SwiftFoundation-and-SwiftFoundationICU.patch
+  ];
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift-minimal
+  ];
+
+  buildInputs = [
+    curl
+    libxml2
+    swift-corelibs-libdispatch
+    swift-foundation
+    swift-foundation-icu
+  ];
+
+  postInstall = ''
+    moveToOutput lib/swift "''${!outputDev}"
+
+    # Install CMake config file for the Swift Collections library.
+    mkdir -p "''${!outputDev}/lib/cmake/Foundation"
+    substitute ${./files/FoundationConfig.cmake} "''${!outputDev}/lib/cmake/Foundation/FoundationConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@dev@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
+  ''
+  + lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
+    # Make sure swift-corelibs-foundation has an rpath pointing at the stdlib (since it is installed outside of it)
+    # as well as to Dispatch and Swift Foundation. Also do the same for `plutil`.
+    for f in "$out/bin/plutil" "$out/lib/libFoundation${stdenv.hostPlatform.extensions.sharedLibrary}"; do
+      patchelf --add-rpath ${
+        lib.escapeShellArg (
+          lib.makeSearchPathOutput "out" "lib/swift/${stdenv.hostPlatform.swift.platform}" [ swift-minimal ]
+        )
+      } "$f"
+      patchelf --add-rpath ${
+        lib.escapeShellArg (
+          lib.makeLibraryPath [
+            # Need both for the Swift and non-Swift shared libraries
+            swift-corelibs-libdispatch
+            (swift-corelibs-libdispatch.override { useSwift = false; })
+            swift-foundation
+          ]
+        )
+      } "$f"
+    done
+    patchelf --add-rpath ${
+      lib.escapeShellArg (lib.makeLibraryPath [ curl ])
+    } "$out/lib/libFoundationNetworking${stdenv.hostPlatform.extensions.sharedLibrary}"
+    patchelf --add-rpath ${
+      lib.escapeShellArg (lib.makeLibraryPath [ libxml2 ])
+    } "$out/lib/libFoundationXML${stdenv.hostPlatform.extensions.sharedLibrary}"
+  '';
+
+  inherit doInstallCheck;
+
+  # Can’t use `versionCheckHook` because `plutil` does not have an option to print the version.
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    "''${!outputBin}/bin/${finalAttrs.meta.mainProgram}" -help | grep "plutil:"
+
+    runHook postInstallCheck
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    description = "Core utilities, internationalization, and OS independence for Swift";
+    mainProgram = "plutil";
+    homepage = "https://github.com/swiftlang/swift-corelibs-foundation";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..f8f0351a201c
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,40 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 4 Jul 2026 10:55:52 -0400
+Subject: [PATCH 1/2] gnu-install-dirs
+
+---
+ cmake/modules/FoundationSwiftSupport.cmake | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/cmake/modules/FoundationSwiftSupport.cmake b/cmake/modules/FoundationSwiftSupport.cmake
+index 85868392..706f4b19 100644
+--- a/cmake/modules/FoundationSwiftSupport.cmake
++++ b/cmake/modules/FoundationSwiftSupport.cmake
+@@ -23,8 +23,8 @@ function(_foundation_install_target module)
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
+@@ -36,10 +36,10 @@ function(_foundation_install_target module)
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
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0002-Devendor-SwiftFoundation-and-SwiftFoundationICU.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0002-Devendor-SwiftFoundation-and-SwiftFoundationICU.patch
new file mode 100644
index 000000000000..668f48fbe4da
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-corelibs-foundation/patches/0002-Devendor-SwiftFoundation-and-SwiftFoundationICU.patch
@@ -0,0 +1,45 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 4 Jul 2026 10:13:45 -0400
+Subject: [PATCH 2/2] Devendor SwiftFoundation and SwiftFoundationICU
+
+---
+ CMakeLists.txt | 22 ++--------------------
+ 1 file changed, 2 insertions(+), 20 deletions(-)
+
+diff --git a/CMakeLists.txt b/CMakeLists.txt
+index 08f69905..540afe42 100644
+--- a/CMakeLists.txt
++++ b/CMakeLists.txt
+@@ -81,26 +81,8 @@ option(FOUNDATION_BUILD_NETWORKING "build FoundationNetworking"
+ 
+ set(CMAKE_POSITION_INDEPENDENT_CODE YES)
+ 
+-# Fetchable dependencies
+-include(FetchContent)
+-if (_SwiftFoundationICU_SourceDIR)
+-    FetchContent_Declare(SwiftFoundationICU
+-        SOURCE_DIR ${_SwiftFoundationICU_SourceDIR})
+-else()
+-    FetchContent_Declare(SwiftFoundationICU
+-        GIT_REPOSITORY https://github.com/apple/swift-foundation-icu.git
+-        GIT_TAG 0.0.9)
+-endif()
+-
+-if (_SwiftFoundation_SourceDIR)
+-    FetchContent_Declare(SwiftFoundation
+-        SOURCE_DIR ${_SwiftFoundation_SourceDIR})
+-else()
+-    FetchContent_Declare(SwiftFoundation
+-        GIT_REPOSITORY https://github.com/apple/swift-foundation.git
+-        GIT_TAG main)
+-endif()
+-FetchContent_MakeAvailable(SwiftFoundationICU SwiftFoundation)
++find_package(SwiftFoundation)
++find_package(SwiftFoundationICU)
+ 
+ include(CheckLinkerFlag)
+ include(CheckSymbolExists)
+-- 
+2.54.0
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index cf15fde41571..8099aa4ee4a5 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -5,6 +5,9 @@
   "swift": {
     "hash": "sha256-apbBe/TMzq0+1XLkaTOj5NaYzLQ81i+vU+O7VSEJrKo="
   },
+  "swift-corelibs-foundation": {
+    "hash": "sha256-Ytxiu80su2jnF/xLcLVEaHXYvI4spLO8d+qEhDxqAdQ="
+  },
   "swift-corelibs-libdispatch": {
     "hash": "sha256-Tu2G9FAP4q1xgM1n9q17T6VrqJ3tv8RezyUex38yNds="
   },
