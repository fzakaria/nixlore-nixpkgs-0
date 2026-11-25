From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] swiftPackages.swiftc: disable LTO when Nixpkgs Clang newer than LLD
Date: Wed, 25 Nov 2026 17:58:23 +0000
Message-ID: <593194.patch.3c685c950c6f@nixpkgs.nixlore.dev>
In-Reply-To: <593194@nixpkgs.nixlore.dev>
References: <593194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593194/commits/3c685c950c6f94b2c406dbbc63e97885e80ba36c
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using LLD from Nixpkgs with Swift crashes during LTO. Using the Swift
LLVM fork’s LLD with Clang from Nixpgks fails due to invalid bitcode.
Only use LTO (and LLD) when the Swift LLVM fork’s version is at least as
new as the one in Nixpkgs, which should support upstream’s bitcode plus
whatever changes have been made to support Swift.
---
 .../compilers/swift/by-name/sw/swiftc/package.nix  | 14 +++++++++++++-
 1 file changed, 13 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index f73776fdc387..de14526210b4 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -13,6 +13,7 @@
   libuuid,
   libxml2,
   llvmPackages,
+  llvmPackages_upstream,
   llvm_libtool,
   ninja_1_11,
   patchesForVersion,
@@ -73,6 +74,17 @@ let
   # Swift 6.2.4 requires different settings and disables LTO to improve build times.
   isBootstrapToolchain62 = lib.versions.majorMinor swift_release == "6.2";
 
+  enableLTO =
+    let
+      swiftLlvmMajor = lib.versions.major llvmPackages.release_version;
+      upstreamLlvmMajor = lib.versions.major llvmPackages_upstream.release_version;
+    in
+    # LTO requires using LLD from the Swift LLVM fork, but the fork’s LLVM version needs to be at least as new as the
+    # default LLVM version in Nixpkgs. Otherwise, Clang may generate bitcode it does not understand.
+    lib.versionAtLeast swiftLlvmMajor upstreamLlvmMajor
+    # Disable LTO when building the bootstrap toolchain.
+    && !isBootstrapToolchain62;
+
   # SDK versions past 14.x don’t work with the c++-based bootstrap compiler due to unconditionally exposing macros.
   build-sdk =
     if bootstrapStage == 2 then
@@ -299,7 +311,7 @@ stdenv.mkDerivation (finalAttrs: {
       (lib.cmakeBool "SWIFT_ENABLE_RUNTIME_MODULE" true)
       (lib.cmakeBool "SWIFT_STDLIB_ENABLE_STRICT_AVAILABILITY" true)
     ]
-    ++ lib.optionals (!isBootstrapToolchain62) (
+    ++ lib.optionals enableLTO (
       [
         # Build Swift with LTO for better performance. Only enable it for tools. The stdlib will enable it separately.
         (lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin")
