From: "Alex Martens" <alex@thinglab.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dfu-programmer: fix build with gcc15
Date: Thu, 01 Jan 2026 19:06:42 +0000
Message-ID: <475990.patch.027437e2e5b1@nixpkgs.nixlore.dev>
In-Reply-To: <475990@nixpkgs.nixlore.dev>
References: <475990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475990/commits/027437e2e5b1ad5c5c0e8380f75a7282966d06d8
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/df/dfu-programmer/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/df/dfu-programmer/package.nix b/pkgs/by-name/df/dfu-programmer/package.nix
index dba65f84e364..404804530ea1 100644
--- a/pkgs/by-name/df/dfu-programmer/package.nix
+++ b/pkgs/by-name/df/dfu-programmer/package.nix
@@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
 
   configureFlags = [ "--disable-libusb_1_0" ];
 
+  env.NIX_CFLAGS_COMPILE = "-std=gnu17";
+
   meta = {
     license = lib.licenses.gpl2;
     description = "Device Firmware Update based USB programmer for Atmel chips with a USB bootloader";
