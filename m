From: "Atemu" <git@atemu.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] usbutils: clean up meta
Date: Sun, 25 Oct 2026 23:54:20 +0000
Message-ID: <579023.patch.bd31f0d3f6b8@nixpkgs.nixlore.dev>
In-Reply-To: <579023@nixpkgs.nixlore.dev>
References: <579023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579023/commits/bd31f0d3f6b825ab7f8d1d1dca2b276dc347e8a3
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usbutils/package.nix | 21 +++++++++++++++------
 1 file changed, 15 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/us/usbutils/package.nix b/pkgs/by-name/us/usbutils/package.nix
index dd790cdc00d2..84fd501f1b50 100644
--- a/pkgs/by-name/us/usbutils/package.nix
+++ b/pkgs/by-name/us/usbutils/package.nix
@@ -60,17 +60,26 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   meta = {
-    homepage = "http://www.linux-usb.org/";
+    homepage = "https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/usbutils.git/";
     description = "Tools for working with USB devices, such as lsusb";
     maintainers = with lib.maintainers; [
       cafkafk
       chuangzhu
     ];
-    license = with lib.licenses; [
-      gpl2Only # manpages, usbreset
-      gpl2Plus # most of the code
-    ];
-    platforms = with lib.platforms; linux ++ darwin;
+    license =
+      with lib.licenses;
+      AND [
+        gpl2Only # manpages, usbreset
+        gpl2Plus # most of the code
+      ];
+    platforms =
+      with lib.platforms;
+      linux
+      ++ darwin
+      ++ [
+        # > for use on Linux and BSD systems
+        (lib.systems.inspect.patterns.isBSD)
+      ];
     mainProgram = "lsusb";
   };
 })
