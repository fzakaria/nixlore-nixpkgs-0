From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] swiftPackages_ng.swift: warn on use of deprecated aliases
Date: Sun, 30 Aug 2026 03:43:54 +0000
Message-ID: <557896.patch.b34706c1cfc0@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/b34706c1cfc026fb655f3adf92fab11c2119ce5d
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../compilers/swift_ng/by-name/sw/swift/package.nix  | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index 82be17612d68..5d9d5eabcdc2 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  config,
   apple-sdk_14,
   apple-sdk_26,
   callPackage,
@@ -236,12 +237,13 @@ stdenv.mkDerivation (finalAttrs: {
     # Our toolchain builds install modules in `lib/swift/<platform>`, which matches what upstream toolchains do.
     swiftModuleSubdir = "lib/swift/${stdenv.hostPlatform.swift.platform}";
     swiftStaticModuleSubdir = "lib/swift_static/${stdenv.hostPlatform.swift.platform}";
-
+  }
+  // lib.optionalAttrs config.allowAliases {
     # Legacy aliases for the old Swift packaging. These should eventually be removed.
-    swift = finalAttrs.finalPackage;
-    swiftArch = stdenv.hostPlatform.swift.arch;
-    swiftDriver = lib.warn "'swiftDriver' has been renamed to 'swift-driver'" finalAttrs.passthru.swift-driver;
-    swiftOs = stdenv.hostPlatform.swift.platform;
+    swift = lib.warnOnInstantiate "`swift` is an alias for this (`swift`) package. Just use it directly." finalAttrs.finalPackage;
+    swiftArch = lib.warnOnInstantiate "'swiftArch' is an alias for 'stdenv.hostPlatform.swift.arch'." stdenv.hostPlatform.swift.arch;
+    swiftDriver = lib.warnOnInstantiate "'swiftDriver' has been renamed to 'swift-driver'" finalAttrs.passthru.swift-driver;
+    swiftOs = lib.warnOnInstantiate "'swiftOs' is an alias for 'stdenv.hostPlatform.swift.platform'." stdenv.hostPlatform.swift.platform;
   };
 
   meta = {
