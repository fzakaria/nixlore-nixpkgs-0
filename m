From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] swiftPackages_ng.swift-llbuild: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:46 +0000
Message-ID: <557896.patch.9d6002a9a156@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/9d6002a9a156f9e683ba6001f4baa754bdb45d3c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift-llbuild/files/LLBuildConfig.cmake   |  11 ++
 .../by-name/sw/swift-llbuild/package.nix      | 115 ++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       |  61 ++++++++++
 .../compilers/swift_ng/sources-6.2.json       |   3 +
 4 files changed, 190 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/patches/0001-gnu-install-dirs.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake
new file mode 100644
index 000000000000..5b32819de214
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/files/LLBuildConfig.cmake
@@ -0,0 +1,11 @@
+add_library(llbuild STATIC IMPORTED)
+set_target_properties(llbuild PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}llbuild${CMAKE_STATIC_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include"
+)
+
+add_library(llbuildSwift @buildType@ IMPORTED)
+set_target_properties(llbuildSwift PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}llbuildSwift${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/package.nix
new file mode 100644
index 000000000000..d53f28bb934d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/package.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  fixDarwinDylibNames,
+  ncurses,
+  ninja,
+  sqlite,
+  stdenv,
+  swift-corelibs-libdispatch,
+  swift-foundation,
+  swift-minimal,
+  swift_release,
+  swift_sources,
+}:
+
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+  # swift-llbuild requires Foundation and Dispatch.
+  swift = swift-minimal.override { inherit swift-corelibs-libdispatch swift-foundation; };
+in
+
+# LLBuild is a dependency to both Swift Compiler Driver and SwiftPM.
+# It must be built with CMake and use Swift without swift-driver to avoid dependency cycles.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-llbuild";
+  version = swift_release;
+
+  outputs = [
+    "out"
+    "dev"
+    "lib"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-llbuild";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-llbuild) hash;
+  };
+
+  patches = [ ./patches/0001-gnu-install-dirs.patch ];
+
+  postPatch = ''
+    # Disable performance tests, which require XCTest.framework. XCTest.framework is not available.
+    substituteInPlace CMakeLists.txt --replace-fail 'add_subdirectory(perftests)' ""
+
+    # Disable building the framework on Darwin, which we don’t use.
+    substituteInPlace products/libllbuild/CMakeLists.txt \
+      --replace-fail 'if(''${CMAKE_SYSTEM_NAME} MATCHES "Darwin")' "if(FALSE)"
+
+    # Use ncurses instead of curses
+    grep -rl 'curses)' -Z | while IFS= read -d "" file; do
+      substituteInPlace "$file" --replace-fail 'curses)' 'ncurses)'
+    done
+  '';
+
+  strictDeps = true;
+
+  cmakeFlags = [
+    # Defaults to not building shared libs.
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    # Swift bindings are needed to build swift-driver.
+    (lib.cmakeFeature "LLBUILD_SUPPORT_BINDINGS" "Swift")
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # Defaults to the `buildPlatform` architecture if this is not set.
+    (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+  ];
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    swift
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ fixDarwinDylibNames ];
+
+  buildInputs = [
+    ncurses
+    sqlite
+  ];
+
+  postInstall = ''
+    # Install the module map for the `llbuild` module.
+    mkdir -p "''${!outputDev}/include"
+    cp -v "$NIX_BUILD_TOP/$sourceRoot/products/libllbuild/include/module.modulemap" "''${!outputDev}/include"
+
+    # Install the swiftmodule (needed to use `llbuildSwift`).
+    mkdir -p "''${!outputDev}/lib/swift/${swiftPlatform}"
+    cp -v products/llbuildSwift/llbuildSwift.swiftmodule "''${!outputDev}/lib/swift/${swiftPlatform}"
+
+    # Install CMake config file for llbuild and llbuildSwift.
+    mkdir -p "''${!outputDev}/lib/cmake/LLBuild"
+    substitute ${./files/LLBuildConfig.cmake} "''${!outputDev}/lib/cmake/LLBuild/LLBuildConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@dev@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform}
+  '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/swiftlang/swift-llbuild";
+    description = "Low-level build system used by SwiftPM and Xcode";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..126c7a4ee6bd
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-llbuild/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,61 @@
+From ff5456f94260823fb9c7f1af728123019b31dc3b Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 6 Dec 2025 20:09:51 -0500
+Subject: [PATCH] gnu-install-dirs
+
+---
+ products/libllbuild/CMakeLists.txt   | 10 +++++-----
+ products/llbuildSwift/CMakeLists.txt |  6 +++---
+ 2 files changed, 8 insertions(+), 8 deletions(-)
+
+diff --git a/products/libllbuild/CMakeLists.txt b/products/libllbuild/CMakeLists.txt
+index dcf5d40b..30db822d 100644
+--- a/products/libllbuild/CMakeLists.txt
++++ b/products/libllbuild/CMakeLists.txt
+@@ -40,21 +40,21 @@ include_directories(BEFORE
+   ${CMAKE_CURRENT_SOURCE_DIR}/include)
+ 
+ install(DIRECTORY include/
+-  DESTINATION include
++  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
+   COMPONENT libllbuild
+   FILES_MATCHING
+   PATTERN "*.h")
+ 
+ install(DIRECTORY ${CMAKE_CURRENT_BINARY_DIR}/include/
+-  DESTINATION include
++  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}"
+   COMPONENT libllbuild
+   FILES_MATCHING
+   PATTERN "*.h")
+ 
+ install(TARGETS libllbuild
+-  ARCHIVE DESTINATION lib${LLBUILD_LIBDIR_SUFFIX}
+-  LIBRARY DESTINATION lib${LLBUILD_LIBDIR_SUFFIX}
+-  RUNTIME DESTINATION bin
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}"
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}"
+   COMPONENT libllbuild)
+ set_property(GLOBAL APPEND PROPERTY LLBuild_EXPORTS libllbuild)
+ 
+diff --git a/products/llbuildSwift/CMakeLists.txt b/products/llbuildSwift/CMakeLists.txt
+index fe12e7f3..cd0a4f64 100644
+--- a/products/llbuildSwift/CMakeLists.txt
++++ b/products/llbuildSwift/CMakeLists.txt
+@@ -62,9 +62,9 @@ set_target_properties(llbuildSwift PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES "${CMAKE_CURRENT_BINARY_DIR};${PROJECT_SOURCE_DIR}/products/libllbuild/include")
+ 
+ install(TARGETS llbuildSwift
+-  ARCHIVE DESTINATION lib/swift/pm/llbuild COMPONENT libllbuildSwift
+-  LIBRARY DESTINATION lib/swift/pm/llbuild COMPONENT libllbuildSwift
+-  RUNTIME DESTINATION bin COMPONENT libllbuildSwift)
++  ARCHIVE DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT libllbuildSwift
++  LIBRARY DESTINATION "${CMAKE_INSTALL_LIBDIR}" COMPONENT libllbuildSwift
++  RUNTIME DESTINATION "${CMAKE_INSTALL_BINDIR}" COMPONENT libllbuildSwift)
+ set_property(GLOBAL APPEND PROPERTY LLBuild_EXPORTS llbuildSwift)
+ 
+ # Add install target.
+-- 
+2.51.2
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 8099aa4ee4a5..d6a43456bf69 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -20,6 +20,9 @@
   "swift-foundation-icu": {
     "hash": "sha256-C2rq5Q0F1id89mTN4+B/fKSvX1SEAf3/Zgvb/3IdsJ8="
   },
+  "swift-llbuild": {
+    "hash": "sha256-nZdiFXYrUiTSlSl6lxNFVpD2x8KGC4OVUUvJSOqH7gU="
+  },
   "swift-syntax": {
     "hash": "sha256-DMMVJQj590RGGBkTgA89u01ZP2B8kbJTmfu+oxzYPds="
   }
