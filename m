From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] swiftPackages.stdlib: disable LTO when Nixpkgs Clang newer than LLD
Date: Wed, 25 Nov 2026 17:58:22 +0000
Message-ID: <593194.patch.08d6bf4c591b@nixpkgs.nixlore.dev>
In-Reply-To: <593194@nixpkgs.nixlore.dev>
References: <593194@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593194/commits/08d6bf4c591b08925169fb155479feb260c8d1ef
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
 .../compilers/swift/by-name/st/stdlib/package.nix        | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
index e510eb16bc04..5a95fc539a11 100644
--- a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
+++ b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
@@ -13,8 +13,15 @@ let
   libraryExtension = stdenv.hostPlatform.extensions.library;
 
   enableLTO =
+    let
+      swiftLlvmMajor = lib.versions.major llvmPackages.release_version;
+      upstreamLlvmMajor = lib.versions.major llvmPackages_upstream.release_version;
+    in
+    # LTO requires using LLD from the Swift LLVM fork, but the fork’s LLVM version needs to be at least as new as the
+    # default LLVM version in Nixpkgs. Otherwise, Clang may generate bitcode it does not understand.
+    lib.versionAtLeast swiftLlvmMajor upstreamLlvmMajor
     # Swift 6.2 is used as a bootstrap compiler. Disable LTO for its stdlib to improve build time.
-    lib.versions.majorMinor swift_release != "6.2"
+    && lib.versions.majorMinor swift_release != "6.2"
     # Enabling LTO in the stdlib causes `swiftc` to crash in the `MandatoryAllocBoxToStack` pass on aarch64-linux
     && !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   toolLTO = lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin";
