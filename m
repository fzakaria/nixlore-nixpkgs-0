From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] klipper-firmware: migrate to by-name
Date: Sat, 24 Oct 2026 20:58:01 +0000
Message-ID: <578496.patch.c20a06f75519@nixpkgs.nixlore.dev>
In-Reply-To: <578496@nixpkgs.nixlore.dev>
References: <578496@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578496/commits/c20a06f75519633c48aab811dd866263bedcca3c
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/kl/klipper-firmware/package.nix  | 131 ++++++++++++++++++
 .../by-name/kl/klipper-firmware/simulator.cfg |  43 ++++++
 pkgs/servers/klipper/klipper-firmware.nix     | 131 ------------------
 pkgs/servers/klipper/simulator.cfg            |  43 ------
 pkgs/top-level/all-packages.nix               |   2 -
 5 files changed, 174 insertions(+), 176 deletions(-)
 create mode 100644 pkgs/by-name/kl/klipper-firmware/package.nix
 create mode 100644 pkgs/by-name/kl/klipper-firmware/simulator.cfg
 delete mode 100644 pkgs/servers/klipper/klipper-firmware.nix
 delete mode 100644 pkgs/servers/klipper/simulator.cfg

diff --git a/pkgs/by-name/kl/klipper-firmware/package.nix b/pkgs/by-name/kl/klipper-firmware/package.nix
new file mode 100644
index 000000000000..67c0fc842631
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-firmware/package.nix
@@ -0,0 +1,131 @@
+args@{
+  klipper-firmware,
+  stdenv,
+  lib,
+  pkg-config,
+  pkgsCross,
+  bintools-unwrapped,
+  libffi,
+  libusb1,
+  wxwidgets_3_2,
+  python3,
+  gcc-arm-embedded,
+  klipper,
+  avrdude,
+  stm32flash,
+  klipper-flash,
+  mcu ? "mcu",
+  firmwareConfig ? ./simulator.cfg,
+}:
+# are used by flash scripts
+# find those with `rg '\[\"lib'` inside of klipper repo
+let
+  needsBossac =
+    let
+      lines = lib.strings.splitString "\n" (builtins.readFile firmwareConfig);
+    in
+    builtins.any (line: builtins.match "[^#\r\n]*CONFIG_MACH_ATSAMD?=y.*" line != null) lines;
+  flashBinaries = [
+    "lib/hidflash/hid-flash"
+    "lib/rp2040_flash/rp2040_flash"
+  ]
+  ++ lib.optional needsBossac "lib/bossac/bin/bossac";
+in
+stdenv.mkDerivation {
+  pname = "klipper-firmware-${mcu}";
+  version = klipper.version;
+  src = klipper.src;
+
+  nativeBuildInputs = [
+    python3
+    pkgsCross.avr.stdenv.cc
+    gcc-arm-embedded
+    bintools-unwrapped
+    libffi
+    libusb1
+    avrdude
+    stm32flash
+    pkg-config
+  ]
+  ++ lib.optional needsBossac wxwidgets_3_2;
+
+  configurePhase = ''
+    cp ${firmwareConfig} ./.config
+    chmod +w ./.config
+    echo qy | { make menuconfig >/dev/null || true; }
+    if ! diff ${firmwareConfig} ./.config; then
+      echo " !!! Klipper KConfig has changed. Please run klipper-genconf to update your configuration."
+    fi
+  '';
+
+  postPatch = ''
+    patchShebangs .
+  '';
+
+  postBuild = ''
+    # build flash binaries
+    ${with builtins; concatStringsSep "\n" (map (path: "make ${path} $out/bin/ || true") flashBinaries)}
+  '';
+
+  makeFlags = [
+    "V=1"
+    "WXVERSION=3.2"
+  ];
+
+  installPhase = ''
+    mkdir -p $out
+    cp ./.config $out/config
+    cp out/klipper.bin $out/ || true
+    cp out/klipper.elf $out/ || true
+    cp out/klipper.elf.hex $out/ || true
+    cp out/klipper.uf2 $out/ || true
+
+    mkdir -p $out/lib/
+
+    ${
+      with builtins;
+      concatStringsSep "\n" (
+        map (path: ''
+          if [ -e ${path} ]; then
+            mkdir -p $out/$(dirname ${path})
+            cp -r ${path} $out/$(dirname ${path})
+          fi
+        '') flashBinaries
+      )
+    }
+    rmdir $out/lib 2>/dev/null || echo "Flash binaries exist, not cleaning up lib/"
+
+  '';
+
+  dontFixup = true;
+
+  passthru = {
+    makeFlasher =
+      {
+        flashDevice ? null,
+        canbusNetwork ? null,
+        canbusDevice ? null,
+      }:
+      klipper-flash.override {
+        klipper-firmware = klipper-firmware.override args;
+        inherit
+          klipper
+          firmwareConfig
+          mcu
+          flashDevice
+          canbusNetwork
+          canbusDevice
+          ;
+      };
+  };
+
+  meta = {
+    inherit (klipper.meta) homepage license;
+    description = "Firmware part of Klipper";
+    maintainers = with lib.maintainers; [
+      vtuan10
+      cab404
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/kl/klipper-firmware/simulator.cfg b/pkgs/by-name/kl/klipper-firmware/simulator.cfg
new file mode 100644
index 000000000000..adabf7f95afc
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-firmware/simulator.cfg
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
diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
deleted file mode 100644
index 67c0fc842631..000000000000
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ /dev/null
@@ -1,131 +0,0 @@
-args@{
-  klipper-firmware,
-  stdenv,
-  lib,
-  pkg-config,
-  pkgsCross,
-  bintools-unwrapped,
-  libffi,
-  libusb1,
-  wxwidgets_3_2,
-  python3,
-  gcc-arm-embedded,
-  klipper,
-  avrdude,
-  stm32flash,
-  klipper-flash,
-  mcu ? "mcu",
-  firmwareConfig ? ./simulator.cfg,
-}:
-# are used by flash scripts
-# find those with `rg '\[\"lib'` inside of klipper repo
-let
-  needsBossac =
-    let
-      lines = lib.strings.splitString "\n" (builtins.readFile firmwareConfig);
-    in
-    builtins.any (line: builtins.match "[^#\r\n]*CONFIG_MACH_ATSAMD?=y.*" line != null) lines;
-  flashBinaries = [
-    "lib/hidflash/hid-flash"
-    "lib/rp2040_flash/rp2040_flash"
-  ]
-  ++ lib.optional needsBossac "lib/bossac/bin/bossac";
-in
-stdenv.mkDerivation {
-  pname = "klipper-firmware-${mcu}";
-  version = klipper.version;
-  src = klipper.src;
-
-  nativeBuildInputs = [
-    python3
-    pkgsCross.avr.stdenv.cc
-    gcc-arm-embedded
-    bintools-unwrapped
-    libffi
-    libusb1
-    avrdude
-    stm32flash
-    pkg-config
-  ]
-  ++ lib.optional needsBossac wxwidgets_3_2;
-
-  configurePhase = ''
-    cp ${firmwareConfig} ./.config
-    chmod +w ./.config
-    echo qy | { make menuconfig >/dev/null || true; }
-    if ! diff ${firmwareConfig} ./.config; then
-      echo " !!! Klipper KConfig has changed. Please run klipper-genconf to update your configuration."
-    fi
-  '';
-
-  postPatch = ''
-    patchShebangs .
-  '';
-
-  postBuild = ''
-    # build flash binaries
-    ${with builtins; concatStringsSep "\n" (map (path: "make ${path} $out/bin/ || true") flashBinaries)}
-  '';
-
-  makeFlags = [
-    "V=1"
-    "WXVERSION=3.2"
-  ];
-
-  installPhase = ''
-    mkdir -p $out
-    cp ./.config $out/config
-    cp out/klipper.bin $out/ || true
-    cp out/klipper.elf $out/ || true
-    cp out/klipper.elf.hex $out/ || true
-    cp out/klipper.uf2 $out/ || true
-
-    mkdir -p $out/lib/
-
-    ${
-      with builtins;
-      concatStringsSep "\n" (
-        map (path: ''
-          if [ -e ${path} ]; then
-            mkdir -p $out/$(dirname ${path})
-            cp -r ${path} $out/$(dirname ${path})
-          fi
-        '') flashBinaries
-      )
-    }
-    rmdir $out/lib 2>/dev/null || echo "Flash binaries exist, not cleaning up lib/"
-
-  '';
-
-  dontFixup = true;
-
-  passthru = {
-    makeFlasher =
-      {
-        flashDevice ? null,
-        canbusNetwork ? null,
-        canbusDevice ? null,
-      }:
-      klipper-flash.override {
-        klipper-firmware = klipper-firmware.override args;
-        inherit
-          klipper
-          firmwareConfig
-          mcu
-          flashDevice
-          canbusNetwork
-          canbusDevice
-          ;
-      };
-  };
-
-  meta = {
-    inherit (klipper.meta) homepage license;
-    description = "Firmware part of Klipper";
-    maintainers = with lib.maintainers; [
-      vtuan10
-      cab404
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/servers/klipper/simulator.cfg b/pkgs/servers/klipper/simulator.cfg
deleted file mode 100644
index adabf7f95afc..000000000000
--- a/pkgs/servers/klipper/simulator.cfg
+++ /dev/null
@@ -1,43 +0,0 @@
-# CONFIG_LOW_LEVEL_OPTIONS is not set
-# CONFIG_MACH_AVR is not set
-# CONFIG_MACH_ATSAM is not set
-# CONFIG_MACH_ATSAMD is not set
-# CONFIG_MACH_LPC176X is not set
-# CONFIG_MACH_STM32 is not set
-# CONFIG_MACH_HC32F460 is not set
-# CONFIG_MACH_RPXXXX is not set
-# CONFIG_MACH_PRU is not set
-# CONFIG_MACH_AR100 is not set
-# CONFIG_MACH_LINUX is not set
-CONFIG_MACH_SIMU=y
-CONFIG_BOARD_DIRECTORY="simulator"
-CONFIG_CLOCK_FREQ=20000000
-CONFIG_SERIAL=y
-CONFIG_SIMULATOR_SELECT=y
-CONFIG_SERIAL_BAUD=250000
-CONFIG_USB_VENDOR_ID=0x1d50
-CONFIG_USB_DEVICE_ID=0x614e
-CONFIG_USB_SERIAL_NUMBER="12345"
-CONFIG_WANT_ADC=y
-CONFIG_WANT_SPI=y
-CONFIG_WANT_SOFTWARE_SPI=y
-CONFIG_WANT_HARD_PWM=y
-CONFIG_WANT_BUTTONS=y
-CONFIG_WANT_TMCUART=y
-CONFIG_WANT_NEOPIXEL=y
-CONFIG_WANT_PULSE_COUNTER=y
-CONFIG_WANT_ST7920=y
-CONFIG_WANT_HD44780=y
-CONFIG_WANT_ADXL345=y
-CONFIG_WANT_LIS2DW=y
-CONFIG_WANT_THERMOCOUPLE=y
-CONFIG_WANT_HX71X=y
-CONFIG_WANT_ADS1220=y
-CONFIG_WANT_SENSOR_ANGLE=y
-CONFIG_NEED_SENSOR_BULK=y
-CONFIG_CANBUS_FREQUENCY=1000000
-CONFIG_INLINE_STEPPER_HACK=y
-CONFIG_HAVE_GPIO=y
-CONFIG_HAVE_GPIO_ADC=y
-CONFIG_HAVE_GPIO_SPI=y
-CONFIG_HAVE_GPIO_HARD_PWM=y
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4e0c1b9d577f..12f5b99296f6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1560,8 +1560,6 @@ with pkgs;
 
   klaus = with python3Packages; toPythonApplication klaus;
 
-  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
-
   lexicon = with python3Packages; toPythonApplication dns-lexicon;
 
   # Less secure variant of lowdown for use inside Nix builds.
