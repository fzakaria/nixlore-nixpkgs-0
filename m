From: "Michael Daniels" <mdaniels5757@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.mbp2018-bridge-drv: drop
Date: Fri, 27 Nov 2026 17:40:26 +0000
Message-ID: <594275.patch.d6a2610254cb@nixpkgs.nixlore.dev>
In-Reply-To: <594275@nixpkgs.nixlore.dev>
References: <594275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594275/commits/d6a2610254cbd3b7ea1431c903c2acaca302dbe1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Has not built since early 2024 (https://hydra.nixos.org/build/250954252).

(cherry picked from commit 7bfb082fa691771120c8e60582a59657637d596d)
---
 .../mbp2018-bridge-drv/default.nix            | 47 -------------------
 pkgs/top-level/linux-kernels.nix              |  3 +-
 2 files changed, 1 insertion(+), 49 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix

diff --git a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix b/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
deleted file mode 100644
index f0fe4fe13261..000000000000
--- a/pkgs/os-specific/linux/mbp-modules/mbp2018-bridge-drv/default.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  kernel,
-  kernelModuleMakeFlags,
-  fetchFromGitHub,
-}:
-
-stdenv.mkDerivation {
-  pname = "mbp2018-bridge-drv";
-  version = "2020-01-31";
-
-  src = fetchFromGitHub {
-    owner = "MCMrARM";
-    repo = "mbp2018-bridge-drv";
-    rev = "b43fcc069da73e051072fde24af4014c9c487286";
-    sha256 = "sha256-o6yGiR+Y5SnX1johdi7fQWP5ts7HdDMqeju75UOhgik=";
-  };
-
-  nativeBuildInputs = kernel.moduleBuildDependencies;
-  makeFlags = kernelModuleMakeFlags;
-
-  buildPhase = ''
-    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build \
-      -j$NIX_BUILD_CORES M=$(pwd) modules $makeFlags
-  '';
-
-  installPhase = ''
-    make -C ${kernel.dev}/lib/modules/${kernel.modDirVersion}/build  \
-      INSTALL_MOD_PATH=$out M=$(pwd) modules_install $makeFlags
-  '';
-
-  meta = {
-    description = "Driver for MacBook models 2018 and newer, which makes the keyboard, mouse and audio output work";
-    longDescription = ''
-      A driver for MacBook models 2018 and newer, implementing the VHCI (required for mouse/keyboard/etc.) and audio functionality.
-    '';
-    homepage = "https://github.com/MCMrARM/mbp2018-bridge-drv";
-    license = lib.licenses.gpl2Only;
-    platforms = [
-      "i686-linux"
-      "x86_64-linux"
-    ];
-    maintainers = [ lib.maintainers.hlolli ];
-    broken = kernel.kernelOlder "5.4";
-  };
-}
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index fbb90bb9cae1..6b0095dac75f 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -365,8 +365,6 @@ in
 
         tbs = callPackage ../os-specific/linux/tbs { };
 
-        mbp2018-bridge-drv = callPackage ../os-specific/linux/mbp-modules/mbp2018-bridge-drv { };
-
         nct6687d = callPackage ../os-specific/linux/nct6687d { };
 
         hid-fanatecff = callPackage ../os-specific/linux/hid-fanatecff { };
@@ -601,6 +599,7 @@ in
         deepin-anything-module = throw "the Deepin desktop environment and associated tools have been removed from nixpkgs due to lack of maintenance";
         exfat-nofuse = throw "exfat-nofuse has been removed, all kernels > 5.8 come with built-in exfat support"; # added 2025-10-07
         hid-nintendo = throw "hid-nintendo was added in mainline kernel version 5.16"; # Added 2023-07-30
+        mbp2018-bridge-drv = throw "linuxPackages.mbp2018-bridge-drv was removed because it had been broken for years."; # Added 2026-11-26
         sch_cake = throw "sch_cake was added in mainline kernel version 4.19"; # Added 2023-06-14
         rtl8723bs = throw "rtl8723bs was added in mainline kernel version 4.12"; # Added 2023-06-14
         rtl8821ce = throw "rtl8821ce has been removed due to lack of maintenance"; # Added 2026-07-22
