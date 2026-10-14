From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 22/82] swiftPackages.swift: drop swift-driver modules and libraries
Date: Wed, 14 Oct 2026 12:57:28 +0000
Message-ID: <574002.patch.2a044d642354@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/2a044d64235444ee82f002b114ce3f79212309c5
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These are not included in the upstream toolchain, so exclude them from
the Swift toolchain in Nixpkgs.
---
 pkgs/development/compilers/swift/by-name/sw/swift/package.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
index 535fbc1d4cd2..fab0f7588acc 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swift/package.nix
@@ -55,8 +55,6 @@ let
     ]
     ++ lib.optionals (swift-driver != null) [
       swift-driver.out
-      swift-driver.dev
-      swift-driver.lib
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && swift-foundation != null) [
       # Needed for FoundationMacros, which is otherwise not part of the SDK on Darwin.
