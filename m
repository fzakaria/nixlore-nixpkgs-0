From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] swiftPackages_ng.swift-system: init at 1.8.1
Date: Sun, 30 Aug 2026 03:43:02 +0000
Message-ID: <557896.patch.272e07e6ee6b@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/272e07e6ee6b9ad37bc9ebd3791870831533cb78
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftSystemConfig.cmake             | 11 +++
 .../by-name/sw/swift-system/package.nix       | 68 +++++++++++++++++++
 .../patches/0001-gnu-install-dirs.patch       | 23 +++++++
 3 files changed, 102 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-system/files/SwiftSystemConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-system/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-system/patches/0001-gnu-install-dirs.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/files/SwiftSystemConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/files/SwiftSystemConfig.cmake
new file mode 100644
index 000000000000..cbf2d99fe6f2
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/files/SwiftSystemConfig.cmake
@@ -0,0 +1,11 @@
+add_library(CSystem STATIC IMPORTED)
+set_target_properties(CSystem PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}CSystem${CMAKE_STATIC_LIBRARY_SUFFIX}"
+)
+
+add_library(SwiftSystem::SystemPackage STATIC IMPORTED)
+set_target_properties(SwiftSystem::SystemPackage PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_STATIC_LIBRARY_PREFIX}SystemPackage${CMAKE_STATIC_LIBRARY_SUFFIX}"
+    INTERFACE_LINK_LIBRARIES CSystem
+    INTERFACE_INCLUDE_DIRECTORIES "@dev@/include;@dev@/lib/swift_static/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/package.nix
new file mode 100644
index 000000000000..86b008c41746
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  stdenv,
+  swift,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-system";
+  version = "1.8.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "swift-system";
+    tag = finalAttrs.version;
+    hash = "sha256-mnQcCHYW0oCadmIE9ayjs3aZiCVQRuliQ0qWpQ22OFQ=";
+  };
+
+  patches = [ ./patches/0001-gnu-install-dirs.patch ];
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
+  ];
+
+  postInstall = ''
+    moveToOutput lib/swift "''${!outputDev}"
+    moveToOutput lib/swift_static "''${!outputDev}"
+
+    # This isn’t installed by the upstream CMake files, but it’s needed.
+    cp lib/libCSystem.a "$out/lib/libCSystem.a"
+
+    # Install CMake config file for Swift System.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftSystem"
+    substitute ${./files/SwiftSystemConfig.cmake} "''${!outputDev}/lib/cmake/SwiftSystem/SwiftSystemConfig.cmake" \
+      --replace-fail '@dev@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/apple/swift-system";
+    description = "Low-level APIs and types for Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/patches/0001-gnu-install-dirs.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/patches/0001-gnu-install-dirs.patch
new file mode 100644
index 000000000000..aa9bdeb78adc
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-system/patches/0001-gnu-install-dirs.patch
@@ -0,0 +1,23 @@
+From ab44a593012e8092bd17c63aba77641993624f12 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Wed, 17 Dec 2025 20:59:10 -0500
+Subject: [PATCH] gnu-install-dirs
+
+---
+ Sources/CSystem/CMakeLists.txt | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/Sources/CSystem/CMakeLists.txt b/Sources/CSystem/CMakeLists.txt
+index faf730e..0860dbc 100644
+--- a/Sources/CSystem/CMakeLists.txt
++++ b/Sources/CSystem/CMakeLists.txt
+@@ -16,5 +16,5 @@ install(FILES
+   include/CSystemLinux.h
+   include/CSystemWindows.h
+   include/module.modulemap
+-  DESTINATION include/CSystem)
++  DESTINATION "${CMAKE_INSTALL_INCLUDEDIR}")
+ set_property(GLOBAL APPEND PROPERTY SWIFT_SYSTEM_EXPORTS CSystem)
+-- 
+2.50.1
+
