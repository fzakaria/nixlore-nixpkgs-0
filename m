From: "Carson Full" <carson@full.family>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper-flash: match flashUsbSupportedBoards by prefix, not exact value
Date: Fri, 21 Aug 2026 03:52:33 +0000
Message-ID: <554915.patch.dbe5eb313100@nixpkgs.nixlore.dev>
In-Reply-To: <554915@nixpkgs.nixlore.dev>
References: <554915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554915/commits/dbe5eb313100019fe21cda54d5e7fc4470bead2d
X-GitHub-Login: CarsonF
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

#524434 added flashUsbSupportedBoards to keep AVR boards (now flashed
via avrdude) out of the flash_usb.py branch, gating it with
`builtins.elem matchBoard flashUsbSupportedBoards`.

matchBoard comes from CONFIG_MCU, and every stm32/rp2/lpc176x/sam
Kconfig in Klipper defines CONFIG_MCU with extra suffix characters
beyond the board family name (e.g. "stm32g0b1xx", "rp2040",
"lpc1768"), while flashUsbSupportedBoards only lists the bare family
prefixes ("stm32g0b1", "rp2", "lpc176"). elem is an exact match, so it
can never succeed for any of these boards - every USB-flashable board
falls through to the "not supported" message instead of an actual
flash_usb.py invocation.

flash_usb.py's own MCUTYPES dispatch (scripts/flash_usb.py) already
matches via `mcutype.startswith(prefix)` for this exact reason; mirror
that here with lib.hasPrefix instead of elem.

Assisted-by: Claude Sonnet 5 <noreply@anthropic.com>
---
 pkgs/servers/klipper/klipper-flash.nix | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index b5ce5813a752..f50b684b5aa7 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -63,7 +63,11 @@ writeShellApplication {
   text =
     # generic USB script for most things with serial and bootloader (see MCU_TYPES in scripts/flash_usb.py)
     if flashDevice != null then
-      if (builtins.elem matchBoard flashUsbSupportedBoards) && matchPlatform != null then
+      if
+        matchBoard != null
+        && lib.any (prefix: lib.hasPrefix prefix matchBoard) flashUsbSupportedBoards
+        && matchPlatform != null
+      then
         ''
           ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice} ${klipper-firmware}/klipper.bin "$@"
         ''
