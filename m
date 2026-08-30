From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] swiftPackages_ng.swift: propagate 26.x SDK when macros are supported
Date: Sun, 30 Aug 2026 03:42:36 +0000
Message-ID: <557896.patch.246541b9f753@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/246541b9f75352d66ac8f32424bed4436a038017
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift_ng/by-name/sw/swift/package.nix           | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 22c6a496eae9..84bc5e36e17f 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   apple-sdk_14,
+  apple-sdk_26,
   llvmPackages_upstream,
   stdenv,
   swift-corelibs-libdispatch,
@@ -10,7 +11,8 @@
 }:
 
 let
-  propagated-sdk = apple-sdk_14;
+  # Need to use an older SDK if `swiftc` does not support macros.
+  propagated-sdk = if swiftc.supportsMacros then apple-sdk_26 else apple-sdk_14;
 
   # `out` and `dev` are merged because that’s what Swift expects.
   outLinks = symlinkJoin {
