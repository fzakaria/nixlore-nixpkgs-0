From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] swiftPackages_ng.swift-syntax: init at 6.2.4
Date: Sun, 30 Aug 2026 03:42:33 +0000
Message-ID: <557896.patch.e04335ea4a15@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/e04335ea4a157badf12b9dfa940b591f0110a981
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftSyntaxConfig.cmake             | 24 +++++
 .../by-name/sw/swift-syntax/package.nix       | 93 +++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       | 36 +++++++
 .../compilers/swift_ng/sources-6.2.json       |  3 +
 4 files changed, 156 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/patches/0001-gnu-install-dirs.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
new file mode 100644
index 000000000000..e388c685d3fe
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/files/SwiftSyntaxConfig.cmake
@@ -0,0 +1,24 @@
+set(SyntaxModules
+    SwiftBasicFormat
+    SwiftCompilerPlugin
+    SwiftCompilerPluginMessageHandling
+    SwiftDiagnostics
+    SwiftIDEUtils
+    SwiftIfConfig
+    SwiftLexicalLookup
+    SwiftOperators
+    SwiftParser
+    SwiftParserDiagnostics
+    SwiftSyntax
+    SwiftSyntaxBuilder
+    SwiftSyntaxMacroExpansion
+    SwiftSyntaxMacros
+)
+
+foreach(SyntaxModule ${SyntaxModules})
+    add_library(SwiftSyntax::${SyntaxModule} @buildType@ IMPORTED)
+    set_target_properties(SwiftSyntax::${SyntaxModule} PROPERTIES
+        IMPORTED_LOCATION "@lib@/lib/swift/host/${CMAKE_@buildType@_LIBRARY_PREFIX}${SyntaxModule}${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+        INTERFACE_INCLUDE_DIRECTORIES "@dev@/lib/swift/host"
+    )
+endforeach()
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/package.nix
new file mode 100644
index 000000000000..374874b08c7e
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/package.nix
@@ -0,0 +1,93 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  ninja,
+  stdenv,
+  swift,
+  swift_release,
+  swift_sources,
+  # Using toolchain libraries is intended for building macro library plugins included in the Swift toolchain.
+  # Everything else should use a non-toolchain build of Swift Syntax.
+  useToolchainLibraries ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-syntax";
+  version = swift_release;
+
+  src = fetchFromGitHub {
+    owner = "swiftlang";
+    repo = "swift-syntax";
+    tag = "swift-${finalAttrs.version}-RELEASE";
+    inherit (swift_sources.swift-syntax) hash;
+  };
+
+  outputs = [ "out" ] ++ lib.optionals (!useToolchainLibraries) [ "dev" ];
+
+  patches = [ ./patches/0001-gnu-install-dirs.patch ];
+
+  strictDeps = true;
+
+  cmakeFlags = lib.optionals (!useToolchainLibraries) [
+    # Defaults to not building shared libs.
+    (lib.cmakeBool "BUILD_SHARED_LIBS" (!stdenv.hostPlatform.isStatic))
+    # Build and install the modules.
+    (lib.cmakeBool "SWIFTSYNTAX_EMIT_MODULE" true)
+  ];
+
+  nativeBuildInputs = lib.optionals (!useToolchainLibraries) [
+    cmake
+    ninja
+    swift
+  ];
+
+  dontConfigure = useToolchainLibraries;
+
+  preConfigure = ''
+    appendToVar cmakeFlags -DCMAKE_Swift_COMPILER_TARGET=${stdenv.hostPlatform.swift.triple}
+    appendToVar cmakeFlags -DCMAKE_Swift_FLAGS=-module-cache-path\ "$NIX_BUILD_TOP/module-cache"
+  '';
+
+  dontBuild = useToolchainLibraries;
+
+  postBuild = ''
+    # For some reason, this library doesn’t get built even though the install phase expects it to have been.
+    ninja -j''${NIX_BUILD_CORES:-1} libSwiftCompilerPlugin${stdenv.hostPlatform.extensions.library}
+  '';
+
+  postInstall =
+    # Different paths are needed depending on whether we’re providing CMake config for the Swift compiler’s build
+    # or for the stand-alone Swift Syntax build.
+    if useToolchainLibraries then
+      ''
+        # Install CMake config file for Swift Syntax in the toolchain. This is needed to build toolchain macros separately
+        # from the compiler.
+        mkdir -p "''${!outputDev}/lib/cmake/SwiftSyntax"
+        substitute ${./files/SwiftSyntaxConfig.cmake} "''${!outputDev}/lib/cmake/SwiftSyntax/SwiftSyntaxConfig.cmake" \
+          --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+          --replace-fail '@dev@' ${lib.escapeShellArg swift.swiftc.out} \
+          --replace-fail '@lib@' ${lib.escapeShellArg swift.swiftc.out}
+      ''
+    else
+      ''
+        moveToOutput lib/swift/host "''${!outputDev}"
+
+        # Install CMake config file for Swift Syntax.
+        mkdir -p "''${!outputDev}/lib/cmake/SwiftSyntax"
+        substitute ${./files/SwiftSyntaxConfig.cmake} "''${!outputDev}/lib/cmake/SwiftSyntax/SwiftSyntaxConfig.cmake" \
+          --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+          --replace-fail '@dev@' "''${!outputDev}" \
+          --replace-fail '@lib@/lib/swift/host' "''${!outputLib}/lib"
+      '';
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/swiftlang/swift-syntax";
+    description = "Swift libraries for parsing Swift source code";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..a57a008b3315
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-syntax/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,36 @@
+From fa08f0527d1ec76369852dfe8d5d2fd9d3feee8d Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Fri, 26 Dec 2025 11:39:45 -0500
+Subject: [PATCH] gnu-install-dirs
+
+---
+ cmake/modules/AddSwiftHostLibrary.cmake | 8 ++++----
+ 1 file changed, 4 insertions(+), 4 deletions(-)
+
+diff --git a/cmake/modules/AddSwiftHostLibrary.cmake b/cmake/modules/AddSwiftHostLibrary.cmake
+index d2f7bc69..4f89a61d 100644
+--- a/cmake/modules/AddSwiftHostLibrary.cmake
++++ b/cmake/modules/AddSwiftHostLibrary.cmake
+@@ -184,15 +184,15 @@ function(add_swift_syntax_library name)
+     # Install this target
+     install(TARGETS ${target}
+       EXPORT SwiftSyntaxTargets
+-      ARCHIVE DESTINATION lib/${SWIFT_HOST_LIBRARIES_SUBDIRECTORY}
+-      LIBRARY DESTINATION lib/${SWIFT_HOST_LIBRARIES_SUBDIRECTORY}
+-      RUNTIME DESTINATION bin
++      ARCHIVE DESTINATION ${CMAKE_INSTALL_LIBDIR}
++      LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
++      RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
+     )
+ 
+     # Install the module files.
+     install(
+       DIRECTORY ${module_base}
+-      DESTINATION lib/${SWIFT_HOST_LIBRARIES_SUBDIRECTORY}
++      DESTINATION ${CMAKE_INSTALL_INCLUDEDIR}/../lib/${SWIFT_HOST_LIBRARIES_SUBDIRECTORY}
+       FILES_MATCHING PATTERN "*.swiftinterface"
+     )
+   else()
+-- 
+2.51.2
+
diff --git a/pkgs/development/compilers/swift_ng/sources-6.2.json b/pkgs/development/compilers/swift_ng/sources-6.2.json
index 1f9d1d5bca63..47419f861fb2 100644
--- a/pkgs/development/compilers/swift_ng/sources-6.2.json
+++ b/pkgs/development/compilers/swift_ng/sources-6.2.json
@@ -7,5 +7,8 @@
   },
   "swift-corelibs-libdispatch": {
     "hash": "sha256-Tu2G9FAP4q1xgM1n9q17T6VrqJ3tv8RezyUex38yNds="
+  },
+  "swift-syntax": {
+    "hash": "sha256-DMMVJQj590RGGBkTgA89u01ZP2B8kbJTmfu+oxzYPds="
   }
 }
