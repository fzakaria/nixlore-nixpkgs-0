From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 37/82] swiftPackages.swift-corelibs-libdispatch: migrate to `createToolchainStubsHook`
Date: Wed, 14 Oct 2026 12:57:43 +0000
Message-ID: <574002.patch.82bb5feaceaf@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/82bb5feaceafc9952d2a41314175fd81263bc528
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-corelibs-libdispatch/package.nix       | 13 +++++++++++--
 .../compilers/swift/by-name/sw/swift/package.nix    |  2 --
 2 files changed, 11 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix
index 997f1ca98120..2b68d7455f7f 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-libdispatch/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   cmake,
+  createToolchainStubsHook,
   fetchFromGitHub,
   lld,
   ninja,
@@ -27,6 +28,8 @@ let
       lib.escapeShellArg (lib.getDev swift-corelibs-libdispatch-no-overlay)
     else
       placeholder "dev";
+
+  swiftPlatform = stdenv.hostPlatform.swift.platform;
 in
 
 stdenv.mkDerivation (finalAttrs: {
@@ -70,7 +73,10 @@ stdenv.mkDerivation (finalAttrs: {
     cmake
     ninja
   ]
-  ++ lib.optionals useSwift [ swift-minimal ]
+  ++ lib.optionals useSwift [
+    createToolchainStubsHook
+    swift-minimal
+  ]
   ++ lib.optionals stdenv.hostPlatform.isWindows [ lld ];
 
   postInstall = ''
@@ -82,7 +88,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "''${!outputDev}/lib/cmake/dispatch"
     substitute ${./files/dispatchConfig.cmake} "''${!outputDev}/lib/cmake/dispatch/dispatchConfig.cmake" \
       --replace-fail '@buildType@' ${if stdenv.hostPlatform.isStatic then "STATIC" else "SHARED"} \
-      --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform} \
+      --replace-fail '@swiftPlatform@' ${swiftPlatform} \
       --replace-fail '@lib@' ${swift-corelibs-libdispatch-no-overlay-lib} \
       --replace-fail '@dev@' ${swift-corelibs-libdispatch-no-overlay-dev} \
       --replace-fail '@out-swift@' "$out" \
@@ -106,6 +112,9 @@ stdenv.mkDerivation (finalAttrs: {
     + lib.optionalString stdenv.hostPlatform.isElf ''
       dylib="''${!outputLib}/lib/libswiftDispatch${stdenv.hostPlatform.extensions.sharedLibrary}"
       patchelf --add-rpath ${swift-corelibs-libdispatch-no-overlay-lib}/lib "$dylib"
+
+      # Link libdispatch and libBlocksRuntime into the toolchain because it’s expected to be there.
+      ln -s ${swift-corelibs-libdispatch-no-overlay-lib}/lib/* "''${!outputDev}/lib/swift/${swiftPlatform}"
     ''
   );
 
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index e471ca886379..9f5156f440b8 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -62,9 +62,7 @@ let
     ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) (
       lib.optionals (swift-corelibs-libdispatch != null) [
-        swift-corelibs-libdispatch.out
         swift-corelibs-libdispatch.dev
-        swift-corelibs-libdispatch-no-overlay.out
         swift-corelibs-libdispatch-no-overlay.dev
       ]
       ++ lib.optionals (swift-foundation != null) [
