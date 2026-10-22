From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] linuxPackages: Add INSTALL_MOD_STRIP=1 to kernelModuleMakeFlags
Date: Thu, 22 Oct 2026 07:56:05 +0000
Message-ID: <577219.patch.ff3b622b9b36@nixpkgs.nixlore.dev>
In-Reply-To: <577219@nixpkgs.nixlore.dev>
References: <577219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577219/commits/ff3b622b9b36e5c69b18e69434a55c4d3edd2a8e
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix | 1 -
 pkgs/top-level/linux-kernels.nix                     | 1 +
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
index 1ba5815aa381..9e6998017f87 100644
--- a/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
+++ b/pkgs/os-specific/linux/nvidia-x11/kernel-modules.nix
@@ -47,7 +47,6 @@ stdenv.mkDerivation {
     ];
 
   buildTargets = [ "modules" ];
-  installFlags = [ "INSTALL_MOD_STRIP=1" ];
   installTargets = [ "modules_install" ];
   enableParallelBuilding = true;
 
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index f2e3f3a2c812..a91b74e41b09 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -240,6 +240,7 @@ in
         kernelModuleMakeFlags = self.kernel.commonMakeFlags ++ [
           "KBUILD_OUTPUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
           "DEPMOD=true"
+          "INSTALL_MOD_STRIP=1"
         ];
         # Obsolete aliases (these packages do not depend on the kernel).
         inherit (pkgs) odp-dpdk pktgen; # added 2018-05
