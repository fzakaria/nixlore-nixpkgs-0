From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] klipper: move packages to by-name and add simulator config for klipper-flash
Date: Fri, 28 Nov 2025 16:28:16 +0000
Message-ID: <465982.patch.dc29b7937a03@nixpkgs.nixlore.dev>
In-Reply-To: <465982@nixpkgs.nixlore.dev>
References: <465982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465982/commits/dc29b7937a032cb76822ecce49dd753146cbb126
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move klipper, klipper-firmware, klipper-flash, and klipper-genconf from
  pkgs/servers/klipper to pkgs/by-name/kl/ to follow the by-name layout.
- Add simulator.cfg for klipper-flash under pkgs/by-name/kl/klipper-flash.
- Update top-level package list by removing the old pkgs/servers/klipper
  entries so the by-name packages are used instead.

This keeps the package tree organized under by-name and provides a
dedicated simulator configuration for the klipper-flash package.

klipper: make simulator.cfg single source of truth
---
 pkgs/by-name/kl/klipper-firmware/package.nix | 120 ++++++++++++++++++
 pkgs/by-name/kl/klipper-flash/package.nix    |  54 ++++++++
 pkgs/by-name/kl/klipper-flash/simulator.cfg  |  43 +++++++
 pkgs/by-name/kl/klipper-genconf/package.nix  |  21 ++++
 pkgs/by-name/kl/klipper/package.nix          | 125 +++++++++++++++++++
 pkgs/servers/klipper/default.nix             | 125 -------------------
 pkgs/servers/klipper/klipper-firmware.nix    | 119 ------------------
 pkgs/servers/klipper/klipper-flash.nix       |  53 --------
 pkgs/servers/klipper/klipper-genconf.nix     |  21 ----
 pkgs/servers/klipper/simulator.cfg           |  43 -------
 pkgs/top-level/all-packages.nix              |  12 +-
 11 files changed, 369 insertions(+), 367 deletions(-)
 create mode 100644 pkgs/by-name/kl/klipper-firmware/package.nix
 create mode 100644 pkgs/by-name/kl/klipper-flash/package.nix
 create mode 100644 pkgs/by-name/kl/klipper-flash/simulator.cfg
 create mode 100644 pkgs/by-name/kl/klipper-genconf/package.nix
 create mode 100644 pkgs/by-name/kl/klipper/package.nix
 delete mode 100644 pkgs/servers/klipper/default.nix
 delete mode 100644 pkgs/servers/klipper/klipper-firmware.nix
 delete mode 100644 pkgs/servers/klipper/klipper-flash.nix
 delete mode 100644 pkgs/servers/klipper/klipper-genconf.nix
 delete mode 100644 pkgs/servers/klipper/simulator.cfg

