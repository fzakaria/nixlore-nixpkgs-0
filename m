From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] raspberrypi-{armstubs,firmware}: migrate to by-name
Date: Wed, 06 Aug 2025 18:14:44 +0000
Message-ID: <431526.patch.6e1c0f941f09@nixpkgs.nixlore.dev>
In-Reply-To: <431526@nixpkgs.nixlore.dev>
References: <431526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431526/commits/6e1c0f941f097e5e333dc992748535a6b09df8d5
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

raspberrypi-{armstubs,firmware}: refactor package definitions
---
 .../ra/raspberrypi-armstubs/package.nix       | 67 +++++++++++++++++++
 .../ra/raspberrypi-firmware/package.nix       | 37 ++++++++++
 .../linux/firmware/raspberrypi/armstubs.nix   | 67 -------------------
 .../linux/firmware/raspberrypi/default.nix    | 37 ----------
 pkgs/top-level/all-packages.nix               |  3 -
 5 files changed, 104 insertions(+), 107 deletions(-)
 create mode 100644 pkgs/by-name/ra/raspberrypi-armstubs/package.nix
 create mode 100644 pkgs/by-name/ra/raspberrypi-firmware/package.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/raspberrypi/default.nix

diff --git a/pkgs/by-name/ra/raspberrypi-armstubs/package.nix b/pkgs/by-name/ra/raspberrypi-armstubs/package.nix
new file mode 100644
index 000000000000..7a7a5cb20b1e
--- /dev/null
+++ b/pkgs/by-name/ra/raspberrypi-armstubs/package.nix
@@ -0,0 +1,67 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+}:
+
+let
+  inherit (lib) optionals;
+in
+stdenv.mkDerivation {
+  pname = "raspberrypi-armstubs";
+  version = "unstable-2022-07-11";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "tools";
+    rev = "439b6198a9b340de5998dd14a26a0d9d38a6bcac";
+    hash = "sha512-KMHgj73eXHT++IE8DbCsFeJ87ngc9R3XxMUJy4Z3s4/MtMeB9zblADHkyJqz9oyeugeJTrDtuVETPBRo7M4Y8A==";
+  };
+
+  env.NIX_CFLAGS_COMPILE = toString [
+    "-march=armv8-a+crc"
+  ];
+
+  preConfigure = ''
+    cd armstubs
+  '';
+
+  makeFlags = [
+    "CC8=${stdenv.cc.targetPrefix}cc"
+    "LD8=${stdenv.cc.targetPrefix}ld"
+    "OBJCOPY8=${stdenv.cc.targetPrefix}objcopy"
+    "OBJDUMP8=${stdenv.cc.targetPrefix}objdump"
+    "CC7=${stdenv.cc.targetPrefix}cc"
+    "LD7=${stdenv.cc.targetPrefix}ld"
+    "OBJCOPY7=${stdenv.cc.targetPrefix}objcopy"
+    "OBJDUMP7=${stdenv.cc.targetPrefix}objdump"
+  ]
+  ++ optionals (stdenv.hostPlatform.isAarch64) [
+    "armstub8.bin"
+    "armstub8-gic.bin"
+  ]
+  ++ optionals (stdenv.hostPlatform.isAarch32) [
+    "armstub7.bin"
+    "armstub8-32.bin"
+    "armstub8-32-gic.bin"
+  ];
+
+  installPhase = ''
+    runHook preInstall
+    mkdir -vp $out/
+    cp -v *.bin $out/
+    runHook postInstall
+  '';
+
+  meta = {
+    description = "Firmware related ARM stubs for the Raspberry Pi";
+    homepage = "https://github.com/raspberrypi/tools";
+    license = lib.licenses.bsd3;
+    platforms = [
+      "armv6l-linux"
+      "armv7l-linux"
+      "aarch64-linux"
+    ];
+    maintainers = with lib.maintainers; [ ];
+  };
+}
diff --git a/pkgs/by-name/ra/raspberrypi-firmware/package.nix b/pkgs/by-name/ra/raspberrypi-firmware/package.nix
new file mode 100644
index 000000000000..211792d98e30
--- /dev/null
+++ b/pkgs/by-name/ra/raspberrypi-firmware/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  # NOTE: this should be updated with linux_rpi
+  pname = "raspberrypi-firmware";
+  version = "1.20250430";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "firmware";
+    tag = finalAttrs.version;
+    hash = "sha256-U41EgEDny1R+JFktSC/3CE+2Qi7GJludj929ft49Nm0=";
+  };
+
+  installPhase = ''
+    mkdir -p $out/share/raspberrypi/
+    mv boot "$out/share/raspberrypi/"
+  '';
+
+  dontConfigure = true;
+  dontBuild = true;
+  dontFixup = true;
+
+  meta = {
+    description = "Firmware for the Raspberry Pi board";
+    homepage = "https://github.com/raspberrypi/firmware";
+    license = lib.licenses.unfreeRedistributableFirmware; # See https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom
+    maintainers = with lib.maintainers; [ dezgeg ];
+    # Hash mismatch on source, mystery.
+    # Maybe due to https://github.com/NixOS/nix/issues/847
+    broken = stdenvNoCC.hostPlatform.isDarwin;
+  };
+})
diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix b/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix
deleted file mode 100644
index b602c7532481..000000000000
--- a/pkgs/os-specific/linux/firmware/raspberrypi/armstubs.nix
+++ /dev/null
@@ -1,67 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-}:
-
-let
-  inherit (lib) optionals;
-in
-stdenv.mkDerivation {
-  pname = "raspberrypi-armstubs";
-  version = "unstable-2022-07-11";
-
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "tools";
-    rev = "439b6198a9b340de5998dd14a26a0d9d38a6bcac";
-    hash = "sha512-KMHgj73eXHT++IE8DbCsFeJ87ngc9R3XxMUJy4Z3s4/MtMeB9zblADHkyJqz9oyeugeJTrDtuVETPBRo7M4Y8A==";
-  };
-
-  env.NIX_CFLAGS_COMPILE = toString [
-    "-march=armv8-a+crc"
-  ];
-
-  preConfigure = ''
-    cd armstubs
-  '';
-
-  makeFlags = [
-    "CC8=${stdenv.cc.targetPrefix}cc"
-    "LD8=${stdenv.cc.targetPrefix}ld"
-    "OBJCOPY8=${stdenv.cc.targetPrefix}objcopy"
-    "OBJDUMP8=${stdenv.cc.targetPrefix}objdump"
-    "CC7=${stdenv.cc.targetPrefix}cc"
-    "LD7=${stdenv.cc.targetPrefix}ld"
-    "OBJCOPY7=${stdenv.cc.targetPrefix}objcopy"
-    "OBJDUMP7=${stdenv.cc.targetPrefix}objdump"
-  ]
-  ++ optionals (stdenv.hostPlatform.isAarch64) [
-    "armstub8.bin"
-    "armstub8-gic.bin"
-  ]
-  ++ optionals (stdenv.hostPlatform.isAarch32) [
-    "armstub7.bin"
-    "armstub8-32.bin"
-    "armstub8-32-gic.bin"
-  ];
-
-  installPhase = ''
-    runHook preInstall
-    mkdir -vp $out/
-    cp -v *.bin $out/
-    runHook postInstall
-  '';
-
-  meta = with lib; {
-    description = "Firmware related ARM stubs for the Raspberry Pi";
-    homepage = "https://github.com/raspberrypi/tools";
-    license = licenses.bsd3;
-    platforms = [
-      "armv6l-linux"
-      "armv7l-linux"
-      "aarch64-linux"
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
deleted file mode 100644
index 3844d9ca1716..000000000000
--- a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  # NOTE: this should be updated with linux_rpi
-  pname = "raspberrypi-firmware";
-  version = "1.20250430";
-
-  src = fetchFromGitHub {
-    owner = "raspberrypi";
-    repo = "firmware";
-    rev = version;
-    hash = "sha256-U41EgEDny1R+JFktSC/3CE+2Qi7GJludj929ft49Nm0=";
-  };
-
-  installPhase = ''
-    mkdir -p $out/share/raspberrypi/
-    mv boot "$out/share/raspberrypi/"
-  '';
-
-  dontConfigure = true;
-  dontBuild = true;
-  dontFixup = true;
-
-  meta = with lib; {
-    description = "Firmware for the Raspberry Pi board";
-    homepage = "https://github.com/raspberrypi/firmware";
-    license = licenses.unfreeRedistributableFirmware; # See https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom
-    maintainers = with maintainers; [ dezgeg ];
-    # Hash mismatch on source, mystery.
-    # Maybe due to https://github.com/NixOS/nix/issues/847
-    broken = stdenvNoCC.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index cb121c0af0a2..2dfe70ae1322 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11049,9 +11049,6 @@ with pkgs;
     }
   );
 
-  raspberrypifw = callPackage ../os-specific/linux/firmware/raspberrypi { };
-  raspberrypi-armstubs = callPackage ../os-specific/linux/firmware/raspberrypi/armstubs.nix { };
-
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
 
   sddm-astronaut = qt6Packages.callPackage ../data/themes/sddm-astronaut { };
