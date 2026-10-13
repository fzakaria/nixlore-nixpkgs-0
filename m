From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/54] swiftPackages.swift-foundation: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Tue, 13 Oct 2026 03:50:24 +0000
Message-ID: <573476.patch.f7aab8eb98fc@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/f7aab8eb98fc007f35ac25433b0b01b8ac7c671f
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/swift-foundation/package.nix   | 57 +++++++++----------
 1 file changed, 26 insertions(+), 31 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
index 3b2bc93a6368..d56241469469 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
@@ -2,7 +2,9 @@
   lib,
   cmake,
   createToolchainStubsHook,
+  darwin,
   fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
   ninja,
   patchesForVersion,
   stdenv,
@@ -14,6 +16,10 @@
   swift_sources,
 }:
 
+let
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
+in
+
 stdenv.mkDerivation (finalAttrs: {
   pname = "swift-foundation";
   version = swift_release;
@@ -53,6 +59,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     cmake
+    fixUnhelpfulCmakeRpathsHook
     ninja
     swift-minimal
   ]
@@ -85,37 +92,25 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = (
-    lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      moveToOutput lib/swift/host "''${!outputDev}"
-      moveToOutput lib/swift/_FoundationCShims "''${!outputDev}"
-
-      rmdir "''${!outputDev}/include"
-
-      # Install CMake config file for the Swift Foundation library.
-      mkdir -p "''${!outputDev}/lib/cmake/SwiftFoundation"
-      substitute ${./files/SwiftFoundationConfig.cmake} "''${!outputDev}/lib/cmake/SwiftFoundation/SwiftFoundationConfig.cmake" \
-        --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
-        --replace-fail '@dev@' "''${!outputDev}" \
-        --replace-fail '@lib@' "''${!outputLib}" \
-        --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
-
-      # Copy the _FoundationCollections module. It’s not installed by default.
-      moduleDir=''${!outputDev}/lib/swift/${stdenv.hostPlatform.swift.platform}/_FoundationCollections.swiftmodule
-      mkdir -p "$moduleDir"
-      cp swift/_FoundationCollections.swiftmodule "$moduleDir/${stdenv.hostPlatform.swift.triple}.swiftmodule"
-    ''
-    + lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
-      # Make sure Swift Foundation has an rpath pointing at the stdlib (since it is installed outside of it).
-      for so in FoundationEssentials FoundationInternationalization; do
-        patchelf --add-rpath ${
-          lib.escapeShellArg (
-            lib.makeSearchPathOutput "out" "lib/swift/${stdenv.hostPlatform.swift.platform}" [ swift-minimal ]
-          )
-        } "$out/lib/lib$so${stdenv.hostPlatform.extensions.sharedLibrary}"
-      done
-    ''
-  );
+  postInstall = lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
+    moveToOutput lib/swift/host "''${!outputDev}"
+    moveToOutput lib/swift/_FoundationCShims "''${!outputDev}"
+
+    rmdir "''${!outputDev}/include"
+
+    # Install CMake config file for the Swift Foundation library.
+    mkdir -p "''${!outputDev}/lib/cmake/SwiftFoundation"
+    substitute ${./files/SwiftFoundationConfig.cmake} "''${!outputDev}/lib/cmake/SwiftFoundation/SwiftFoundationConfig.cmake" \
+      --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
+      --replace-fail '@dev@' "''${!outputDev}" \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform}
+
+    moveToOutput lib/swift/${swiftPlatform} "''${!outputDev}"
+
+    # In spite of fixUnhelpfulCmakeRpathsHook, CMake still strips the ICU rpath.
+    patchelf "$out/lib/libFoundationInternationalization.so" \
+      --add-rpath ${lib.escapeShellArg (lib.getLib darwin.ICU)}/lib
+  '';
 
   __structuredAttrs = true;
 
