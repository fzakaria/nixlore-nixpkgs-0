From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/54] swiftPackages.swift: drop swift-driver modules and libraries
Date: Tue, 13 Oct 2026 03:50:03 +0000
Message-ID: <573476.patch.42798b63712d@nixpkgs.nixlore.dev>
In-Reply-To: <573476@nixpkgs.nixlore.dev>
References: <573476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573476/commits/42798b63712da7d8fd1b6bed66ff3e354c96c9ed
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
