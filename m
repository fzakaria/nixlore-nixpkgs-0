From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.stdlib: disable LTO on aarch64-linux
Date: Wed, 04 Nov 2026 23:57:20 +0000
Message-ID: <583385.patch.de0258e61715@nixpkgs.nixlore.dev>
In-Reply-To: <583385@nixpkgs.nixlore.dev>
References: <583385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583385/commits/de0258e617153caa4a92fbabb93c0e4a69235087
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Building the Swift stdlib with LTO results in compiler crashes on
aarch64-linux. e.g., https://hydra.nixos.org/build/351734944
---
 .../compilers/swift/by-name/st/stdlib/package.nix          | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
index fe0c9da733f7..e510eb16bc04 100644
--- a/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
+++ b/pkgs/development/compilers/swift/by-name/st/stdlib/package.nix
@@ -12,8 +12,11 @@ let
   swiftPlatform = stdenv.hostPlatform.swift.platform;
   libraryExtension = stdenv.hostPlatform.extensions.library;
 
-  # Swift 6.2 is used as a bootstrap compiler. Disable LTO for its stdlib to improve build time.
-  enableLTO = lib.versions.majorMinor swift_release != "6.2";
+  enableLTO =
+    # Swift 6.2 is used as a bootstrap compiler. Disable LTO for its stdlib to improve build time.
+    lib.versions.majorMinor swift_release != "6.2"
+    # Enabling LTO in the stdlib causes `swiftc` to crash in the `MandatoryAllocBoxToStack` pass on aarch64-linux
+    && !(stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64);
   toolLTO = lib.cmakeFeature "SWIFT_TOOLS_ENABLE_LTO" "thin";
 in
 (swiftc.override {
