From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/82] Revert "swiftPackages.swiftc: mark broken on aarch64-linux"
Date: Wed, 14 Oct 2026 12:57:10 +0000
Message-ID: <574002.patch.989fafd0cc54@nixpkgs.nixlore.dev>
In-Reply-To: <574002@nixpkgs.nixlore.dev>
References: <574002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574002/commits/989fafd0cc5447e9ba847d2dad13a659d1e0a7d3
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit 7302e41b58337735ce26c63460cddcc547afc616.
---
 pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index a44e39aaabf7..a145143c88af 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -577,8 +577,5 @@ stdenv.mkDerivation (finalAttrs: {
     badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
     license = lib.licenses.asl20;
     teams = [ lib.teams.swift ];
-    # TODO(@reckenrode): Drop in the Swift 6.4.0 update, which switches the linker to LLD.
-    # aarch64-linux is failing to link with gold on Hydra: https://hydra.nixos.org/build/349228350
-    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
