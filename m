From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/54] swift.tests.swift-testing: enable on Darwin
Date: Tue, 13 Oct 2026 03:49:57 +0000
Message-ID: <573476.patch.83728004fb50@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/83728004fb509c86184995b318e346388731e2b0
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift Testing requires at least macOS 10.15, which is well below our
required deployment target, so we can hardcode it.
---
 .../swift/by-name/sw/swift/tests/swift-testing/package.nix   | 5 -----
 .../by-name/sw/swift/tests/swift-testing/src/Package.swift   | 1 +
 2 files changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
index a320da544018..62b756b79f61 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/tests/swift-testing/package.nix
@@ -24,9 +24,4 @@ stdenv.mkDerivation {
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
