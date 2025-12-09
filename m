From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/16] digitalbitbox: migrate to pkgs/by-name
Date: Tue, 09 Dec 2025 03:32:34 +0000
Message-ID: <469165.patch.7faebac97e2f@nixpkgs.nixlore.dev>
In-Reply-To: <469165@nixpkgs.nixlore.dev>
References: <469165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/469165/commits/7faebac97e2fffecd8b8de1fbdae6f9cb9a335e7
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../misc/digitalbitbox/default.nix            | 155 ------------------
 pkgs/by-name/di/digitalbitbox/package.nix     | 152 +++++++++++++++++
 pkgs/top-level/all-packages.nix               |   2 -
 3 files changed, 152 insertions(+), 157 deletions(-)
 delete mode 100644 pkgs/applications/misc/digitalbitbox/default.nix
 create mode 100644 pkgs/by-name/di/digitalbitbox/package.nix

diff --git a/pkgs/applications/misc/digitalbitbox/default.nix b/pkgs/applications/misc/digitalbitbox/default.nix
deleted file mode 100644
index fd805af2cdea..000000000000
--- a/pkgs/applications/misc/digitalbitbox/default.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-{
-  mkDerivation,
-  lib,
-  autoreconfHook,
-  curl,
-  fetchFromGitHub,
-  git,
-  libevent,
-  libtool,
-  qrencode,
-  udev,
-  libusb1,
-  makeWrapper,
-  pkg-config,
-  qtbase,
-  qttools,
-  qtwebsockets,
-  qtmultimedia,
-  udevRule51 ? ''
-    SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
-  '',
-  udevRule52 ? ''
-    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
-  '',
-  udevCheckHook,
-  writeText,
-}:
-
-# Enabling the digitalbitbox program
-#
-#     programs.digitalbitbox.enable = true;
-#
-# will install the digitalbitbox package and enable the corresponding hardware
-# module and is by far the easiest way to get started with the Digital Bitbox on
-# NixOS.
-
-# In case you install the package only, please be aware that you may need to
-# apply some udev rules to allow the application to identify and access your
-# wallet. In a nixos-configuration, one may accomplish this by enabling the
-# digitalbitbox hardware module
-#
-#     hardware.digitalbitbox.enable = true;
-#
-# or by adding the digitalbitbox package to system.udev.packages
-#
-#     system.udev.packages = [ pkgs.digitalbitbox ];
-
-# See https://digitalbitbox.com/start_linux for more information.
-let
-  copyUdevRuleToOutput = name: rule: "cp ${writeText name rule} $out/etc/udev/rules.d/${name}";
-in
-mkDerivation rec {
-  pname = "digitalbitbox";
-  version = "3.0.0";
-
-  src = fetchFromGitHub {
-    owner = "digitalbitbox";
-    repo = "dbb-app";
-    rev = "v${version}";
-    sha256 = "ig3+TdYv277D9GVnkRSX6nc6D6qruUOw/IQdQCK6FoA=";
-  };
-
-  # configure.ac:23: error: AC_CONFIG_MACRO_DIR can only be used once
-  postPatch = ''
-    sed -i "23d" src/hidapi/configure.ac
-  '';
-
-  nativeBuildInputs = [
-    autoreconfHook
-    curl
-    git
-    makeWrapper
-    pkg-config
-    qttools
-    udevCheckHook
-  ];
-
-  buildInputs = [
-    libevent
-    libtool
-    udev
-    libusb1
-    qrencode
-
-    qtbase
-    qtwebsockets
-    qtmultimedia
-  ];
-
-  LUPDATE = "${qttools.dev}/bin/lupdate";
-  LRELEASE = "${qttools.dev}/bin/lrelease";
-  MOC = "${qtbase.dev}/bin/moc";
-  QTDIR = qtbase.dev;
-  RCC = "${qtbase.dev}/bin/rcc";
-  UIC = "${qtbase.dev}/bin/uic";
-
-  configureFlags = [
-    "--enable-libusb"
-  ];
-
-  hardeningDisable = [
-    "format"
-  ];
-
-  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : $out/lib" ];
-
-  postInstall = ''
-    mkdir -p "$out/lib"
-    cp src/libbtc/.libs/*.so* $out/lib
-    cp src/libbtc/src/secp256k1/.libs/*.so* $out/lib
-    cp src/hidapi/libusb/.libs/*.so* $out/lib
-    cp src/univalue/.libs/*.so* $out/lib
-
-    # Provide udev rules as documented in https://digitalbitbox.com/start_linux
-    mkdir -p "$out/etc/udev/rules.d"
-    ${copyUdevRuleToOutput "51-hid-digitalbox.rules" udevRule51}
-    ${copyUdevRuleToOutput "52-hid-digitalbox.rules" udevRule52}
-  '';
-
-  # remove forbidden references to $TMPDIR
-  preFixup = ''
-    for f in "$out"/{bin,lib}/*; do
-      if [ -f "$f" ] && isELF "$f"; then
-        patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" "$f"
-      fi
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  doInstallCheck = true;
-
-  meta = with lib; {
-    description = "QT based application for the Digital Bitbox hardware wallet";
-    longDescription = ''
-      Digital Bitbox provides dbb-app, a GUI tool, and dbb-cli, a CLI tool, to manage Digital Bitbox devices.
-
-      This package will only install the dbb-app and dbb-cli, however; in order for these applications to identify and access Digital Bitbox devices, one may want to enable the digitalbitbox hardware module by adding
-
-          hardware.digitalbitbox.enable = true;
-
-      to the configuration which is equivalent to adding this package to the udev.packages list.
-
-
-      The easiest way to use the digitalbitbox package in NixOS is by adding
-
-          programs.digitalbitbox.enable = true;
-
-      to the configuration which installs the package and enables the hardware module.
-    '';
-    homepage = "https://digitalbitbox.com/";
-    license = licenses.mit;
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/by-name/di/digitalbitbox/package.nix b/pkgs/by-name/di/digitalbitbox/package.nix
new file mode 100644
index 000000000000..f9115ec59ba9
--- /dev/null
+++ b/pkgs/by-name/di/digitalbitbox/package.nix
@@ -0,0 +1,152 @@
+{
+  stdenv,
+  lib,
+  autoreconfHook,
+  curl,
+  fetchFromGitHub,
+  git,
+  libevent,
+  libtool,
+  libsForQt5,
+  qrencode,
+  udev,
+  libusb1,
+  makeWrapper,
+  pkg-config,
+  udevRule51 ? ''
+    SUBSYSTEM=="usb", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbb%n", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402"
+  '',
+  udevRule52 ? ''
+    KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2402", TAG+="uaccess", TAG+="udev-acl", SYMLINK+="dbbf%n"
+  '',
+  udevCheckHook,
+  writeText,
+}:
+
+# Enabling the digitalbitbox program
+#
+#     programs.digitalbitbox.enable = true;
+#
+# will install the digitalbitbox package and enable the corresponding hardware
+# module and is by far the easiest way to get started with the Digital Bitbox on
+# NixOS.
+
+# In case you install the package only, please be aware that you may need to
+# apply some udev rules to allow the application to identify and access your
+# wallet. In a nixos-configuration, one may accomplish this by enabling the
+# digitalbitbox hardware module
+#
+#     hardware.digitalbitbox.enable = true;
+#
+# or by adding the digitalbitbox package to system.udev.packages
+#
+#     system.udev.packages = [ pkgs.digitalbitbox ];
+
+# See https://digitalbitbox.com/start_linux for more information.
+let
+  copyUdevRuleToOutput = name: rule: "cp ${writeText name rule} $out/etc/udev/rules.d/${name}";
+in
+stdenv.mkDerivation rec {
+  pname = "digitalbitbox";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "digitalbitbox";
+    repo = "dbb-app";
+    rev = "v${version}";
+    sha256 = "ig3+TdYv277D9GVnkRSX6nc6D6qruUOw/IQdQCK6FoA=";
+  };
+
+  # configure.ac:23: error: AC_CONFIG_MACRO_DIR can only be used once
+  postPatch = ''
+    sed -i "23d" src/hidapi/configure.ac
+  '';
+
+  nativeBuildInputs = [
+    autoreconfHook
+    curl
+    git
+    makeWrapper
+    pkg-config
+    libsForQt5.qttools
+    udevCheckHook
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    libevent
+    libtool
+    udev
+    libusb1
+    qrencode
+    libsForQt5.qtbase
+    libsForQt5.qtwebsockets
+    libsForQt5.qtmultimedia
+  ];
+
+  LUPDATE = "${libsForQt5.qttools.dev}/bin/lupdate";
+  LRELEASE = "${libsForQt5.qttools.dev}/bin/lrelease";
+  MOC = "${libsForQt5.qtbase.dev}/bin/moc";
+  QTDIR = libsForQt5.qtbase.dev;
+  RCC = "${libsForQt5.qtbase.dev}/bin/rcc";
+  UIC = "${libsForQt5.qtbase.dev}/bin/uic";
+
+  configureFlags = [
+    "--enable-libusb"
+  ];
+
+  hardeningDisable = [
+    "format"
+  ];
+
+  qtWrapperArgs = [ "--prefix LD_LIBRARY_PATH : $out/lib" ];
+
+  postInstall = ''
+    mkdir -p "$out/lib"
+    cp src/libbtc/.libs/*.so* $out/lib
+    cp src/libbtc/src/secp256k1/.libs/*.so* $out/lib
+    cp src/hidapi/libusb/.libs/*.so* $out/lib
+    cp src/univalue/.libs/*.so* $out/lib
+
+    # Provide udev rules as documented in https://digitalbitbox.com/start_linux
+    mkdir -p "$out/etc/udev/rules.d"
+    ${copyUdevRuleToOutput "51-hid-digitalbox.rules" udevRule51}
+    ${copyUdevRuleToOutput "52-hid-digitalbox.rules" udevRule52}
+  '';
+
+  # remove forbidden references to $TMPDIR
+  preFixup = ''
+    for f in "$out"/{bin,lib}/*; do
+      if [ -f "$f" ] && isELF "$f"; then
+        patchelf --shrink-rpath --allowed-rpath-prefixes "$NIX_STORE" "$f"
+      fi
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  doInstallCheck = true;
+
+  meta = with lib; {
+    description = "QT based application for the Digital Bitbox hardware wallet";
+    longDescription = ''
+      Digital Bitbox provides dbb-app, a GUI tool, and dbb-cli, a CLI tool, to manage Digital Bitbox devices.
+
+      This package will only install the dbb-app and dbb-cli, however; in order for these applications to identify and access Digital Bitbox devices, one may want to enable the digitalbitbox hardware module by adding
+
+          hardware.digitalbitbox.enable = true;
+
+      to the configuration which is equivalent to adding this package to the udev.packages list.
+
+
+      The easiest way to use the digitalbitbox package in NixOS is by adding
+
+          programs.digitalbitbox.enable = true;
+
+      to the configuration which installs the package and enables the hardware module.
+    '';
+    homepage = "https://digitalbitbox.com/";
+    license = licenses.mit;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4226903662bf..90710a5cb6ad 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -403,8 +403,6 @@ with pkgs;
     name = "die-hook";
   } ../build-support/setup-hooks/die.sh;
 
-  digitalbitbox = libsForQt5.callPackage ../applications/misc/digitalbitbox { };
-
   devShellTools = callPackage ../build-support/dev-shell-tools { };
 
   dockerTools = callPackage ../build-support/docker {
