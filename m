From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/82] swiftPackages.swift-formatting: enable tests on Darwin
Date: Wed, 14 Oct 2026 12:57:21 +0000
Message-ID: <574002.patch.8afbe23f7676@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/8afbe23f767682f600af14e5f52c718e4c66a3f9
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we disable XCTest on Darwin, only the tests using Swift Testing
will run, but running some tests is better than running no tests.
---
 .../compilers/swift/by-name/sw/swift-format/package.nix         | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-format/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-format/package.nix
index 09d6b8c80e97..355cbf5073d7 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-format/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-format/package.nix
@@ -37,7 +37,7 @@ stdenv.mkDerivation (finalAttrs: {
     swiftpm
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = true;
 
   __structuredAttrs = true;
 
