From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] swiftPackages_ng.swift-certificates: init at 1.19.4
Date: Sun, 30 Aug 2026 03:43:01 +0000
Message-ID: <557896.patch.20370b91b693@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/20370b91b693364a9f22e74cd635a3eac29a7f80
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../files/SwiftCertificatesConfig.cmake       |  5 ++
 .../by-name/sw/swift-certificates/package.nix | 76 +++++++++++++++++++
 2 files changed, 81 insertions(+)
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake
 create mode 100644 pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/package.nix

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake b/pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake
new file mode 100644
index 000000000000..702338ff038b
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/files/SwiftCertificatesConfig.cmake
@@ -0,0 +1,5 @@
+add_library(X509 @buildType@ IMPORTED)
+set_target_properties(X509 PROPERTIES
+    IMPORTED_LOCATION "@lib@/lib/${CMAKE_@buildType@_LIBRARY_PREFIX}X509${CMAKE_@buildType@_LIBRARY_SUFFIX}"
+    INTERFACE_INCLUDE_DIRECTORIES "@include@/lib/swift/@swiftPlatform@"
+)
diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/package.nix
new file mode 100644
index 000000000000..7ea70f784983
--- /dev/null
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift-certificates/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  cmake,
+  fetchFromGitHub,
+  gitUpdater,
+  ninja,
+  stdenv,
+  swift,
+  swift-asn1,
+  swift-crypto,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "swift-certificates";
+  version = "1.19.4";
+
+  outputs = [
+    "out"
+    "dev"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "apple";
+    repo = "swift-certificates";
+    tag = finalAttrs.version;
+    hash = "sha256-8I7/JAcGYrk22DymtlM2aiFXlQc3OijBAGL3DtoJWTE=";
+  };
+
+  postPatch = ''
+    substituteInPlace cmake/modules/SwiftSupport.cmake \
+      --replace-fail 'ARCHIVE DESTINATION lib/''${swift}/''${swift_os}' 'ARCHIVE DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+      --replace-fail 'LIBRARY DESTINATION lib/''${swift}/''${swift_os}' 'LIBRARY DESTINATION ''${CMAKE_INSTALL_LIBDIR}' \
+      --replace-fail 'RUNTIME DESTINATION bin' 'RUNTIME DESTINATION ''${CMAKE_INSTALL_BINDIR}' \
+      --replace-fail '    DESTINATION lib' "DESTINATION ''${!outputInclude}/lib"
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
+  buildInputs = [
+    swift-asn1
+    swift-crypto
+  ];
+
+  postInstall = ''
+    # Install CMake config file for the Swift Certificates library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftCertificates"
+    substitute ${./files/SwiftCertificatesConfig.cmake} "''${!outputDev}/lib/cmake/SwiftCertificates/SwiftCertificatesConfig.cmake" \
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
+    homepage = "https://github.com/apple/swift-certificates";
+    description = "An implementation of X.509 for Swift";
+    platforms = lib.platforms.darwin ++ lib.platforms.linux;
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.swift ];
+  };
+})
