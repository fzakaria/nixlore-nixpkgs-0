From: "Max Larsson" <max@northwoodspace.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Add HOSTCC to makeFlags and only pass HOSTCC to make instead of all flags
Date: Wed, 16 Jul 2025 00:32:06 +0000
Message-ID: <425634.patch.33da5075be39@nixpkgs.nixlore.dev>
In-Reply-To: <425634@nixpkgs.nixlore.dev>
References: <425634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/425634/commits/33da5075be39bb2b7b0439345a6d402eddf8dea6
X-GitHub-Login: maxslarsson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/uboot/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/uboot/default.nix b/pkgs/misc/uboot/default.nix
index 5966cc2c208a..8dcaf7f98733 100644
--- a/pkgs/misc/uboot/default.nix
+++ b/pkgs/misc/uboot/default.nix
@@ -105,6 +105,7 @@ let
         enableParallelBuilding = true;
 
         makeFlags = [
+          "HOSTCC=$(CC_FOR_BUILD)"
           "DTC=${lib.getExe buildPackages.dtc}"
           "CROSS_COMPILE=${stdenv.cc.targetPrefix}"
         ] ++ extraMakeFlags;
@@ -114,7 +115,7 @@ let
         configurePhase = ''
           runHook preConfigure
 
-          make -j$NIX_BUILD_CORES $makeFlags ${defconfig}
+          make -j$NIX_BUILD_CORES HOSTCC=$CC_FOR_BUILD ${defconfig}
 
           cat $extraConfigPath >> .config
 
