From: "Sam" <30577766+Samasaur1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/24] swiftPackages.swift-corelibs-foundation: drop upstreamed patches
Date: Mon, 29 Sep 2025 20:19:56 +0000
Message-ID: <447292.patch.873ea654aceb@nixpkgs.nixlore.dev>
In-Reply-To: <447292@nixpkgs.nixlore.dev>
References: <447292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/447292/commits/873ea654aceb72217198dafcfa828047e5dfe7c7
X-GitHub-Login: Samasaur1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Technically the first of these wasn't upstreamed and was instead
superceded by
https://github.com/swiftlang/swift-corelibs-foundation/commit/8d1a6794206637fee67f4a955853b0d1771746e2
but that's close enough.
---
 .../compilers/swift/foundation/default.nix    | 19 -------------------
 1 file changed, 19 deletions(-)

diff --git a/pkgs/development/compilers/swift/foundation/default.nix b/pkgs/development/compilers/swift/foundation/default.nix
index e2ada783ea0c..60d781ed7746 100644
--- a/pkgs/development/compilers/swift/foundation/default.nix
+++ b/pkgs/development/compilers/swift/foundation/default.nix
@@ -21,25 +21,6 @@ stdenv.mkDerivation {
   inherit (sources) version;
   src = sources.swift-corelibs-foundation;
 
-  patches = [
-    # from https://github.com/apple/swift-corelibs-foundation/pull/4811
-    # fix build with glibc >=2.38
-    (fetchpatch {
-      url = "https://github.com/apple/swift-corelibs-foundation/commit/47260803a108c6e0d639adcebeed3ac6a76e8bcd.patch";
-      hash = "sha256-1JUSQW86IHKkBZqxvpk0P8zcSKntzOTNlMoGBfgeT4c=";
-    })
-
-    # Fix the build with modern Clang.
-    (fetchpatch {
-      url = "https://github.com/swiftlang/swift-corelibs-foundation/commit/76058114e5f5b47e02dd4441a6389858bb599bd6.patch";
-      hash = "sha256-N/hdTGCWMz092xh3AI28v3b+zjQHRmsb1F/2Q2u/jik=";
-    })
-    (fetchpatch {
-      url = "https://github.com/swiftlang/swift-corelibs-foundation/commit/5f3e896e522ff364780e6330df867e20e26269b4.patch";
-      hash = "sha256-AaBWSysNpZ7NV10RGD4TehZqE0k8Sn+TlhlGw1PiRdI=";
-    })
-  ];
-
   outputs = [
     "out"
     "dev"
