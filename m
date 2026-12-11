From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] usb-modeswitch: enable strictDeps and structuredAttrs
Date: Fri, 11 Dec 2026 09:20:49 +0000
Message-ID: <600698.patch.e2e43e138a85@nixpkgs.nixlore.dev>
In-Reply-To: <600698@nixpkgs.nixlore.dev>
References: <600698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600698/commits/e2e43e138a85fa2cd622f675ecaa73c036bc1eb7
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/us/usb-modeswitch/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/us/usb-modeswitch/package.nix b/pkgs/by-name/us/usb-modeswitch/package.nix
index d5cb5668516a..b4e9d21e0aed 100644
--- a/pkgs/by-name/us/usb-modeswitch/package.nix
+++ b/pkgs/by-name/us/usb-modeswitch/package.nix
@@ -9,6 +9,7 @@
   util-linux,
   coreutils,
   bash,
+  bashNonInteractive,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -53,7 +54,11 @@ stdenv.mkDerivation (finalAttrs: {
       }
   '';
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   buildInputs = [
+    bashNonInteractive # Shebang of lib/udev/usb_modeswitch
     libusb1
     tcl
   ];
