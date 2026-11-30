From: "Dmitry Bogatov" <kaction.cc@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pkgsStatic.foo2zjs: fix build
Date: Mon, 30 Nov 2026 13:56:30 +0000
Message-ID: <595574.patch.83fa7a9c1167@nixpkgs.nixlore.dev>
In-Reply-To: <595574@nixpkgs.nixlore.dev>
References: <595574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595574/commits/83fa7a9c116706d1784bf57f678ebed5b1993552
X-GitHub-Login: KAction
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/foo2zjs/package.nix | 6 ------
 1 file changed, 6 deletions(-)

diff --git a/pkgs/by-name/fo/foo2zjs/package.nix b/pkgs/by-name/fo/foo2zjs/package.nix
index 05d65d856f91..336f7fdd388c 100644
--- a/pkgs/by-name/fo/foo2zjs/package.nix
+++ b/pkgs/by-name/fo/foo2zjs/package.nix
@@ -5,7 +5,6 @@
   foomatic-filters,
   bc,
   ghostscript,
-  systemd,
   udevCheckHook,
   vim,
   time,
@@ -28,10 +27,6 @@ stdenv.mkDerivation (finalAttrs: {
     udevCheckHook
   ];
 
-  buildInputs = [
-    systemd
-  ];
-
   patches = [
     ./no-hardcode-fw.diff
     # Support HBPL1 printers. Updated patch based on
@@ -51,7 +46,6 @@ stdenv.mkDerivation (finalAttrs: {
     "PIXMAPS=$(out)/share/pixmaps"
     "UDEVBIN=$(out)/bin"
     "UDEVDIR=$(out)/etc/udev/rules.d"
-    "UDEVD=${systemd}/sbin/udevd"
     "LIBUDEVDIR=$(out)/lib/udev/rules.d"
     "USBDIR=$(out)/etc/hotplug/usb"
     "FOODB=$(out)/share/foomatic/db/source"
