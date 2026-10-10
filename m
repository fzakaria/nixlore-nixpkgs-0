From: "Luke Granger-Brown" <git@lukegb.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] linuxPackages.ajantv2: patch for strncpy removal
Date: Sat, 10 Oct 2026 00:48:03 +0000
Message-ID: <572297.patch.b1ff7d1b8c49@nixpkgs.nixlore.dev>
In-Reply-To: <572297@nixpkgs.nixlore.dev>
References: <572297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572297/commits/b1ff7d1b8c49ec475a1db9c00c90c59c897a2535
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ajantv2/default.nix    |  2 +-
 .../linux/ajantv2/fix-linux-6.15.patch        | 61 -------------------
 .../linux/ajantv2/fix-linux-7.patch           | 46 ++++++++++++++
 3 files changed, 47 insertions(+), 62 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/ajantv2/fix-linux-6.15.patch
 create mode 100644 pkgs/os-specific/linux/ajantv2/fix-linux-7.patch

diff --git a/pkgs/os-specific/linux/ajantv2/default.nix b/pkgs/os-specific/linux/ajantv2/default.nix
index eaaecb9eb0fc..f25c675a95d8 100644
--- a/pkgs/os-specific/linux/ajantv2/default.nix
+++ b/pkgs/os-specific/linux/ajantv2/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation (finalAttrs: {
   sourceRoot = "${libajantv2.src.name}/driver/linux";
 
   patches = [
-    ./fix-linux-6.15.patch
+    ./fix-linux-7.patch
   ];
   patchFlags = "-p3";
 
diff --git a/pkgs/os-specific/linux/ajantv2/fix-linux-6.15.patch b/pkgs/os-specific/linux/ajantv2/fix-linux-6.15.patch
deleted file mode 100644
index 10bfdf5f694c..000000000000
--- a/pkgs/os-specific/linux/ajantv2/fix-linux-6.15.patch
+++ /dev/null
@@ -1,61 +0,0 @@
-From 8eacfa908f7d9b366d68e0ea0516fdd867a1e492 Mon Sep 17 00:00:00 2001
-From: Luke Granger-Brown <git@lukegb.com>
-Date: Sun, 22 Jun 2025 19:38:10 +0100
-Subject: [PATCH 5/5] Use ccflags-y instead of EXTRA_CFLAGS, which stopped
- working in Linux 6.15
-
----
- driver/linux/Makefile | 14 +++++++-------
- 1 file changed, 7 insertions(+), 7 deletions(-)
-
-diff --git a/driver/linux/Makefile b/driver/linux/Makefile
-index f714ff9b..da4ee90b 100644
---- a/driver/linux/Makefile
-+++ b/driver/linux/Makefile
-@@ -25,10 +25,10 @@ VERSIONING 	 = -DSDKVER_MAJ=$(SDKVER_MAJ) -DSDKVER_MIN=$(SDKVER_MIN) -DSDKVER_PN
- DISTRO_INFO  = -DDISTRO_TYPE=$(DISTRO_TYPE) -DDISTRO_IS_RHEL_LIKE=$(DISTRO_IS_RHEL_LIKE) \
- 			   -DDISTRO_MAJ_VERSION=$(DISTRO_MAJ_VERSION) -DDISTRO_MIN_VERSION=$(DISTRO_MIN_VERSION)  \
- 			   -DDISTRO_KERNEL_PKG_MAJ=$(DISTRO_KERNEL_PKG_MAJ) -DDISTRO_KERNEL_PKG_MIN=$(DISTRO_KERNEL_PKG_MIN) -DDISTRO_KERNEL_PKG_PNT=$(DISTRO_KERNEL_PKG_PNT)
--EXTRA_CFLAGS += -DAJALinux -DXENA2 $(DBG) -D$(NTV2TARGET) -D$(A_ARCH) $(EXTRA_DEPS) $(VERSIONING) $(DISTRO_INFO) $(INCLUDES) -Wall -Wno-implicit-fallthrough
-+ccflags-y += -DAJALinux -DXENA2 $(DBG) -D$(NTV2TARGET) -D$(A_ARCH) $(EXTRA_DEPS) $(VERSIONING) $(DISTRO_INFO) $(INCLUDES) -Wall -Wno-implicit-fallthrough
- 
- ifdef AJA_HEVC
--	EXTRA_CFLAGS += -DAJA_HEVC=$(AJA_HEVC)
-+	ccflags-y += -DAJA_HEVC=$(AJA_HEVC)
- endif
- 
- # if rdma is set
-@@ -73,7 +73,7 @@ ifeq ($(NVIDIA_KO),)
- endif
- 
- ifdef NVIDIA_IGPU
--	EXTRA_CFLAGS += -DAJA_IGPU=1
-+	ccflags-y += -DAJA_IGPU=1
- ifneq ($(NVIDIA_KO),)
- ifeq ($(NVIDIA_SYMVERS),)
- 	NVIDIA_GEN_SYMVERS := ./nvidia-ko-to-module-symvers $(NVIDIA_KO) $(A_LINUX_DRIVER_PATH)/nvidia.symvers
-@@ -91,17 +91,17 @@ endif
- 
- # determine if the ko is gpl - no ko is proprietary igpu
- ifeq ($(NVIDIA_KO),)
--	EXTRA_CFLAGS += -I$(NVIDIA_SRC_DIR) -DAJA_RDMA=1 -DNVIDIA_PROPRIETARY=1
-+	ccflags-y += -I$(NVIDIA_SRC_DIR) -DAJA_RDMA=1 -DNVIDIA_PROPRIETARY=1
- else
- ifeq ($(shell modinfo $(NVIDIA_KO) | grep license: | grep GPL),)
--	EXTRA_CFLAGS += -I$(NVIDIA_SRC_DIR) -DAJA_RDMA=1 -DNVIDIA_PROPRIETARY=1
-+	ccflags-y += -I$(NVIDIA_SRC_DIR) -DAJA_RDMA=1 -DNVIDIA_PROPRIETARY=1
- else
--	EXTRA_CFLAGS += -I$(NVIDIA_SRC_DIR) -DAJA_RDMA=1
-+	ccflags-y += -I$(NVIDIA_SRC_DIR) -DAJA_RDMA=1
- endif
- endif
- 
- ifdef AJA_CREATE_DEVICE_NODES
--	EXTRA_CFLAGS += -DAJA_CREATE_DEVICE_NODES=$(AJA_CREATE_DEVICE_NODES)
-+	ccflags-y += -DAJA_CREATE_DEVICE_NODES=$(AJA_CREATE_DEVICE_NODES)
- endif
- 
- AJANTV2INCS = $(A_LIB_NTV2_INC)/ajaexport.h \
--- 
-2.49.0
-
diff --git a/pkgs/os-specific/linux/ajantv2/fix-linux-7.patch b/pkgs/os-specific/linux/ajantv2/fix-linux-7.patch
new file mode 100644
index 000000000000..2e7cfefc633d
--- /dev/null
+++ b/pkgs/os-specific/linux/ajantv2/fix-linux-7.patch
@@ -0,0 +1,46 @@
+From 0000000000000000000000000000000000000000 Mon Sep 17 00:00:00 2001
+From: Luke Granger-Brown <git@lukegb.com>
+Date: Sat, 10 Oct 2026 01:27:10 +0100
+Subject: [PATCH] Fix compilation of kernel driver
+
+Signed-off-by: Luke Granger-Brown <git@lukegb.com>
+---
+ driver/linux/hevcapi.c    | 10 +++++-----
+ driver/linux/ntv2driver.c |  3 +--
+ 2 files changed, 6 insertions(+), 7 deletions(-)
+
+diff --git a/driver/linux/hevcapi.c b/driver/linux/hevcapi.c
+index 0dafc34a66dece7ee3593297ca3ba0ccd719287a..0eefc8730aa195ae59c706a167e1c4b2ec86b8b7 100644
+--- a/driver/linux/hevcapi.c
++++ b/driver/linux/hevcapi.c
+@@ -100,11 +100,11 @@ Ntv2Status hevcDeviceOpen(uint32_t devNum)
+ 			for(i = 0; i < FMB_VERSION_SIZE_HEVC_ENCODER_FIRM; i++) revStdMultiple[i] = ' ';
+ 			for(i = 0; i < FMB_VERSION_SIZE_HEVC_ENCODER_FIRM; i++) revUserSingle[i] = ' ';
+ 			for(i = 0; i < FMB_VERSION_SIZE_HEVC_ENCODER_FIRM; i++) revUserMultiple[i] = ' ';
+-			strncpy(revSystem, ">>> register read failed <<<", FMB_VERSION_SIZE_SYSTEM_FIRM-1);
+-			strncpy(revStdSingle, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
+-			strncpy(revStdMultiple, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
+-			strncpy(revUserSingle, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
+-			strncpy(revUserMultiple, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
++			strscpy(revSystem, ">>> register read failed <<<", FMB_VERSION_SIZE_SYSTEM_FIRM-1);
++			strscpy(revStdSingle, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
++			strscpy(revStdMultiple, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
++			strscpy(revUserSingle, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
++			strscpy(revUserMultiple, ">>> register read failed <<<", FMB_VERSION_SIZE_HEVC_ENCODER_FIRM-1);
+ 
+ 			hevcGetFirmwareVersion(devNum, revMCPU, revSystem,
+ 								   revStdSingle, revStdMultiple,
+diff --git a/driver/linux/ntv2driver.c b/driver/linux/ntv2driver.c
+index f9dba80d85fb76312eaedcc75389a3fe14a6b983..b969876552aceb6be820402bf8f1ab38f5d373f1 100644
+--- a/driver/linux/ntv2driver.c
++++ b/driver/linux/ntv2driver.c
+@@ -3155,8 +3155,7 @@ static int __init aja_ntv2_module_init(void)
+ 		getNTV2ModuleParams()->name, versionString);
+ 
+     // determine driver mode
+-    strncpy(versionString, DriverMode, STRMAX);
+-    versionString[STRMAX - 1] = '\0';
++    strscpy(versionString, DriverMode, STRMAX);
+     driverModeString = strstrip(versionString);
+     if (strcmp(driverModeString, "all") == 0)
+     {
