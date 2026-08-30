From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 013/100] swiftPackages_ng: add bootstrap helper
Date: Sun, 30 Aug 2026 03:42:34 +0000
Message-ID: <557896.patch.ce1a8b6683b3@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/ce1a8b6683b3470187d1aae7e0239ea005214a93
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The Swift bootstrap process requires building the Swift compiler several
times. Upstream Swift does this all in the the Swift build process, but
we want to manage it with Nix instead. Doing it in Nix gives us more
control over what it links against and will allow the stdlib to built
separate from the compiler. It will also allow us to take the Swift 6.2
compiler and use it to bootstrap future versions of Swift.

Additionally, the build crashes in `swift-frontend` on Darwin when using
the bootstrapping mode, so it can’t be used anyway. Fortunately, the C++
compiler does work after some patching. It’s brittle, but it can build
everything needed to build a more functional Swift bootstrap compiler.
---
 pkgs/top-level/swift-packages.nix | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/pkgs/top-level/swift-packages.nix b/pkgs/top-level/swift-packages.nix
index f719950fd84f..172141aac597 100644
--- a/pkgs/top-level/swift-packages.nix
+++ b/pkgs/top-level/swift-packages.nix
@@ -4,6 +4,25 @@ let
   swift_sources_6_2 = builtins.fromJSON (
     builtins.readFile ../development/compilers/swift_ng/sources-6.2.json
   );
+
+  mkBootstrapSwiftPackages =
+    {
+      lib,
+      bootstrapStage,
+      buildSwiftPackages,
+      swiftPackages,
+      swift_release ? null,
+      swift_sources ? null,
+    }:
+    swiftPackages.overrideScope (
+      final: prev:
+      {
+        inherit bootstrapStage buildSwiftPackages;
+        swift = prev.swift.override { swift-corelibs-libdispatch = null; };
+      }
+      // lib.optionalAttrs (swift_release != null) { inherit swift_release; }
+      // lib.optionalAttrs (swift_sources != null) { inherit swift_sources; }
+    );
 in
 
 {
