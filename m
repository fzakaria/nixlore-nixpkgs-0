From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] klipper-flash: migrate to by-name
Date: Sat, 24 Oct 2026 20:58:00 +0000
Message-ID: <578496.patch.f29257726c65@nixpkgs.nixlore.dev>
In-Reply-To: <578496@nixpkgs.nixlore.dev>
References: <578496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578496/commits/f29257726c65a1508ef2b62fe05b9af641d977d4
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klipper-flash/package.nix   | 98 +++++++++++++++++++++
 pkgs/by-name/kl/klipper-flash/simulator.cfg | 43 +++++++++
 pkgs/servers/klipper/klipper-flash.nix      | 98 ---------------------
 pkgs/top-level/all-packages.nix             |  2 -
 4 files changed, 141 insertions(+), 100 deletions(-)
 create mode 100644 pkgs/by-name/kl/klipper-flash/package.nix
 create mode 100644 pkgs/by-name/kl/klipper-flash/simulator.cfg
 delete mode 100644 pkgs/servers/klipper/klipper-flash.nix

diff --git a/pkgs/by-name/kl/klipper-flash/package.nix b/pkgs/by-name/kl/klipper-flash/package.nix
new file mode 100644
index 000000000000..d84b1855fce2
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-flash/package.nix
@@ -0,0 +1,98 @@
+{
+  lib,
+  writeShellApplication,
+  klipper,
+  klipper-firmware,
+  avrdude,
+  dfu-util,
+  stm32flash,
+  mcu ? "mcu",
+  flashDevice ? "/dev/null",
+  canbusNetwork ? null,
+  canbusDevice ? null,
+  firmwareConfig ? ./simulator.cfg,
+}:
+let
+  getConfigField =
+    field:
+    with builtins;
+    let
+      lines = lib.splitString "\n" (readFile firmwareConfig);
+      matchLine = line: match ''${field}="?([a-zA-Z0-9_]+)"?.*'' (lib.trim line);
+      matched = lib.findFirst (line: matchLine line != null) null lines;
+    in
+    if matched != null then head (matchLine matched) else null;
+  matchPlatform = getConfigField "CONFIG_BOARD_DIRECTORY";
+  matchBoard = getConfigField "CONFIG_MCU";
+  matchAvrdudeProtocol = getConfigField "CONFIG_AVRDUDE_PROTOCOL";
+  matchFlashApplicationAddress = getConfigField "CONFIG_FLASH_APPLICATION_ADDRESS";
+  # Only stm32's require -s/--start (flash_stm32f4 in scripts/flash_usb.py)
+  flashStartAddress = if matchPlatform == "stm32" then matchFlashApplicationAddress else null;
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
+in
+assert lib.assertMsg (
+  (flashDevice != null) != (canbusNetwork != null && canbusDevice != null)
+  && ((canbusNetwork != null) == (canbusDevice != null))
+) "Either set flashDevice or both canbusNetwork and canbusDevice";
+writeShellApplication {
+  name = "klipper-flash-${mcu}";
+  runtimeInputs =
+    [ ]
+    ++ lib.optionals (flashDevice != null) (
+      lib.optionals (matchPlatform == "avr") [ avrdude ]
+      ++ lib.optionals (matchPlatform == "stm32") [
+        stm32flash
+        dfu-util
+      ]
+      ++ lib.optionals (matchPlatform == "lpc176x") [ dfu-util ]
+      # bossac, hid-flash and RP2040 flash binaries are built by klipper-firmware
+    );
+  text =
+    # generic USB script for most things with serial and bootloader (see MCU_TYPES in scripts/flash_usb.py)
+    if flashDevice != null then
+      if
+        matchBoard != null
+        && lib.any (prefix: lib.hasPrefix prefix matchBoard) flashUsbSupportedBoards
+        && matchPlatform != null
+      then
+        ''
+          ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice}${
+            lib.optionalString (flashStartAddress != null) " -s ${flashStartAddress}"
+          } ${klipper-firmware}/klipper.bin "$@"
+        ''
+      else if matchPlatform == "avr" && matchAvrdudeProtocol != null && matchBoard != null then
+        ''
+          avrdude -p${matchBoard} -c${matchAvrdudeProtocol} -P"${flashDevice}" -D -U"flash:w:${klipper-firmware}/klipper.elf.hex:i"
+        ''
+      else
+        ''
+          cat <<EOF
+          Board pair ${toString matchBoard}/${toString matchPlatform} (config ${firmwareConfig}) is not supported in NixOS auto flashing script.
+          Please manually flash the firmware using the appropriate tool for your board.
+          Built firmware is located here:
+          ${klipper-firmware}
+          EOF
+        ''
+    else
+      ''
+        ${klipper}/lib/scripts/flash_can.py -i ${canbusNetwork} -f ${klipper-firmware}/klipper.bin -u ${canbusDevice} "$@"
+      '';
+}
diff --git a/pkgs/by-name/kl/klipper-flash/simulator.cfg b/pkgs/by-name/kl/klipper-flash/simulator.cfg
new file mode 100644
index 000000000000..adabf7f95afc
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-flash/simulator.cfg
@@ -0,0 +1,43 @@
+# CONFIG_LOW_LEVEL_OPTIONS is not set
+# CONFIG_MACH_AVR is not set
+# CONFIG_MACH_ATSAM is not set
+# CONFIG_MACH_ATSAMD is not set
+# CONFIG_MACH_LPC176X is not set
+# CONFIG_MACH_STM32 is not set
+# CONFIG_MACH_HC32F460 is not set
+# CONFIG_MACH_RPXXXX is not set
+# CONFIG_MACH_PRU is not set
+# CONFIG_MACH_AR100 is not set
+# CONFIG_MACH_LINUX is not set
+CONFIG_MACH_SIMU=y
+CONFIG_BOARD_DIRECTORY="simulator"
+CONFIG_CLOCK_FREQ=20000000
+CONFIG_SERIAL=y
+CONFIG_SIMULATOR_SELECT=y
+CONFIG_SERIAL_BAUD=250000
+CONFIG_USB_VENDOR_ID=0x1d50
+CONFIG_USB_DEVICE_ID=0x614e
+CONFIG_USB_SERIAL_NUMBER="12345"
+CONFIG_WANT_ADC=y
+CONFIG_WANT_SPI=y
+CONFIG_WANT_SOFTWARE_SPI=y
+CONFIG_WANT_HARD_PWM=y
+CONFIG_WANT_BUTTONS=y
+CONFIG_WANT_TMCUART=y
+CONFIG_WANT_NEOPIXEL=y
+CONFIG_WANT_PULSE_COUNTER=y
+CONFIG_WANT_ST7920=y
+CONFIG_WANT_HD44780=y
+CONFIG_WANT_ADXL345=y
+CONFIG_WANT_LIS2DW=y
+CONFIG_WANT_THERMOCOUPLE=y
+CONFIG_WANT_HX71X=y
+CONFIG_WANT_ADS1220=y
+CONFIG_WANT_SENSOR_ANGLE=y
+CONFIG_NEED_SENSOR_BULK=y
+CONFIG_CANBUS_FREQUENCY=1000000
+CONFIG_INLINE_STEPPER_HACK=y
+CONFIG_HAVE_GPIO=y
+CONFIG_HAVE_GPIO_ADC=y
+CONFIG_HAVE_GPIO_SPI=y
+CONFIG_HAVE_GPIO_HARD_PWM=y
diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
deleted file mode 100644
index 9b024becf75e..000000000000
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ /dev/null
@@ -1,98 +0,0 @@
-{
-  lib,
-  writeShellApplication,
-  klipper,
-  klipper-firmware,
-  avrdude,
-  dfu-util,
-  stm32flash,
-  mcu ? "mcu",
-  flashDevice ? null,
-  canbusNetwork ? null,
-  canbusDevice ? null,
-  firmwareConfig ? ./simulator.cfg,
-}:
-let
-  getConfigField =
-    field:
-    with builtins;
-    let
-      lines = lib.splitString "\n" (readFile firmwareConfig);
-      matchLine = line: match ''${field}="?([a-zA-Z0-9_]+)"?.*'' (lib.trim line);
-      matched = lib.findFirst (line: matchLine line != null) null lines;
-    in
-    if matched != null then head (matchLine matched) else null;
-  matchPlatform = getConfigField "CONFIG_BOARD_DIRECTORY";
-  matchBoard = getConfigField "CONFIG_MCU";
-  matchAvrdudeProtocol = getConfigField "CONFIG_AVRDUDE_PROTOCOL";
-  matchFlashApplicationAddress = getConfigField "CONFIG_FLASH_APPLICATION_ADDRESS";
-  # Only stm32's require -s/--start (flash_stm32f4 in scripts/flash_usb.py)
-  flashStartAddress = if matchPlatform == "stm32" then matchFlashApplicationAddress else null;
-  flashUsbSupportedBoards = [
-    "sam3"
-    "sam4"
-    "same70"
-    "samd"
-    "same5"
-    "lpc176"
-    "stm32f103"
-    "stm32f4"
-    "stm32f042"
-    "stm32f070"
-    "stm32f072"
-    "stm32g0b1"
-    "stm32f7"
-    "stm32h7"
-    "stm32l4"
-    "stm32g4"
-    "rp2"
-  ];
-in
-assert lib.assertMsg (
-  (flashDevice != null) != (canbusNetwork != null && canbusDevice != null)
-  && ((canbusNetwork != null) == (canbusDevice != null))
-) "Either set flashDevice or both canbusNetwork and canbusDevice";
-writeShellApplication {
-  name = "klipper-flash-${mcu}";
-  runtimeInputs =
-    [ ]
-    ++ lib.optionals (flashDevice != null) (
-      lib.optionals (matchPlatform == "avr") [ avrdude ]
-      ++ lib.optionals (matchPlatform == "stm32") [
-        stm32flash
-        dfu-util
-      ]
-      ++ lib.optionals (matchPlatform == "lpc176x") [ dfu-util ]
-      # bossac, hid-flash and RP2040 flash binaries are built by klipper-firmware
-    );
-  text =
-    # generic USB script for most things with serial and bootloader (see MCU_TYPES in scripts/flash_usb.py)
-    if flashDevice != null then
-      if
-        matchBoard != null
-        && lib.any (prefix: lib.hasPrefix prefix matchBoard) flashUsbSupportedBoards
-        && matchPlatform != null
-      then
-        ''
-          ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice}${
-            lib.optionalString (flashStartAddress != null) " -s ${flashStartAddress}"
-          } ${klipper-firmware}/klipper.bin "$@"
-        ''
-      else if matchPlatform == "avr" && matchAvrdudeProtocol != null && matchBoard != null then
-        ''
-          avrdude -p${matchBoard} -c${matchAvrdudeProtocol} -P"${flashDevice}" -D -U"flash:w:${klipper-firmware}/klipper.elf.hex:i"
-        ''
-      else
-        ''
-          cat <<EOF
-          Board pair ${toString matchBoard}/${toString matchPlatform} (config ${firmwareConfig}) is not supported in NixOS auto flashing script.
-          Please manually flash the firmware using the appropriate tool for your board.
-          Built firmware is located here:
-          ${klipper-firmware}
-          EOF
-        ''
-    else
-      ''
-        ${klipper}/lib/scripts/flash_can.py -i ${canbusNetwork} -f ${klipper-firmware}/klipper.bin -u ${canbusDevice} "$@"
-      '';
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e85402023569..4e0c1b9d577f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1562,8 +1562,6 @@ with pkgs;
 
   klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
 
-  klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { flashDevice = "/dev/null"; };
-
   lexicon = with python3Packages; toPythonApplication dns-lexicon;
 
   # Less secure variant of lowdown for use inside Nix builds.
