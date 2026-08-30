From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] swiftPackages_ng.swift: correctly propagate libdispatch
Date: Sun, 30 Aug 2026 03:42:39 +0000
Message-ID: <557896.patch.06be068d169c@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/06be068d169cf0d7d02d10da92f5426d474a31d2
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift overlay for libdispatch does not include the non-Swift shared
libraries. These need to be included in the toolchain in addition to the
Swift overlay and its module.
---
 .../compilers/swift_ng/by-name/sw/swift/package.nix        | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 84bc5e36e17f..b666adbec16e 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -14,6 +14,10 @@ let
   # Need to use an older SDK if `swiftc` does not support macros.
   propagated-sdk = if swiftc.supportsMacros then apple-sdk_26 else apple-sdk_14;
 
+  # The toolchain needs to propagate libdispatch with and without the Swift overlay to make sure it propagates
+  # both the non-Swift shared libraries and the Swift overlay shared library.
+  swift-corelibs-libdispatch-no-overlay = swift-corelibs-libdispatch.override { useSwift = false; };
+
   # `out` and `dev` are merged because that’s what Swift expects.
   outLinks = symlinkJoin {
     name = "swift" + lib.removePrefix "swiftc" (lib.getName swiftc) + "-${swift_release}-out";
@@ -25,6 +29,8 @@ let
       lib.optionals (swift-corelibs-libdispatch != null) [
         swift-corelibs-libdispatch.out
         swift-corelibs-libdispatch.dev
+        swift-corelibs-libdispatch-no-overlay.out
+        swift-corelibs-libdispatch-no-overlay.dev
       ]
     );
   };
@@ -63,6 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     lib.optionals stdenv.targetPlatform.isDarwin [ propagated-sdk ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) (
       lib.optionals (swift-corelibs-libdispatch != null) [
+        swift-corelibs-libdispatch-no-overlay.out
         swift-corelibs-libdispatch.out
       ]
     );
