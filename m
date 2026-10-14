From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/82] swiftPackages.swift-docc: enable tests on Darwin
Date: Wed, 14 Oct 2026 12:57:20 +0000
Message-ID: <574002.patch.bab5e4a9216c@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/bab5e4a9216c0f0789e95cb5bc7ccde02be02701
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Because we disable XCTest on Darwin, only the tests using Swift Testing
will run, but running some tests is better than running no tests.
---
 .../compilers/swift/by-name/sw/swift-docc/package.nix           | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix
index fa534b173d07..31d5c63e28ad 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift-docc/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
     swiftpm
   ];
 
-  doCheck = !stdenv.hostPlatform.isDarwin;
+  doCheck = true;
 
   postInstall = ''
     mkdir -p "$out/share/docc"
