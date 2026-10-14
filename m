From: "Randy Eckenrode" <randy@largeandhighquality.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiftPackages.swiftc: mark broken on aarch64-linux
Date: Wed, 14 Oct 2026 22:05:04 +0000
Message-ID: <574172.patch.7302e41b5833@nixpkgs.nixlore.dev>
In-Reply-To: <574172@nixpkgs.nixlore.dev>
References: <574172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574172/commits/7302e41b58337735ce26c63460cddcc547afc616
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Swift on aarch64-linux is failing to build on Hydra. The fix is
switching to LLD. Since https://github.com/NixOS/nixpkgs/pull/574002
will be doing that, it’s not worth the workarounds to avoid rebuilds
when Swift will be updated and the problem resolved soon.

Hydra failure: https://hydra.nixos.org/build/349228350
---
 pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
index e9df9f216292..f79db2732329 100644
--- a/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
+++ b/pkgs/development/compilers/swift/by-name/sw/swiftc/package.nix
@@ -562,5 +562,8 @@ stdenv.mkDerivation (finalAttrs: {
     badPlatforms = [ lib.systems.inspect.patterns.is32bit ];
     license = lib.licenses.asl20;
     teams = [ lib.teams.swift ];
+    # TODO(@reckenrode): Drop in the Swift 6.4.0 update, which switches the linker to LLD.
+    # aarch64-linux is failing to link with gold on Hydra: https://hydra.nixos.org/build/349228350
+    broken = stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isAarch64;
   };
 })
