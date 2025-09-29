From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/24] swiftPackages.swiftpm: add bootstrap derivations for new dependencies
Date: Mon, 29 Sep 2025 20:20:00 +0000
Message-ID: <447292.patch.4744337c52d0@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/4744337c52d0906d38f51b6a174ef0cb3b1252e6
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift/swiftpm/cmake-glue.nix    | 10 +++++++
 .../compilers/swift/swiftpm/default.nix       | 30 +++++++++++++++++++
 2 files changed, 40 insertions(+)

diff --git a/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix b/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix
index 1f07ed1838ed..c4dfea8bafee 100644
--- a/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix
+++ b/pkgs/development/compilers/swift/swiftpm/cmake-glue.nix
@@ -89,4 +89,14 @@ lib.mapAttrs mkInstallScript {
     add_library(Crypto SHARED IMPORTED)
     set_property(TARGET Crypto PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libCrypto@sharedLibExt@")
   '';
+
+  SwiftASN1 = ''
+    add_library(SwiftASN1 SHARED IMPORTED)
+    set_property(TARGET SwiftASN1 PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libSwiftASN1@sharedLibExt@")
+  '';
+
+  SwiftCertificates = ''
+    add_library(SwiftCertificates SHARED IMPORTED)
+    set_property(TARGET SwiftCertificates PROPERTY IMPORTED_LOCATION "@out@/lib/swift/@swiftOs@/libCertificates@sharedLibExt@")
+  '';
 }
diff --git a/pkgs/development/compilers/swift/swiftpm/default.nix b/pkgs/development/compilers/swift/swiftpm/default.nix
index ff9d1d97ab6f..b6bc0686b0ba 100644
--- a/pkgs/development/compilers/swift/swiftpm/default.nix
+++ b/pkgs/development/compilers/swift/swiftpm/default.nix
@@ -101,6 +101,8 @@ let
           + lib.optionalString stdenv.hostPlatform.isDarwin ''
             # On Darwin only, Swift uses arm64 as cpu arch.
             if [ -e cmake/modules/SwiftSupport.cmake ]; then
+              # At least in swift-asn1, this has been removed and the module uses the full target triple as the name
+              # (https://github.com/apple/swift-asn1/pull/103)
               substituteInPlace cmake/modules/SwiftSupport.cmake \
                 --replace '"aarch64" PARENT_SCOPE' '"arm64" PARENT_SCOPE'
             fi
@@ -331,6 +333,32 @@ let
     '';
   };
 
+  swift-asn1 = mkBootstrapDerivation {
+    name = "swift-asn1";
+    src = generated.sources.swift-asn1;
+
+    postInstall =
+      cmakeGlue.SwiftASN1
+      + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+        # SwiftASN1 uses the full target triple as the name of the swiftmodule
+        # (https://github.com/apple/swift-asn1/pull/103)
+        mkdir -p $out/${swiftModuleSubdir}
+        cp swift/*.swift{module,doc} $out/${swiftModuleSubdir}/
+      '';
+  };
+
+  swift-certificates = mkBootstrapDerivation {
+    name = "swift-certificates";
+    src = generated.sources.swift-certificates;
+
+    buildInputs = [
+      swift-asn1
+      swift-crypto
+    ];
+
+    postInstall = cmakeGlue.SwiftCertificates;
+  };
+
   # Build a bootrapping swiftpm using CMake.
   swiftpm-bootstrap = mkBootstrapDerivation (
     commonAttrs
@@ -341,6 +369,8 @@ let
         llbuild
         sqlite
         swift-argument-parser
+        swift-asn1
+        swift-certificates
         swift-collections
         swift-crypto
         swift-driver
