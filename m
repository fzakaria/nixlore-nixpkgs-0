From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/82] swift.tests.swift-testing: enable on Darwin
Date: Wed, 14 Oct 2026 12:57:19 +0000
Message-ID: <574002.patch.f7a65b256f71@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/f7a65b256f716341eeed380c14c7ee745b741dfb
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift Testing requires at least macOS 10.15, which is well below our
required deployment target, so we can hardcode it.
---
 .../swift/by-name/sw/swift/tests/swift-testing/package.nix  | 6 ------
 .../by-name/sw/swift/tests/swift-testing/src/Package.swift  | 1 +
 2 files changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
index a320da544018..280bc7615eae 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
@@ -1,5 +1,4 @@
 {
-  lib,
   swift,
   swiftpm,
   stdenv,
@@ -24,9 +23,4 @@ stdenv.mkDerivation {
   '';
 
   __structuredAttrs = true;
-
-  meta.badPlatforms = [
-    # This test won’t work on Darwin until XCTest is modified to work on Darwin without requiring Xcode.
-    lib.systems.inspect.patterns.isDarwin
-  ];
 }
diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/src/Package.swift b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/src/Package.swift
index e707f58c6b29..d7ff6623a0e6 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/src/Package.swift
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/src/Package.swift
@@ -4,6 +4,7 @@ import PackageDescription
 
 let package = Package(
     name: "test-swift-testing",
+    platforms: [.macOS("10.15")],
     products: [
         .library(name: "test-swift-testing", type: .dynamic, targets: ["test-swift-testing"])
     ],
