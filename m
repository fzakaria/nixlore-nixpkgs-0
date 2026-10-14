From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/82] swiftPackages.swift-foundation: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Wed, 14 Oct 2026 12:57:49 +0000
Message-ID: <574002.patch.a74ab7b7ec59@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/a74ab7b7ec5938d4de2fd68e252df3f63ea5404a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/sw/swift-foundation/package.nix   | 31 +++++++++----------
 1 file changed, 14 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-foundation/package.nix
index 3b2bc93a6368..11b0257ecaad 100644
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
@@ -85,7 +92,7 @@ stdenv.mkDerivation (finalAttrs: {
     runHook postInstall
   '';
 
-  postInstall = (
+  postInstall =
     lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
       moveToOutput lib/swift/host "''${!outputDev}"
       moveToOutput lib/swift/_FoundationCShims "''${!outputDev}"
@@ -97,25 +104,15 @@ stdenv.mkDerivation (finalAttrs: {
       substitute ${./files/SwiftFoundationConfig.cmake} "''${!outputDev}/lib/cmake/SwiftFoundation/SwiftFoundationConfig.cmake" \
         --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
         --replace-fail '@dev@' "''${!outputDev}" \
-        --replace-fail '@lib@' "''${!outputLib}" \
-        --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
+        --replace-fail '@swiftPlatform@' ${swiftPlatform}
 
-      # Copy the _FoundationCollections module. It’s not installed by default.
-      moduleDir=''${!outputDev}/lib/swift/${stdenv.hostPlatform.swift.platform}/_FoundationCollections.swiftmodule
-      mkdir -p "$moduleDir"
-      cp swift/_FoundationCollections.swiftmodule "$moduleDir/${stdenv.hostPlatform.swift.triple}.swiftmodule"
+      moveToOutput lib/swift/${swiftPlatform} "''${!outputDev}"
     ''
     + lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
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
+      # In spite of fixUnhelpfulCmakeRpathsHook, CMake still strips the ICU rpath.
+      patchelf "$out/lib/libFoundationInternationalization.so" \
+        --add-rpath ${lib.escapeShellArg (lib.getLib darwin.ICU)}/lib
+    '';
 
   __structuredAttrs = true;
 
