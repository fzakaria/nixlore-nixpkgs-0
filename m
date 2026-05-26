From: "Bobbe" <maxschlecht@web.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] klipper-flash: support flashing avr mcus via avrdude
Date: Tue, 26 May 2026 12:57:32 +0000
Message-ID: <524434.patch.d5cde8fff6df@nixpkgs.nixlore.dev>
In-Reply-To: <524434@nixpkgs.nixlore.dev>
References: <524434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524434/commits/d5cde8fff6df4f49596ddba943ba3210253822ce
X-GitHub-Login: 30350n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/klipper/klipper-firmware.nix |  1 +
 pkgs/servers/klipper/klipper-flash.nix    | 26 ++++++++++++++++++++++-
 2 files changed, 26 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
index 16c673aca132..6ab6beac9ac3 100644
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ b/pkgs/servers/klipper/klipper-firmware.nix
@@ -72,6 +72,7 @@ stdenv.mkDerivation {
     cp ./.config $out/config
     cp out/klipper.bin $out/ || true
     cp out/klipper.elf $out/ || true
+    cp out/klipper.elf.hex $out/ || true
     cp out/klipper.uf2 $out/ || true
 
     mkdir -p $out/lib/
diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
index 7aa8d0c39b02..14379c4b3156 100644
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ b/pkgs/servers/klipper/klipper-flash.nix
@@ -22,6 +22,26 @@ let
     if matches != null then head matches else null;
   matchPlatform = getConfigField "CONFIG_BOARD_DIRECTORY";
   matchBoard = getConfigField "CONFIG_MCU";
+  matchAvrdudeProtocol = getConfigField "CONFIG_AVRDUDE_PROTOCOL";
+  flashUsbSupportedBoards = [
+    "sam3"
+    "sam4"
+    "same70"
+    "samd"
+    "same5"
+    "lpc176"
+    "stm32f103"
+    "stm32f4"
+    "stm32f042"
+    "stm32f070"
+    "stm32f072"
+    "stm32g0b1"
+    "stm32f7"
+    "stm32h7"
+    "stm32l4"
+    "stm32g4"
+    "rp2"
+  ];
 in
 assert lib.assertMsg (
   (flashDevice != null) != (canbusNetwork != null && canbusDevice != null)
@@ -43,10 +63,14 @@ writeShellApplication {
   text =
     # generic USB script for most things with serial and bootloader (see MCU_TYPES in scripts/flash_usb.py)
     if flashDevice != null then
-      if matchBoard != null && matchPlatform != null then
+      if (builtins.elem matchBoard flashUsbSupportedBoards) && matchPlatform != null then
         ''
           ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice} ${klipper-firmware}/klipper.bin "$@"
         ''
+      else if matchPlatform == "avr" && matchAvrdudeProtocol != null && matchBoard != null then
+        ''
+          avrdude -p${matchBoard} -c${matchAvrdudeProtocol} -P"${flashDevice}" -D -U"flash:w:${klipper-firmware}/klipper.elf.hex:i"
+        ''
       else
         ''
           cat <<EOF
