From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] swiftPackages_ng.swift: include Foundation in the toolchain
Date: Sun, 30 Aug 2026 03:42:44 +0000
Message-ID: <557896.patch.69368615c46b@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/69368615c46be241983aeaba3022d046c0deb9c6
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift_ng/by-name/sw/swift/package.nix     | 19 +++++++++++++++++++
 pkgs/top-level/swift-packages.nix             |  8 +++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index b666adbec16e..1ab3aaf5676e 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -4,7 +4,10 @@
   apple-sdk_26,
   llvmPackages_upstream,
   stdenv,
+  swift-corelibs-foundation,
   swift-corelibs-libdispatch,
+  swift-foundation,
+  swift-foundation-icu,
   swiftc,
   symlinkJoin,
   swift_release,
@@ -25,6 +28,10 @@ let
       swiftc.out
       swiftc.dev
     ]
+    ++ lib.optionals (stdenv.hostPlatform.isDarwin && swift-foundation != null) [
+      # Needed for FoundationMacros, which is otherwise not part of the SDK on Darwin.
+      swift-foundation.out
+    ]
     ++ lib.optionals (!stdenv.hostPlatform.isDarwin) (
       lib.optionals (swift-corelibs-libdispatch != null) [
         swift-corelibs-libdispatch.out
@@ -32,6 +39,13 @@ let
         swift-corelibs-libdispatch-no-overlay.out
         swift-corelibs-libdispatch-no-overlay.dev
       ]
+      ++ lib.optionals (swift-foundation != null) [
+        swift-corelibs-foundation.out
+        swift-corelibs-foundation.dev
+        swift-foundation-icu.out
+        swift-foundation.dev
+        swift-foundation.out
+      ]
     );
   };
 
@@ -72,6 +86,11 @@ stdenv.mkDerivation (finalAttrs: {
         swift-corelibs-libdispatch-no-overlay.out
         swift-corelibs-libdispatch.out
       ]
+      ++ lib.optionals (swift-foundation != null) [
+        swift-corelibs-foundation.out
+        swift-foundation-icu.out
+        swift-foundation.out
+      ]
     );
 
   buildCommand = ''
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 9e1262f3d320..01e9da472dcb 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -18,7 +18,12 @@ let
       final: prev:
       {
         inherit bootstrapStage buildSwiftPackages;
-        swift = prev.swift.override { swift-corelibs-libdispatch = null; };
+        swift = prev.swift.override (
+          {
+            swift-corelibs-libdispatch = null;
+            swift-foundation = null;
+          }
+        );
       }
       // lib.optionalAttrs (swift_release != null) { inherit swift_release; }
       // lib.optionalAttrs (swift_sources != null) { inherit swift_sources; }
@@ -75,6 +80,7 @@ makeScopeWithSplicing' {
 
       swift-minimal = self.swift.override {
         swift-corelibs-libdispatch = null;
+        swift-foundation = null;
       };
 
       swift_sources = swift_sources_6_2;
