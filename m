From: "apt-install-coffee" <jordan.mccallum@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpad-noone: patch: remove duplicated use of ida_simple_xx-api
Date: Thu, 11 Dec 2025 05:26:28 +0000
Message-ID: <469815.patch.7355d2ba6097@nixpkgs.nixlore.dev>
In-Reply-To: <469815@nixpkgs.nixlore.dev>
References: <469815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469815/commits/7355d2ba6097a6a0f4364462ee34480ed134dc76
X-GitHub-Login: apt-install-coffee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Patch to fix upstream issue of using a depreciated api. PR has
been made upstream.
---
 ...-of-the-depreciated-ida_simple_xx-ap.patch | 46 +++++++++++++++++++
 pkgs/os-specific/linux/xpad-noone/default.nix |  4 ++
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/os-specific/linux/xpad-noone/0001-idr-remove-usage-of-the-depreciated-ida_simple_xx-ap.patch

diff --git a/pkgs/os-specific/linux/xpad-noone/0001-idr-remove-usage-of-the-depreciated-ida_simple_xx-ap.patch b/pkgs/os-specific/linux/xpad-noone/0001-idr-remove-usage-of-the-depreciated-ida_simple_xx-ap.patch
new file mode 100644
index 000000000000..dd7e4dac4de1
--- /dev/null
+++ b/pkgs/os-specific/linux/xpad-noone/0001-idr-remove-usage-of-the-depreciated-ida_simple_xx-ap.patch
@@ -0,0 +1,46 @@
+From e0f6ad5f2fabd5f8e74796a87154c92c8e9b6068 Mon Sep 17 00:00:00 2001
+From: apt-install-coffee <jordan.mccallum@mailbox.org>
+Date: Wed, 10 Dec 2025 11:19:06 +1000
+Subject: [PATCH] idr: remove usage of the depreciated ida_simple_xx() api
+
+ida_simple_get() & ida_simple_remove() are depreciated upstream
+in favour of ida_alloc() and ida_free(). Replacing usage for 6.18
+compatibility.
+---
+ xpad.c | 6 +++---
+ 1 file changed, 3 insertions(+), 3 deletions(-)
+
+diff --git a/xpad.c b/xpad.c
+index d284050..3d22a07 100644
+--- a/xpad.c
++++ b/xpad.c
+@@ -1141,7 +1141,7 @@ static int xpad_led_probe(struct usb_xpad *xpad)
+ 	if (!led)
+ 		return -ENOMEM;
+ 
+-	xpad->pad_nr = ida_simple_get(&xpad_pad_seq, 0, 0, GFP_KERNEL);
++	xpad->pad_nr = ida_alloc(&xpad_pad_seq, GFP_KERNEL);
+ 	if (xpad->pad_nr < 0) {
+ 		error = xpad->pad_nr;
+ 		goto err_free_mem;
+@@ -1164,7 +1164,7 @@ static int xpad_led_probe(struct usb_xpad *xpad)
+ 	return 0;
+ 
+ err_free_id:
+-	ida_simple_remove(&xpad_pad_seq, xpad->pad_nr);
++	ida_free(&xpad_pad_seq, xpad->pad_nr);
+ err_free_mem:
+ 	kfree(led);
+ 	xpad->led = NULL;
+@@ -1177,7 +1177,7 @@ static void xpad_led_disconnect(struct usb_xpad *xpad)
+ 
+ 	if (xpad_led) {
+ 		led_classdev_unregister(&xpad_led->led_cdev);
+-		ida_simple_remove(&xpad_pad_seq, xpad->pad_nr);
++		ida_free(&xpad_pad_seq, xpad->pad_nr);
+ 		kfree(xpad_led);
+ 	}
+ }
+-- 
+2.51.2
+
diff --git a/pkgs/os-specific/linux/xpad-noone/default.nix b/pkgs/os-specific/linux/xpad-noone/default.nix
index 7851edfc368f..e43ecac428ba 100644
--- a/pkgs/os-specific/linux/xpad-noone/default.nix
+++ b/pkgs/os-specific/linux/xpad-noone/default.nix
@@ -23,6 +23,10 @@ stdenv.mkDerivation (finalAttr: {
 
   makeFlags = kernelModuleMakeFlags;
 
+  patches = [
+    ./0001-idr-remove-usage-of-the-depreciated-ida_simple_xx-ap.patch
+  ];
+
   postPatch = ''
     substituteInPlace Makefile --replace-fail "/lib/modules/\$(shell uname -r)/build" "${kernel.dev}/lib/modules/${kernel.modDirVersion}/build"
   '';
