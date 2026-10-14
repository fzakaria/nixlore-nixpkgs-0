From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/82] swiftPackages.swift-corelibs-foundation: migrate to `fixUnhelpfulCmakeRpathsHook`
Date: Wed, 14 Oct 2026 12:57:38 +0000
Message-ID: <574002.patch.29179eff391e@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/29179eff391e947558709b455dd0165181a7f2ae
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../sw/swift-corelibs-foundation/package.nix   | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
index b95d9de2145b..62d189031707 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-corelibs-foundation/package.nix
@@ -3,7 +3,9 @@
   cmake,
   createToolchainStubsHook,
   curl,
+  darwin,
   fetchFromGitHub,
+  fixUnhelpfulCmakeRpathsHook,
   libxml2,
   ninja,
   stdenv,
@@ -45,6 +47,7 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     cmake
     createToolchainStubsHook
+    fixUnhelpfulCmakeRpathsHook
     ninja
     swift-minimal
   ];
@@ -68,10 +71,10 @@ stdenv.mkDerivation (finalAttrs: {
       --replace-fail '@lib@' "''${!outputLib}" \
       --replace-fail '@swiftPlatform@' ${stdenv.hostPlatform.swift.platform}
   ''
+  # Make sure swift-corelibs-foundation has an rpath pointing at the stdlib (since it is installed outside of it)
+  # as well as to Dispatch and Swift Foundation. Also do the same for `plutil`.
   + lib.optionalString (stdenv.hostPlatform.isElf && !stdenv.hostPlatform.isStatic) ''
-    # Make sure swift-corelibs-foundation has an rpath pointing at the stdlib (since it is installed outside of it)
-    # as well as to Dispatch and Swift Foundation. Also do the same for `plutil`.
-    for f in "$out/bin/plutil" "$out/lib/libFoundation${stdenv.hostPlatform.extensions.sharedLibrary}"; do
+    for f in "$out/bin/plutil" "$out/lib"/*${stdenv.hostPlatform.extensions.sharedLibrary}; do
       patchelf --add-rpath ${
         lib.escapeShellArg (
           lib.makeSearchPathOutput "out" "lib/swift/${stdenv.hostPlatform.swift.platform}" [ swift-minimal ]
@@ -80,6 +83,9 @@ stdenv.mkDerivation (finalAttrs: {
       patchelf --add-rpath ${
         lib.escapeShellArg (
           lib.makeLibraryPath [
+            curl
+            darwin.ICU
+            libxml2
             # Need both for the Swift and non-Swift shared libraries
             swift-corelibs-libdispatch
             (swift-corelibs-libdispatch.override { useSwift = false; })
@@ -88,12 +94,6 @@ stdenv.mkDerivation (finalAttrs: {
         )
       } "$f"
     done
-    patchelf --add-rpath ${
-      lib.escapeShellArg (lib.makeLibraryPath [ curl ])
-    } "$out/lib/libFoundationNetworking${stdenv.hostPlatform.extensions.sharedLibrary}"
-    patchelf --add-rpath ${
-      lib.escapeShellArg (lib.makeLibraryPath [ libxml2 ])
-    } "$out/lib/libFoundationXML${stdenv.hostPlatform.extensions.sharedLibrary}"
   '';
 
   inherit doInstallCheck;
