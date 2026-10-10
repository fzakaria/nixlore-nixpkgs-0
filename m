From: "Jake Hamilton" <jakehamtexas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] linuxPackages.rtl8852bu: feedback, kamadorueda 1
Date: Sat, 10 Oct 2026 20:16:30 +0000
Message-ID: <572587.patch.8a78d7a7fc95@nixpkgs.nixlore.dev>
In-Reply-To: <572587@nixpkgs.nixlore.dev>
References: <572587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572587/commits/8a78d7a7fc9537935dc30d866450fc9867b3c9e6
X-GitHub-Login: jkhmtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/NixOS/nixpkgs/pull/572587#pullrequestreview-5549812502
---
 pkgs/os-specific/linux/rtl8852bu/default.nix  | 11 +++----
 ...upport-linux-kernel-versions-6.1-6.7.patch | 25 ----------------
 ...-for-kernel-versions-without-drvwrap.patch | 29 +++++++++++++++++++
 3 files changed, 35 insertions(+), 30 deletions(-)
 delete mode 100644 pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch
 create mode 100644 pkgs/os-specific/linux/rtl8852bu/widen-support-for-kernel-versions-without-drvwrap.patch

diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
index 13f4e6267c1e..08e91f5a4de7 100644
--- a/pkgs/os-specific/linux/rtl8852bu/default.nix
+++ b/pkgs/os-specific/linux/rtl8852bu/default.nix
@@ -7,11 +7,8 @@
   nukeReferences,
 }:
 stdenv.mkDerivation (finalAttrs: {
-  # Use of the rtl8852bu and rlt8832bu drivers should no longer be required in Linux kernel version '7.2' and greater.
-  #
-  # See: https://github.com/morrownr/rtl8852bu-20250826/blob/b6a299b4fe95cb6a37eec27a6c3b21cbaa6abfa8/README.md?plain=1#L25
   pname = "rtl8852bu";
-  version = "${kernel.version}-unstable-2026-10-10";
+  version = "${kernel.version}-unstable-2026-10-02";
 
   src = fetchFromGitHub {
     owner = "morrownr";
@@ -31,7 +28,8 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   patches = [
-    ./support-linux-kernel-versions-6.1-6.7.patch
+    # https://github.com/morrownr/rtl8852bu-20250826/pull/27
+    ./widen-support-for-kernel-versions-without-drvwrap.patch
   ];
 
   postPatch = ''
@@ -67,6 +65,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   enableParallelBuilding = true;
 
+  # Use of the rtl8852bu and rtl8832bu drivers should no longer be required in Linux kernel version '7.2' and greater.
+  #
+  # See: https://github.com/morrownr/rtl8852bu-20250826/blob/b6a299b4fe95cb6a37eec27a6c3b21cbaa6abfa8/README.md?plain=1#L25
   meta = {
     description = "Driver for Realtek rtl8852bu and rtl8832bu chipsets, provides the 8852bu mod";
     homepage = "https://github.com/morrownr/rtl8852bu-20250826";
diff --git a/pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch b/pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch
deleted file mode 100644
index 8bd9033790d3..000000000000
--- a/pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 874cc3bcb41c55e4ed7248803e1eaa3bdc12a4fc Mon Sep 17 00:00:00 2001
-From: Jake Hamilton <jakehamtexas@gmail.com>
-Date: Sun, 11 Oct 2026 00:19:51 -0500
-Subject: [PATCH] Add support for Linux kernel versions 6.1-6.7
-
----
- os_dep/linux/usb_intf.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/os_dep/linux/usb_intf.c b/os_dep/linux/usb_intf.c
-index ccf42ba..9139813 100644
---- a/os_dep/linux/usb_intf.c
-+++ b/os_dep/linux/usb_intf.c
-@@ -245,7 +245,7 @@ struct rtw_usb_drv usb_drv = {
- 	.usbdrv.reset_resume   = rtw_dev_resume,
- #endif
- 
--#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 8, 0)) || (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
-+#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)) || (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
- 	.usbdrv.driver.shutdown = rtw_dev_shutdown,
- #else
- 	.usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
--- 
-2.55.0
-
diff --git a/pkgs/os-specific/linux/rtl8852bu/widen-support-for-kernel-versions-without-drvwrap.patch b/pkgs/os-specific/linux/rtl8852bu/widen-support-for-kernel-versions-without-drvwrap.patch
new file mode 100644
index 000000000000..46618c68ae89
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8852bu/widen-support-for-kernel-versions-without-drvwrap.patch
@@ -0,0 +1,29 @@
+From ef5ba6e4297c56b98613993dbc28321ff914ec1f Mon Sep 17 00:00:00 2001
+From: Jake Hamilton <jakehamtexas@gmail.com>
+Date: Sun, 11 Oct 2026 00:19:51 -0500
+Subject: [PATCH] Widen support for kernel versions without drvwrap
+
+On mainline kernels, drvwrap was removed in 6.8. The change was
+backported to stable 6.1.188 and 6.6.157, as well.
+---
+ os_dep/linux/usb_intf.c | 4 +++-
+ 1 file changed, 3 insertions(+), 1 deletion(-)
+
+diff --git a/os_dep/linux/usb_intf.c b/os_dep/linux/usb_intf.c
+index ccf42ba..73e85e7 100644
+--- a/os_dep/linux/usb_intf.c
++++ b/os_dep/linux/usb_intf.c
+@@ -245,7 +245,9 @@ struct rtw_usb_drv usb_drv = {
+ 	.usbdrv.reset_resume   = rtw_dev_resume,
+ #endif
+ 
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 8, 0)) || (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 6, 157)) || \
++    (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 188) && LINUX_VERSION_CODE < KERNEL_VERSION(6, 2, 0)) || \
++    (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
+ 	.usbdrv.driver.shutdown = rtw_dev_shutdown,
+ #else
+ 	.usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
+-- 
+2.55.0
+
