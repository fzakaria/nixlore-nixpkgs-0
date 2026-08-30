From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] swiftPackages_ng.swift-asn1: init at 1.7.1
Date: Sun, 30 Aug 2026 03:42:59 +0000
Message-ID: <557896.patch.a0ee52630e9a@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/a0ee52630e9a0293d9f1ceffc20425c16ab10e8d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-asn1/files/SwiftASN1Config.cmake |  5 ++
 .../by-name/sw/swift-asn1/package.nix         | 72 +++++++++++++++++++
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake
new file mode 100644
index 000000000000..ddcb6b154d6d
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/files/SwiftASN1Config.cmake
@@ -0,0 +1,5 @@
+add_library(SwiftASN1 @buildType@ IMPORTED)
+set_target_properties(SwiftASN1 PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}SwiftASN1${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/package.nix
new file mode 100644
index 000000000000..eddec9f79f3c
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-asn1/package.nix
@@ -0,0 +1,72 @@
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
+# Swift-ASN1 is a dependency of SwiftPM. It must be built with CMake to avoid dependency cycles.
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-asn1";
+  version = "1.7.1";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "swift-asn1";
+    tag = finalAttrs.version;
+    hash = "sha256-hikWOlKKW0VplBuDgrt/Xyao3gsDS5IkxsMfbITHT2I=";
+  };
+
+  postPatch = ''
+    substituteInPlace cmake/modules/SwiftSupport.cmake \
+      --replace-fail 'ARCHIVE DESTINATION lib/''${swift}/''${swift_os}' 'ARCHIVE DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+      --replace-fail 'LIBRARY DESTINATION lib/''${swift}/''${swift_os}' 'LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+      --replace-fail 'RUNTIME DESTINATION bin' 'RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}'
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
+  postInstall = ''
+    moveToOutput lib/swift "''${!outputDev}"
+    moveToOutput lib/swift_static "''${!outputDev}"
+
+    # Install CMake config file for the SwiftASN1 library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftASN1"
+    substitute ${./files/SwiftASN1Config.cmake} "''${!outputDev}/lib/cmake/SwiftASN1/SwiftASN1Config.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@include@' "''${!outputDev}" \
+      --replace-fail '@lib@' "''${!outputLib}" \
+      --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
+  '';
+
+  passthru.updateScript = gitUpdater { };
+
+  __structuredAttrs = true;
+
+  meta = {
+    homepage = "https://github.com/apple/swift-asn1";
+    description = "An implementation of ASN.1 for Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
