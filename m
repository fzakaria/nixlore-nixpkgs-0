From: "Will Fancher" <elvishjerricco@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] linuxPackages: Add DEPMOD=true to kernelModuleMakeFlags
Date: Thu, 22 Oct 2026 07:56:04 +0000
Message-ID: <577219.patch.b46ebdd60707@nixpkgs.nixlore.dev>
In-Reply-To: <577219@nixpkgs.nixlore.dev>
References: <577219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577219/commits/b46ebdd6070714a9b7f2082f9c5f41a79819ce31
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/kernel-module-verification.nix                | 1 -
 pkgs/os-specific/linux/amneziawg/default.nix              | 1 -
 pkgs/os-specific/linux/netatop/fix-makefile-install.patch | 2 +-
 pkgs/os-specific/linux/virtio_vmmci/default.nix           | 1 -
 pkgs/os-specific/linux/vmm_clock/default.nix              | 1 -
 pkgs/top-level/linux-kernels.nix                          | 1 +
 6 files changed, 2 insertions(+), 5 deletions(-)

diff --git a/nixos/tests/kernel-module-verification.nix b/nixos/tests/kernel-module-verification.nix
index d7c37e694cf7..89ee916dc499 100644
--- a/nixos/tests/kernel-module-verification.nix
+++ b/nixos/tests/kernel-module-verification.nix
@@ -24,7 +24,6 @@ let
 
         "M=$(PWD)"
         "INSTALL_MOD_PATH=${placeholder "out"}"
-        "DEPMOD=true"
       ]
       ++ kernelModuleMakeFlags;
 
diff --git a/pkgs/os-specific/linux/amneziawg/default.nix b/pkgs/os-specific/linux/amneziawg/default.nix
index fb7c55b4ac31..0e1da0c4d875 100644
--- a/pkgs/os-specific/linux/amneziawg/default.nix
+++ b/pkgs/os-specific/linux/amneziawg/default.nix
@@ -33,7 +33,6 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   installFlags = [
-    "DEPMOD=true"
     "INSTALL_MOD_PATH=${placeholder "out"}"
   ];
 
diff --git a/pkgs/os-specific/linux/netatop/fix-makefile-install.patch b/pkgs/os-specific/linux/netatop/fix-makefile-install.patch
index 90f23daf2954..eb2c22e754b9 100644
--- a/pkgs/os-specific/linux/netatop/fix-makefile-install.patch
+++ b/pkgs/os-specific/linux/netatop/fix-makefile-install.patch
@@ -8,7 +8,7 @@ diff --color -ruN netatop-3.2.2.orig/Makefile netatop-3.2.2/Makefile
 -			cd /usr/src; dkms add -m netatop -v $(CURVERS)
 -			dkms build   -m netatop -v $(CURVERS)
 -			dkms install -m netatop -v $(CURVERS)
-+			$(MAKE) -C $(KERNDIR) M=$(THISDIR) modules_install INSTALL_MOD_PATH=$(out) INSTALL_MOD_DIR=extra DEPMOD=true
++			$(MAKE) -C $(KERNDIR) M=$(THISDIR) modules_install INSTALL_MOD_PATH=$(out) INSTALL_MOD_DIR=extra
  			#
 -			install netatopd -t /usr/sbin
 -			install -m 0644 netatop.service -t /lib/systemd/system
diff --git a/pkgs/os-specific/linux/virtio_vmmci/default.nix b/pkgs/os-specific/linux/virtio_vmmci/default.nix
index 5d635e95892f..55f3babc49f3 100644
--- a/pkgs/os-specific/linux/virtio_vmmci/default.nix
+++ b/pkgs/os-specific/linux/virtio_vmmci/default.nix
@@ -29,7 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "DEPMOD=echo"
     "INSTALL_MOD_PATH=$(out)"
     "KERNELRELEASE=${kernel.modDirVersion}"
     "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
diff --git a/pkgs/os-specific/linux/vmm_clock/default.nix b/pkgs/os-specific/linux/vmm_clock/default.nix
index eacf4352a762..57ec2249d033 100644
--- a/pkgs/os-specific/linux/vmm_clock/default.nix
+++ b/pkgs/os-specific/linux/vmm_clock/default.nix
@@ -28,7 +28,6 @@ stdenv.mkDerivation rec {
   '';
 
   makeFlags = kernelModuleMakeFlags ++ [
-    "DEPMOD=echo"
     "INSTALL_MOD_PATH=$(out)"
     "KERNELRELEASE=${kernel.modDirVersion}"
     "KERNELDIR=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
diff --git a/pkgs/top-level/linux-kernels.nix b/pkgs/top-level/linux-kernels.nix
index 3e448016d2a6..f2e3f3a2c812 100644
--- a/pkgs/top-level/linux-kernels.nix
+++ b/pkgs/top-level/linux-kernels.nix
@@ -239,6 +239,7 @@ in
         inherit (kernel) kernelOlder kernelAtLeast;
         kernelModuleMakeFlags = self.kernel.commonMakeFlags ++ [
           "KBUILD_OUTPUT=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
+          "DEPMOD=true"
         ];
         # Obsolete aliases (these packages do not depend on the kernel).
         inherit (pkgs) odp-dpdk pktgen; # added 2018-05
