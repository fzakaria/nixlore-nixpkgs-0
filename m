From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] swiftPackages_ng.swift: include the Swift compiler driver in the toolchain
Date: Sun, 30 Aug 2026 03:42:49 +0000
Message-ID: <557896.patch.ed25aa9d7cdb@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/ed25aa9d7cdb13c735054fc62b54c9856ab001e4
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift_ng/by-name/sw/swift/package.nix        | 16 +++++++++++++++-
 pkgs/top-level/swift-packages.nix                | 11 +++++++++++
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 1ab3aaf5676e..b090cfe4203f 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -6,6 +6,7 @@
   stdenv,
   swift-corelibs-foundation,
   swift-corelibs-libdispatch,
+  swift-driver,
   swift-foundation,
   swift-foundation-icu,
   swiftc,
@@ -28,6 +29,11 @@ let
       swiftc.out
       swiftc.dev
     ]
+    ++ lib.optionals (swift-driver != null) [
+      swift-driver.out
+      swift-driver.dev
+      swift-driver.lib
+    ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && swift-foundation != null) [
       # Needed for FoundationMacros, which is otherwise not part of the SDK on Darwin.
       swift-foundation.out
@@ -125,6 +131,14 @@ stdenv.mkDerivation (finalAttrs: {
       fi
     done
 
+    # Make sure `swift` and `swiftc` point to `swift-driver` if present.
+    if [ -e "$out/bin/swift-driver" ]; then
+      for exe in swift swiftc; do
+        rm -f "$out/bin/$exe"
+        ln -s swift-driver "$out/bin/$exe"
+      done
+    fi
+
     # Propagated inputs in `$dev/nix-support` have to be substituted to use this derivation instead of swiftc.
     for f in "$out/nix-support/"*; do
       orig=$(readlink "$f")
@@ -147,7 +161,7 @@ stdenv.mkDerivation (finalAttrs: {
   __structuredAttrs = true;
 
   passthru = {
-    inherit swiftc;
+    inherit swiftc swift-driver;
   };
 
   meta = {
diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index 01e9da472dcb..5f053304fae6 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -23,8 +23,18 @@ let
             swift-corelibs-libdispatch = null;
             swift-foundation = null;
           }
+          # Swift Driver is required when building the compiler’s Swift Syntax in the final toolchain.
+          # Otherwise, symbols are stripped from it that are needed to build Swift Testing.
+          // lib.optionalAttrs (bootstrapStage == 0) {
+            swift-driver = null;
+          }
         );
       }
+      // lib.optionalAttrs (bootstrapStage != 2) {
+        swift-driver = prev.swift-driver.overrideAttrs (old: {
+          pname = "early-${old.pname}";
+        });
+      }
       // lib.optionalAttrs (swift_release != null) { inherit swift_release; }
       // lib.optionalAttrs (swift_sources != null) { inherit swift_sources; }
     );
@@ -80,6 +90,7 @@ makeScopeWithSplicing' {
 
       swift-minimal = self.swift.override {
         swift-corelibs-libdispatch = null;
+        swift-driver = null;
         swift-foundation = null;
       };
 
