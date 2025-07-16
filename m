From: "Max Larsson" <max@northwoodspace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uboot: add parallelization and makeFlags to configurePhase
Date: Wed, 16 Jul 2025 00:32:05 +0000
Message-ID: <425634.patch.bf6089ba9357@nixpkgs.nixlore.dev>
In-Reply-To: <425634@nixpkgs.nixlore.dev>
References: <425634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425634/commits/bf6089ba935729dfabee72defb5611c15ac53b84
X-GitHub-Login: maxslarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The configure phase was not respecting the makeFlags variable or the
enableParallelBuilding setting. This meant that cross-compilation flags
and other make variables weren't being passed to the defconfig step, and
parallel builds weren't utilized during configuration.

This change:
- Adds $makeFlags to ensure CROSS_COMPILE, DTC, and CC variables are
passed to the defconfig make invocation
- Adds -j$NIX_BUILD_CORES to match the enableParallelBuilding attribute
being true, making configuration consistent with the build phase
---
 pkgs/misc/uboot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 8142ede3407d..5966cc2c208a 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -114,7 +114,7 @@ let
         configurePhase = ''
           runHook preConfigure
 
-          make ${defconfig}
+          make -j$NIX_BUILD_CORES $makeFlags ${defconfig}
 
           cat $extraConfigPath >> .config
 
