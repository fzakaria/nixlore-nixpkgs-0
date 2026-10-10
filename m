From: "Jake Hamilton" <jakehamtexas@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] linuxPackages.rtl8852bu: unstable-2025-05-18 -> unstable-2026-10-02; unbreak
Date: Sat, 10 Oct 2026 20:16:29 +0000
Message-ID: <572587.patch.05eb36a09d11@nixpkgs.nixlore.dev>
In-Reply-To: <572587@nixpkgs.nixlore.dev>
References: <572587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572587/commits/05eb36a09d11fca3c2fdb49b1e8b426bc6bad84f
X-GitHub-Login: jkhmtx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Update the backing repository to support Linux kernel version >= 6.18
- Patch support for kernel versions 6.1.188-6.2.0, >=6.6.157
---
 pkgs/os-specific/linux/rtl8852bu/default.nix  | 19 ++++++++------
 ...upport-linux-kernel-versions-6.1-6.7.patch | 25 +++++++++++++++++++
 2 files changed, 37 insertions(+), 7 deletions(-)
 create mode 100644 pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch

diff --git a/pkgs/os-specific/linux/rtl8852bu/default.nix b/pkgs/os-specific/linux/rtl8852bu/default.nix
index 6cf50b73f149..13f4e6267c1e 100644
--- a/pkgs/os-specific/linux/rtl8852bu/default.nix
+++ b/pkgs/os-specific/linux/rtl8852bu/default.nix
@@ -6,16 +6,18 @@
   bc,
   nukeReferences,
 }:
-
 stdenv.mkDerivation (finalAttrs: {
+  # Use of the rtl8852bu and rlt8832bu drivers should no longer be required in Linux kernel version '7.2' and greater.
+  #
+  # See: https://github.com/morrownr/rtl8852bu-20250826/blob/b6a299b4fe95cb6a37eec27a6c3b21cbaa6abfa8/README.md?plain=1#L25
   pname = "rtl8852bu";
-  version = "${kernel.version}-unstable-2025-05-18";
+  version = "${kernel.version}-unstable-2026-10-10";
 
   src = fetchFromGitHub {
     owner = "morrownr";
-    repo = "rtl8852bu-20240418";
-    rev = "1ef537712a55400aad637f53e45b60ed5ee621d7";
-    hash = "sha256-8bO82ytorBYgIT0dNKRocOhiCrUhya7DkkMlJ1XM3Hk=";
+    repo = "rtl8852bu-20250826";
+    rev = "b6a299b4fe95cb6a37eec27a6c3b21cbaa6abfa8";
+    hash = "sha256-QgVDm7G3iVwNhRIfK+fLpx2P44XjX3Dny4cYFex5l70=";
   };
 
   nativeBuildInputs = [
@@ -28,6 +30,10 @@ stdenv.mkDerivation (finalAttrs: {
     "format"
   ];
 
+  patches = [
+    ./support-linux-kernel-versions-6.1-6.7.patch
+  ];
+
   postPatch = ''
     substituteInPlace ./Makefile \
       --replace-fail /sbin/depmod \# \
@@ -63,10 +69,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "Driver for Realtek rtl8852bu and rtl8832bu chipsets, provides the 8852bu mod";
-    homepage = "https://github.com/morrownr/rtl8852bu-20240418";
+    homepage = "https://github.com/morrownr/rtl8852bu-20250826";
     license = lib.licenses.gpl2Only;
     platforms = [ "x86_64-linux" ];
-    broken = kernel.kernelAtLeast "6.18"; # Similar to 79c1cf6
     maintainers = with lib.maintainers; [
       lonyelon
       thtrf
diff --git a/pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch b/pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch
new file mode 100644
index 000000000000..8bd9033790d3
--- /dev/null
+++ b/pkgs/os-specific/linux/rtl8852bu/support-linux-kernel-versions-6.1-6.7.patch
@@ -0,0 +1,25 @@
+From 874cc3bcb41c55e4ed7248803e1eaa3bdc12a4fc Mon Sep 17 00:00:00 2001
+From: Jake Hamilton <jakehamtexas@gmail.com>
+Date: Sun, 11 Oct 2026 00:19:51 -0500
+Subject: [PATCH] Add support for Linux kernel versions 6.1-6.7
+
+---
+ os_dep/linux/usb_intf.c | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/os_dep/linux/usb_intf.c b/os_dep/linux/usb_intf.c
+index ccf42ba..9139813 100644
+--- a/os_dep/linux/usb_intf.c
++++ b/os_dep/linux/usb_intf.c
+@@ -245,7 +245,7 @@ struct rtw_usb_drv usb_drv = {
+ 	.usbdrv.reset_resume   = rtw_dev_resume,
+ #endif
+ 
+-#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 8, 0)) || (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
++#if (LINUX_VERSION_CODE >= KERNEL_VERSION(6, 1, 0)) || (LINUX_VERSION_CODE < KERNEL_VERSION(2, 6, 19))
+ 	.usbdrv.driver.shutdown = rtw_dev_shutdown,
+ #else
+ 	.usbdrv.drvwrap.driver.shutdown = rtw_dev_shutdown,
+-- 
+2.55.0
+
