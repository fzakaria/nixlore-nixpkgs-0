From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] swiftPackages_ng.swift: add passthru properties for compatibility
Date: Sun, 30 Aug 2026 03:43:16 +0000
Message-ID: <557896.patch.a1ba3b7654c1@nixpkgs.nixlore.dev>
In-Reply-To: <557896@nixpkgs.nixlore.dev>
References: <557896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557896/commits/a1ba3b7654c1c4e4021d944f0ad13732784fef5a
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../swift_ng/by-name/sw/swift/package.nix          | 14 ++++++++++++++
 1 file changed, 14 insertions(+)

diff --git a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
index a195f9429a4b..82be17612d68 100644
--- a/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift_ng/by-name/sw/swift/package.nix
@@ -228,6 +228,20 @@ stdenv.mkDerivation (finalAttrs: {
       inherit callPackage;
       directory = ./tests;
     };
+
+    # Swift libraries are installed in `lib` to make it easier to use Nixpkgs tooling with them.
+    swiftLibSubdir = "lib";
+    swiftStaticLibSubdir = "lib";
+
+    # Our toolchain builds install modules in `lib/swift/<platform>`, which matches what upstream toolchains do.
+    swiftModuleSubdir = "lib/swift/${stdenv.hostPlatform.swift.platform}";
+    swiftStaticModuleSubdir = "lib/swift_static/${stdenv.hostPlatform.swift.platform}";
+
+    # Legacy aliases for the old Swift packaging. These should eventually be removed.
+    swift = finalAttrs.finalPackage;
+    swiftArch = stdenv.hostPlatform.swift.arch;
+    swiftDriver = lib.warn "'swiftDriver' has been renamed to 'swift-driver'" finalAttrs.passthru.swift-driver;
+    swiftOs = stdenv.hostPlatform.swift.platform;
   };
 
   meta = {
