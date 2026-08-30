From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] swiftPackages_ng.swift-crypto: init at 4.5.1
Date: Sun, 30 Aug 2026 03:43:00 +0000
Message-ID: <557896.patch.5c233bad7c83@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/5c233bad7c83ebf32b4307255c3617e93454520d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftCryptoConfig.cmake             |  5 ++
 .../by-name/sw/swift-crypto/package.nix       | 87 +++++++++++++++++++
 .../0001-install-missing-modules.patch        | 64 ++++++++++++++
 3 files changed, 156 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/files/SwiftCryptoConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/package.nix
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/patches/0001-install-missing-modules.patch

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/files/SwiftCryptoConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/files/SwiftCryptoConfig.cmake
new file mode 100644
index 000000000000..b7a7b36566f7
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/files/SwiftCryptoConfig.cmake
@@ -0,0 +1,5 @@
+add_library(Crypto @buildType@ IMPORTED)
+set_target_properties(Crypto PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}Crypto${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@;@include@/lib/swift_static/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/package.nix
new file mode 100644
index 000000000000..40478e348535
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/package.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  stdenv,
+  swift,
+  swift-asn1,
+}:
+
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+in
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-crypto";
+  version = "4.5.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "swift-crypto";
+    tag = finalAttrs.version;
+    hash = "sha256-RLZmCrRmu6ZYre+VT4YzxpM8LgM7lLCbcMD/CVPiRTg=";
+  };
+
+  patches = [
+    # Install _CryptoExtras and CryptoBoringWrapper
+    ./patches/0001-install-missing-modules.patch
+  ];
+
+  postPatch = ''
+    substituteInPlace CMakeLists.txt \
+      --replace-fail '/usr/bin/ar' '$ENV{AR}' \
+      --replace-fail '/usr/bin/ranlib' '$ENV{RANLIB}'
+
+    substituteInPlace cmake/modules/SwiftSupport.cmake \
+      --replace-fail 'ARCHIVE DESTINATION lib/''${swift}/''${swift_os}' 'ARCHIVE DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+      --replace-fail 'LIBRARY DESTINATION lib/''${swift}/''${swift_os}' 'LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+      --replace-fail 'RUNTIME DESTINATION bin' 'RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}' \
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
+    swift
+  ];
+
+  buildInputs = [ (lib.getInclude swift-asn1) ];
+
+  postInstall = ''
+    moveToOutput lib/swift "''${!outputDev}"
+    moveToOutput lib/swift_static "''${!outputDev}"
+
+    # Install CMake config file for the Swift Crypto library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftCrypto"
+    substitute ${./files/SwiftCryptoConfig.cmake} "''${!outputDev}/lib/cmake/SwiftCrypto/SwiftCryptoConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@include@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform}
+  '';
+
+  __structuredAttrs = true;
+
+  passthru.updateScript = gitUpdater { };
+
+  meta = {
+    homepage = "https://github.com/apple/swift-crypto";
+    description = "Open-source implementation of most of CryptoKit for Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/patches/0001-install-missing-modules.patch b/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/patches/0001-install-missing-modules.patch
new file mode 100644
index 000000000000..d49beb69853b
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-crypto/patches/0001-install-missing-modules.patch
@@ -0,0 +1,64 @@
+From fad5e514f44a546b9f41d68f8a99d1a9beab2066 Mon Sep 17 00:00:00 2001
+From: Randy Eckenrode <randy@largeandhighquality.com>
+Date: Thu, 18 Dec 2025 20:58:24 -0500
+Subject: [PATCH] install-missing-modules
+
+---
+ Sources/CMakeLists.txt                     |  1 +
+ Sources/CryptoBoringWrapper/CMakeLists.txt |  1 +
+ Sources/CryptoExtras/CMakeLists.txt        |  1 +
+ Sources/_CryptoExtras/CMakeLists.txt       | 13 +++++++++++++
+ 4 files changed, 16 insertions(+)
+ create mode 100644 Sources/_CryptoExtras/CMakeLists.txt
+
+diff --git a/Sources/CMakeLists.txt b/Sources/CMakeLists.txt
+index 4616a1f..caf7440 100644
+--- a/Sources/CMakeLists.txt
++++ b/Sources/CMakeLists.txt
+@@ -19,3 +19,4 @@ add_subdirectory(CXKCPShims)
+ add_subdirectory(CryptoBoringWrapper)
+ add_subdirectory(Crypto)
+ add_subdirectory(CryptoExtras)
++add_subdirectory(_CryptoExtras)
+diff --git a/Sources/CryptoBoringWrapper/CMakeLists.txt b/Sources/CryptoBoringWrapper/CMakeLists.txt
+index 980f33c..0c852bf 100644
+--- a/Sources/CryptoBoringWrapper/CMakeLists.txt
++++ b/Sources/CryptoBoringWrapper/CMakeLists.txt
+@@ -36,4 +36,5 @@ target_compile_options(CryptoBoringWrapper PRIVATE ${SWIFT_CRYPTO_COMPILE_OPTION
+ set_target_properties(CryptoBoringWrapper PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+ 
++_install_target(CryptoBoringWrapper)
+ set_property(GLOBAL APPEND PROPERTY SWIFT_CRYPTO_EXPORTS CryptoBoringWrapper)
+diff --git a/Sources/CryptoExtras/CMakeLists.txt b/Sources/CryptoExtras/CMakeLists.txt
+index e081070..89ce053 100644
+--- a/Sources/CryptoExtras/CMakeLists.txt
++++ b/Sources/CryptoExtras/CMakeLists.txt
+@@ -102,4 +102,5 @@ target_link_options(CryptoExtras PRIVATE
+ set_target_properties(CryptoExtras PROPERTIES
+   INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
+ 
++_install_target(CryptoExtras)
+ set_property(GLOBAL APPEND PROPERTY SWIFT_CRYPTO_EXPORTS CryptoExtras)
+diff --git a/Sources/_CryptoExtras/CMakeLists.txt b/Sources/_CryptoExtras/CMakeLists.txt
+new file mode 100644
+index 0000000..5e6c283
+--- /dev/null
++++ b/Sources/_CryptoExtras/CMakeLists.txt
+@@ -0,0 +1,13 @@
++add_library(_CryptoExtras STATIC
++  Exports.swift
++)
++
++target_link_libraries(_CryptoExtras PUBLIC
++  CryptoExtras)
++
++
++set_target_properties(_CryptoExtras PROPERTIES
++  INTERFACE_INCLUDE_DIRECTORIES ${CMAKE_Swift_MODULE_DIRECTORY})
++
++_install_target(_CryptoExtras)
++set_property(GLOBAL APPEND PROPERTY SWIFT_CRYPTO_EXPORTS _CryptoExtras)
+-- 
+2.50.1
+