diff --git a/pkgs/by-name/kl/klipper-firmware/package.nix b/pkgs/by-name/kl/klipper-firmware/package.nix
new file mode 100644
index 000000000000..11b1f4843661
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-firmware/package.nix
@@ -0,0 +1,120 @@
+args@{
+  klipper-firmware,
+  stdenv,
+  lib,
+  pkg-config,
+  pkgsCross,
+  bintools-unwrapped,
+  libffi,
+  libusb1,
+  wxGTK32,
+  python3,
+  gcc-arm-embedded,
+  klipper,
+  avrdude,
+  stm32flash,
+  klipper-flash,
+  simulatorConfig,
+  mcu ? "mcu",
+  firmwareConfig ? simulatorConfig,
+}:
+# are used by flash scripts
+# find those with `rg '\[\"lib'` inside of klipper repo
+let
+  flashBinaries = [
+    "lib/bossac/bin/bossac"
+    "lib/hidflash/hid-flash"
+    "lib/rp2040_flash/rp2040_flash"
+  ];
+in
+stdenv.mkDerivation rec {
+  name = "klipper-firmware-${mcu}-${version}";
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
+    wxGTK32 # Required for bossac
+  ];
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
+      { flashDevice }:
+      klipper-flash.override {
+        klipper-firmware = klipper-firmware.override args;
+        inherit
+          klipper
+          firmwareConfig
+          mcu
+          flashDevice
+          ;
+      };
+  };
+
+  meta = with lib; {
+    inherit (klipper.meta) homepage license;
+    description = "Firmware part of Klipper";
+    maintainers = with maintainers; [
+      vtuan10
+      cab404
+    ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/kl/klipper-flash/package.nix b/pkgs/by-name/kl/klipper-flash/package.nix
new file mode 100644
index 000000000000..ae188324836d
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-flash/package.nix
@@ -0,0 +1,54 @@
+{
+  lib,
+  writeShellApplication,
+  klipper,
+  klipper-firmware,
+  simulatorConfig,
+  avrdude,
+  dfu-util,
+  stm32flash,
+  mcu ? "mcu",
+  flashDevice ? "/dev/null",
+  firmwareConfig ? simulatorConfig,
+}:
+let
+  getConfigField =
+    field:
+    with builtins;
+    let
+      matches = match ''^.*${field}="([a-zA-Z0-9_]+)".*$'' (readFile firmwareConfig);
+    in
+    if matches != null then head matches else null;
+  matchPlatform = getConfigField "CONFIG_BOARD_DIRECTORY";
+  matchBoard = getConfigField "CONFIG_MCU";
+in
+writeShellApplication {
+  name = "klipper-flash-${mcu}";
+  runtimeInputs =
+    [ ]
+    ++ lib.optionals (matchPlatform == "avr") [ avrdude ]
+    ++ lib.optionals (matchPlatform == "stm32") [
+      stm32flash
+      dfu-util
+    ]
+    ++ lib.optionals (matchPlatform == "lpc176x") [ dfu-util ]
+  # bossac, hid-flash and RP2040 flash binaries are built by klipper-firmware
+  ;
+  text =
+    # generic USB script for most things with serial and bootloader (see MCU_TYPES in scripts/flash_usb.py)
+    if matchBoard != null && matchPlatform != null then
+      ''
+        pushd ${klipper-firmware}
+        ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice} ${klipper-firmware}/klipper.bin "$@"
+        popd
+      ''
+    else
+      ''
+        cat <<EOF
+        Board pair ${toString matchBoard}/${toString matchPlatform} (config ${firmwareConfig}) is not supported in NixOS auto flashing script.
+        Please manually flash the firmware using the appropriate tool for your board.
+        Built firmware is located here:
+        ${klipper-firmware}
+        EOF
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
diff --git a/pkgs/by-name/kl/klipper-genconf/package.nix b/pkgs/by-name/kl/klipper-genconf/package.nix
new file mode 100644
index 000000000000..919fe8e6c97e
--- /dev/null
+++ b/pkgs/by-name/kl/klipper-genconf/package.nix
@@ -0,0 +1,21 @@
+{
+  writeShellApplication,
+  klipper,
+  python3,
+  gnumake,
+}:
+writeShellApplication {
+  name = "klipper-genconf";
+  runtimeInputs = [
+    python3
+    gnumake
+  ];
+  text = ''
+    CURRENT_DIR=$(pwd)
+    TMP=$(mktemp -d)
+    make -C ${klipper.src} OUT="$TMP" KCONFIG_CONFIG="$CURRENT_DIR/config" menuconfig
+    rm -rf "$TMP" config.old
+    printf "\nYour firmware configuration for klipper:\n\n"
+    cat config
+  '';
+}
diff --git a/pkgs/by-name/kl/klipper/package.nix b/pkgs/by-name/kl/klipper/package.nix
new file mode 100644
index 000000000000..dfa16651b69f
--- /dev/null
+++ b/pkgs/by-name/kl/klipper/package.nix
@@ -0,0 +1,125 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  python3,
+  extraPythonPackages ? ps: [ ],
+  unstableGitUpdater,
+  makeWrapper,
+  writeShellScript,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "klipper";
+  version = "0.13.0-unstable-2025-11-17";
+
+  src = fetchFromGitHub {
+    owner = "KevinOConnor";
+    repo = "klipper";
+    rev = "b4c7cf4a3365a7bdc05b1ac146f8f48b5666ce8d";
+    sha256 = "sha256-R4WHzRGz+0Tv/bGlTplARuIOlajrIlJjP6wmPMonDEY=";
+  };
+
+  sourceRoot = "${src.name}/klippy";
+
+  # NB: This is needed for the postBuild step
+  nativeBuildInputs = [
+    (python3.withPackages (p: with p; [ cffi ]))
+    makeWrapper
+  ];
+
+  buildInputs = [
+    (python3.withPackages (
+      p:
+      with p;
+      [
+        python-can
+        cffi
+        pyserial
+        greenlet
+        jinja2
+        markupsafe
+        numpy
+      ]
+      ++ extraPythonPackages p
+    ))
+  ];
+
+  # we need to run this to prebuild the chelper.
+  postBuild = ''
+    python ./chelper/__init__.py
+  '';
+
+  # Python 3 is already supported but shebangs aren't updated yet
+  postPatch = ''
+    for file in klippy.py console.py parsedump.py; do
+      substituteInPlace $file \
+        --replace '/usr/bin/env python2' '/usr/bin/env python'
+    done
+
+    # needed for cross compilation
+    substituteInPlace ./chelper/__init__.py \
+      --replace 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
+  '';
+
+  pythonInterpreter =
+    (python3.withPackages (
+      p: with p; [
+        numpy
+        matplotlib
+      ]
+    )).interpreter;
+
+  pythonScriptWrapper = writeShellScript pname ''
+    ${pythonInterpreter} "@out@/lib/scripts/@script@" "$@"
+  '';
+
+  # NB: We don't move the main entry point into `/bin`, or even symlink it,
+  # because it uses relative paths to find necessary modules. We could wrap but
+  # this is used 99% of the time as a service, so it's not worth the effort.
+  installPhase = ''
+    runHook preInstall
+    mkdir -p $out/lib/klipper
+    cp -r ./* $out/lib/klipper
+
+    # Moonraker expects `config_examples` and `docs` to be available
+    # under `klipper_path`
+    cp -r $src/docs $out/lib/docs
+    cp -r $src/config $out/lib/config
+    cp -r $src/scripts $out/lib/scripts
+    cp -r $src/klippy $out/lib/klippy
+
+    # Add version information. For the normal procedure see https://www.klipper3d.org/Packaging.html#versioning
+    # This is done like this because scripts/make_version.py is not available when sourceRoot is set to "${src.name}/klippy"
+    echo "${version}-NixOS" > $out/lib/klipper/.version
+
+    mkdir -p $out/bin
+    chmod 755 $out/lib/klipper/klippy.py
+    makeWrapper $out/lib/klipper/klippy.py $out/bin/klippy --chdir $out/lib/klipper
+
+    substitute "$pythonScriptWrapper" "$out/bin/klipper-calibrate-shaper" \
+      --subst-var "out" \
+      --subst-var-by "script" "calibrate_shaper.py"
+    chmod 755 "$out/bin/klipper-calibrate-shaper"
+
+    runHook postInstall
+  '';
+
+  passthru.updateScript = unstableGitUpdater {
+    url = meta.homepage;
+    tagPrefix = "v";
+  };
+
+  meta = with lib; {
+    description = "Klipper 3D printer firmware";
+    mainProgram = "klippy";
+    homepage = "https://github.com/KevinOConnor/klipper";
+    maintainers = with maintainers; [
+      lovesegfault
+      zhaofengli
+      cab404
+    ];
+    platforms = platforms.linux;
+    license = licenses.gpl3Only;
+  };
+}
diff --git a/pkgs/servers/klipper/default.nix b/pkgs/servers/klipper/default.nix
deleted file mode 100644
index dfa16651b69f..000000000000
--- a/pkgs/servers/klipper/default.nix
+++ /dev/null
@@ -1,125 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  python3,
-  extraPythonPackages ? ps: [ ],
-  unstableGitUpdater,
-  makeWrapper,
-  writeShellScript,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "klipper";
-  version = "0.13.0-unstable-2025-11-17";
-
-  src = fetchFromGitHub {
-    owner = "KevinOConnor";
-    repo = "klipper";
-    rev = "b4c7cf4a3365a7bdc05b1ac146f8f48b5666ce8d";
-    sha256 = "sha256-R4WHzRGz+0Tv/bGlTplARuIOlajrIlJjP6wmPMonDEY=";
-  };
-
-  sourceRoot = "${src.name}/klippy";
-
-  # NB: This is needed for the postBuild step
-  nativeBuildInputs = [
-    (python3.withPackages (p: with p; [ cffi ]))
-    makeWrapper
-  ];
-
-  buildInputs = [
-    (python3.withPackages (
-      p:
-      with p;
-      [
-        python-can
-        cffi
-        pyserial
-        greenlet
-        jinja2
-        markupsafe
-        numpy
-      ]
-      ++ extraPythonPackages p
-    ))
-  ];
-
-  # we need to run this to prebuild the chelper.
-  postBuild = ''
-    python ./chelper/__init__.py
-  '';
-
-  # Python 3 is already supported but shebangs aren't updated yet
-  postPatch = ''
-    for file in klippy.py console.py parsedump.py; do
-      substituteInPlace $file \
-        --replace '/usr/bin/env python2' '/usr/bin/env python'
-    done
-
-    # needed for cross compilation
-    substituteInPlace ./chelper/__init__.py \
-      --replace 'GCC_CMD = "gcc"' 'GCC_CMD = "${stdenv.cc.targetPrefix}cc"'
-  '';
-
-  pythonInterpreter =
-    (python3.withPackages (
-      p: with p; [
-        numpy
-        matplotlib
-      ]
-    )).interpreter;
-
-  pythonScriptWrapper = writeShellScript pname ''
-    ${pythonInterpreter} "@out@/lib/scripts/@script@" "$@"
-  '';
-
-  # NB: We don't move the main entry point into `/bin`, or even symlink it,
-  # because it uses relative paths to find necessary modules. We could wrap but
-  # this is used 99% of the time as a service, so it's not worth the effort.
-  installPhase = ''
-    runHook preInstall
-    mkdir -p $out/lib/klipper
-    cp -r ./* $out/lib/klipper
-
-    # Moonraker expects `config_examples` and `docs` to be available
-    # under `klipper_path`
-    cp -r $src/docs $out/lib/docs
-    cp -r $src/config $out/lib/config
-    cp -r $src/scripts $out/lib/scripts
-    cp -r $src/klippy $out/lib/klippy
-
-    # Add version information. For the normal procedure see https://www.klipper3d.org/Packaging.html#versioning
-    # This is done like this because scripts/make_version.py is not available when sourceRoot is set to "${src.name}/klippy"
-    echo "${version}-NixOS" > $out/lib/klipper/.version
-
-    mkdir -p $out/bin
-    chmod 755 $out/lib/klipper/klippy.py
-    makeWrapper $out/lib/klipper/klippy.py $out/bin/klippy --chdir $out/lib/klipper
-
-    substitute "$pythonScriptWrapper" "$out/bin/klipper-calibrate-shaper" \
-      --subst-var "out" \
-      --subst-var-by "script" "calibrate_shaper.py"
-    chmod 755 "$out/bin/klipper-calibrate-shaper"
-
-    runHook postInstall
-  '';
-
-  passthru.updateScript = unstableGitUpdater {
-    url = meta.homepage;
-    tagPrefix = "v";
-  };
-
-  meta = with lib; {
-    description = "Klipper 3D printer firmware";
-    mainProgram = "klippy";
-    homepage = "https://github.com/KevinOConnor/klipper";
-    maintainers = with maintainers; [
-      lovesegfault
-      zhaofengli
-      cab404
-    ];
-    platforms = platforms.linux;
-    license = licenses.gpl3Only;
-  };
-}
diff --git a/pkgs/servers/klipper/klipper-firmware.nix b/pkgs/servers/klipper/klipper-firmware.nix
deleted file mode 100644
index 5be57bbf5d92..000000000000
--- a/pkgs/servers/klipper/klipper-firmware.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-args@{
-  klipper-firmware,
-  stdenv,
-  lib,
-  pkg-config,
-  pkgsCross,
-  bintools-unwrapped,
-  libffi,
-  libusb1,
-  wxGTK32,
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
-  flashBinaries = [
-    "lib/bossac/bin/bossac"
-    "lib/hidflash/hid-flash"
-    "lib/rp2040_flash/rp2040_flash"
-  ];
-in
-stdenv.mkDerivation rec {
-  name = "klipper-firmware-${mcu}-${version}";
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
-    wxGTK32 # Required for bossac
-  ];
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
-      { flashDevice }:
-      klipper-flash.override {
-        klipper-firmware = klipper-firmware.override args;
-        inherit
-          klipper
-          firmwareConfig
-          mcu
-          flashDevice
-          ;
-      };
-  };
-
-  meta = with lib; {
-    inherit (klipper.meta) homepage license;
-    description = "Firmware part of Klipper";
-    maintainers = with maintainers; [
-      vtuan10
-      cab404
-    ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/servers/klipper/klipper-flash.nix b/pkgs/servers/klipper/klipper-flash.nix
deleted file mode 100644
index 78ba90218953..000000000000
--- a/pkgs/servers/klipper/klipper-flash.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  writeShellApplication,
-  klipper,
-  klipper-firmware,
-  avrdude,
-  dfu-util,
-  stm32flash,
-  mcu ? "mcu",
-  flashDevice ? "/dev/null",
-  firmwareConfig ? ./simulator.cfg,
-}:
-let
-  getConfigField =
-    field:
-    with builtins;
-    let
-      matches = match ''^.*${field}="([a-zA-Z0-9_]+)".*$'' (readFile firmwareConfig);
-    in
-    if matches != null then head matches else null;
-  matchPlatform = getConfigField "CONFIG_BOARD_DIRECTORY";
-  matchBoard = getConfigField "CONFIG_MCU";
-in
-writeShellApplication {
-  name = "klipper-flash-${mcu}";
-  runtimeInputs =
-    [ ]
-    ++ lib.optionals (matchPlatform == "avr") [ avrdude ]
-    ++ lib.optionals (matchPlatform == "stm32") [
-      stm32flash
-      dfu-util
-    ]
-    ++ lib.optionals (matchPlatform == "lpc176x") [ dfu-util ]
-  # bossac, hid-flash and RP2040 flash binaries are built by klipper-firmware
-  ;
-  text =
-    # generic USB script for most things with serial and bootloader (see MCU_TYPES in scripts/flash_usb.py)
-    if matchBoard != null && matchPlatform != null then
-      ''
-        pushd ${klipper-firmware}
-        ${klipper}/lib/scripts/flash_usb.py -t ${matchBoard} -d ${flashDevice} ${klipper-firmware}/klipper.bin "$@"
-        popd
-      ''
-    else
-      ''
-        cat <<EOF
-        Board pair ${toString matchBoard}/${toString matchPlatform} (config ${firmwareConfig}) is not supported in NixOS auto flashing script.
-        Please manually flash the firmware using the appropriate tool for your board.
-        Built firmware is located here:
-        ${klipper-firmware}
-        EOF
-      '';
-}
diff --git a/pkgs/servers/klipper/klipper-genconf.nix b/pkgs/servers/klipper/klipper-genconf.nix
deleted file mode 100644
index 919fe8e6c97e..000000000000
--- a/pkgs/servers/klipper/klipper-genconf.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  writeShellApplication,
-  klipper,
-  python3,
-  gnumake,
-}:
-writeShellApplication {
-  name = "klipper-genconf";
-  runtimeInputs = [
-    python3
-    gnumake
-  ];
-  text = ''
-    CURRENT_DIR=$(pwd)
-    TMP=$(mktemp -d)
-    make -C ${klipper.src} OUT="$TMP" KCONFIG_CONFIG="$CURRENT_DIR/config" menuconfig
-    rm -rf "$TMP" config.old
-    printf "\nYour firmware configuration for klipper:\n\n"
-    cat config
-  '';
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
index 594372aac537..656582ad6c53 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2078,13 +2078,13 @@ with pkgs;
 
   klaus = with python3Packages; toPythonApplication klaus;
 
-  klipper = callPackage ../servers/klipper { };
-
-  klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
-
-  klipper-flash = callPackage ../servers/klipper/klipper-flash.nix { };
+  klipper-firmware = callPackage ../by-name/kl/klipper-firmware/package.nix {
+    simulatorConfig = ../by-name/kl/klipper-flash/simulator.cfg;
+  };
 
-  klipper-genconf = callPackage ../servers/klipper/klipper-genconf.nix { };
+  klipper-flash = callPackage ../by-name/kl/klipper-flash/package.nix {
+    simulatorConfig = ../by-name/kl/klipper-flash/simulator.cfg;
+  };
 
   klog = qt5.callPackage ../applications/radio/klog { };
 
