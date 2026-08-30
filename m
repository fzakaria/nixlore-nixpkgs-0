From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] swiftPackages_ng.swift-argument-parser: init at 1.8.2
Date: Sun, 30 Aug 2026 03:42:45 +0000
Message-ID: <557896.patch.a4330ce7ce99@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/a4330ce7ce99a7ac0b8f60b894d4e3c10608828e
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/ArgumentParserConfig.cmake          |  5 ++
 .../sw/swift-argument-parser/package.nix      | 79 +++++++++++++++++++
 ...01-install-argument-parser-tool-info.patch | 22 ++++++
 3 files changed, 106 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/patches/0001-install-argument-parser-tool-info.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake
new file mode 100644
index 000000000000..d2fa30ba8493
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/files/ArgumentParserConfig.cmake
@@ -0,0 +1,5 @@
+add_library(ArgumentParser @buildType@ IMPORTED)
+set_target_properties(ArgumentParser PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}ArgumentParser${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@;@include@/lib/swift_static/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/package.nix
new file mode 100644
index 000000000000..3e1313d8e2ce
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/package.nix
@@ -0,0 +1,79 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  llvm_libtool,
+  ninja,
+  stdenv,
+  swift-foundation,
+  swift-minimal,
+}:
+
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+  swift = swift-minimal.override { inherit swift-foundation; }; # Swift Argument Parser requires Foundation.
+in
+
+# Swift Argument Parser is a dependency to both Swift Compiler Driver and SwiftPM.
+# It must be built with CMake and use Swift without swift-driver to avoid dependency cycles.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-argument-parser";
+  version = "1.8.2";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "swift-argument-parser";
+    tag = finalAttrs.version;
+    hash = "sha256-BWm2ZbNIvlamNp8cxoicFlAcujjhH22VPzs67lEIXWU=";
+  };
+
+  patches = [
+    # Install libSwiftArgumentParserToolInfo.a and its module as well.
+    ./patches/0001-install-argument-parser-tool-info.patch
+  ];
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
+    swift
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ llvm_libtool ];
+
+  postInstall = ''
+    moveToOutput lib/swift "''${!outputDev}"
+    moveToOutput lib/swift_static "''${!outputDev}"
+
+    # Install CMake config file for the Swift Argument Parser library.
+    mkdir -p "''${!outputDev}/lib/cmake/ArgumentParser"
+    substitute ${./files/ArgumentParserConfig.cmake} "''${!outputDev}/lib/cmake/ArgumentParser/ArgumentParserConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@include@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform}
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/apple/swift-argument-parser";
+    description = "Type-safe argument parsing for Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/patches/0001-install-argument-parser-tool-info.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/patches/0001-install-argument-parser-tool-info.patch
new file mode 100644
index 000000000000..d5e3859a79e9
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-argument-parser/patches/0001-install-argument-parser-tool-info.patch
@@ -0,0 +1,22 @@
+From afdddf3098f0cd0a7340609950df4f9471a12c61 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Sat, 28 Feb 2026 13:32:37 -0500
+Subject: [PATCH] install-argument-parser-tool-info
+
+---
+ Sources/ArgumentParserToolInfo/CMakeLists.txt | 1 +
+ 1 file changed, 1 insertion(+)
+
+diff --git a/Sources/ArgumentParserToolInfo/CMakeLists.txt b/Sources/ArgumentParserToolInfo/CMakeLists.txt
+index b82adb7..478f89d 100644
+--- a/Sources/ArgumentParserToolInfo/CMakeLists.txt
++++ b/Sources/ArgumentParserToolInfo/CMakeLists.txt
+@@ -7,4 +7,5 @@ target_compile_options(ArgumentParserToolInfo PRIVATE
+   $<$<BOOL:${BUILD_TESTING}>:-enable-testing>)
+ 
+ 
++_install_target(ArgumentParserToolInfo)
+ set_property(GLOBAL APPEND PROPERTY ArgumentParser_EXPORTS ArgumentParserToolInfo)
+-- 
+2.51.2
+
