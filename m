From: "Fazzi" <faaris.ansari@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xone-dongle-firmware: rename from xow_dongle-firmware
Date: Thu, 18 Dec 2025 20:45:09 +0000
Message-ID: <472163.patch.a39e0361682b@nixpkgs.nixlore.dev>
In-Reply-To: <472163@nixpkgs.nixlore.dev>
References: <472163@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472163/commits/a39e0361682bd1ce3870e66b68f7d8dd087026f3
X-GitHub-Login: fxzzi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/hardware/all-firmware.nix       |  2 +-
 nixos/modules/hardware/xone.nix               |  2 +-
 .../xo/xone-dongle-firmware/package.nix       | 64 +++++++++++++++++++
 .../xo/xow_dongle-firmware/package.nix        | 64 -------------------
 pkgs/top-level/aliases.nix                    |  1 +
 5 files changed, 67 insertions(+), 66 deletions(-)
 create mode 100644 pkgs/by-name/xo/xone-dongle-firmware/package.nix
 delete mode 100644 pkgs/by-name/xo/xow_dongle-firmware/package.nix

diff --git a/nixos/modules/hardware/all-firmware.nix b/nixos/modules/hardware/all-firmware.nix
index fc93b74003d2..35e34c305a05 100644
--- a/nixos/modules/hardware/all-firmware.nix
+++ b/nixos/modules/hardware/all-firmware.nix
@@ -91,7 +91,7 @@ in
           broadcom-bt-firmware
           b43Firmware_5_1_138
           b43Firmware_6_30_163_46
-          xow_dongle-firmware
+          xone-dongle-firmware
         ]
         ++ lib.optionals pkgs.stdenv.hostPlatform.isx86 [
           facetimehd-calibration
diff --git a/nixos/modules/hardware/xone.nix b/nixos/modules/hardware/xone.nix
index f2b2bf668d1d..a20f4e9451ff 100644
--- a/nixos/modules/hardware/xone.nix
+++ b/nixos/modules/hardware/xone.nix
@@ -20,7 +20,7 @@ in
       ];
       extraModulePackages = with config.boot.kernelPackages; [ xone ];
     };
-    hardware.firmware = [ pkgs.xow_dongle-firmware ];
+    hardware.firmware = [ pkgs.xone-dongle-firmware ];
     hardware.xpad-noone.enable = lib.mkDefault true;
   };
 
diff --git a/pkgs/by-name/xo/xone-dongle-firmware/package.nix b/pkgs/by-name/xo/xone-dongle-firmware/package.nix
new file mode 100644
index 000000000000..25ccc54e620c
--- /dev/null
+++ b/pkgs/by-name/xo/xone-dongle-firmware/package.nix
@@ -0,0 +1,64 @@
+{
+  stdenvNoCC,
+  lib,
+  fetchurl,
+  cabextract,
+}:
+stdenvNoCC.mkDerivation {
+  pname = "xone-dongle-firmware";
+  version = "0-unstable-2025-12-18";
+
+  srcs = [
+    (fetchurl {
+      url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2017/03/2ea9591b-f751-442c-80ce-8f4692cdc67b_6b555a3a288153cf04aec6e03cba360afe2fce34.cab";
+      hash = "sha256-2Jpy6NwQt8TxbVyIf+f1TDTCIAWsHzYHBNXZRiJY7zI=";
+    })
+    (fetchurl {
+      url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
+      hash = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";
+    })
+    (fetchurl {
+      url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/06/1dbd7cb4-53bc-4857-a5b0-5955c8acaf71_9081931e7d664429a93ffda0db41b7545b7ac257.cab";
+      hash = "sha256-kN2R+2dGDTh0B/2BCcDn0PGPS2Wb4PYtuFihhJ6tLuA=";
+    })
+    (fetchurl {
+      url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2017/08/aeff215c-3bc4-4d36-a3ea-e14bfa8fa9d2_e58550c4f74a27e51e5cb6868b10ff633fa77164.cab";
+      hash = "sha256-Wo+62VIeWMxpeoc0cgykl2cwmAItYdkaiL5DMALM2PI=";
+    })
+  ];
+
+  nativeBuildInputs = [ cabextract ];
+
+  unpackPhase = ''
+    srcs=($srcs)
+
+    cabextract -F FW_ACC_00U.bin ''${srcs[0]}
+    mv FW_ACC_00U.bin xone_dongle_02e6.bin
+
+    cabextract -F FW_ACC_00U.bin ''${srcs[1]}
+    mv FW_ACC_00U.bin xone_dongle_02fe.bin
+
+    cabextract -F FW_ACC_CL.bin ''${srcs[2]}
+    mv FW_ACC_CL.bin xone_dongle_02f9.bin
+
+    cabextract -F FW_ACC_BR.bin ''${srcs[3]}
+    mv FW_ACC_BR.bin xone_dongle_091e.bin
+  '';
+
+  installPhase = ''
+    mkdir -p $out/lib/firmware/
+    cp xone_dongle_*.bin $out/lib/firmware/
+  '';
+
+  meta = {
+    description = "Xbox One wireless dongle firmware";
+    homepage = "https://www.microsoft.com/en-us/d/xbox-wireless-adapter-for-windows/91dqrb97l130";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [
+      rhysmdnz
+      fazzi
+    ];
+    platforms = lib.platforms.linux;
+    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
+  };
+}
diff --git a/pkgs/by-name/xo/xow_dongle-firmware/package.nix b/pkgs/by-name/xo/xow_dongle-firmware/package.nix
deleted file mode 100644
index 1d5f1d6c2e56..000000000000
--- a/pkgs/by-name/xo/xow_dongle-firmware/package.nix
+++ /dev/null
@@ -1,64 +0,0 @@
-{
-  stdenvNoCC,
-  lib,
-  fetchurl,
-  cabextract,
-}:
-stdenvNoCC.mkDerivation {
-  pname = "xow-dongle-firmware";
-  version = "0-unstable-2025-12-18";
-
-  srcs = [
-    (fetchurl {
-      url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2017/03/2ea9591b-f751-442c-80ce-8f4692cdc67b_6b555a3a288153cf04aec6e03cba360afe2fce34.cab";
-      hash = "sha256-2Jpy6NwQt8TxbVyIf+f1TDTCIAWsHzYHBNXZRiJY7zI=";
-    })
-    (fetchurl {
-      url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/07/1cd6a87c-623f-4407-a52d-c31be49e925c_e19f60808bdcbfbd3c3df6be3e71ffc52e43261e.cab";
-      hash = "sha256-ZXNqhP9ANmRbj47GAr7ZGrY1MBnJyzIz3sq5/uwPbwQ=";
-    })
-    (fetchurl {
-      url = "https://catalog.s.download.windowsupdate.com/c/msdownload/update/driver/drvs/2017/06/1dbd7cb4-53bc-4857-a5b0-5955c8acaf71_9081931e7d664429a93ffda0db41b7545b7ac257.cab";
-      hash = "sha256-kN2R+2dGDTh0B/2BCcDn0PGPS2Wb4PYtuFihhJ6tLuA=";
-    })
-    (fetchurl {
-      url = "https://catalog.s.download.windowsupdate.com/d/msdownload/update/driver/drvs/2017/08/aeff215c-3bc4-4d36-a3ea-e14bfa8fa9d2_e58550c4f74a27e51e5cb6868b10ff633fa77164.cab";
-      hash = "sha256-Wo+62VIeWMxpeoc0cgykl2cwmAItYdkaiL5DMALM2PI=";
-    })
-  ];
-
-  nativeBuildInputs = [ cabextract ];
-
-  unpackPhase = ''
-    srcs=($srcs)
-
-    cabextract -F FW_ACC_00U.bin ''${srcs[0]}
-    mv FW_ACC_00U.bin xone_dongle_02e6.bin
-
-    cabextract -F FW_ACC_00U.bin ''${srcs[1]}
-    mv FW_ACC_00U.bin xone_dongle_02fe.bin
-
-    cabextract -F FW_ACC_CL.bin ''${srcs[2]}
-    mv FW_ACC_CL.bin xone_dongle_02f9.bin
-
-    cabextract -F FW_ACC_BR.bin ''${srcs[3]}
-    mv FW_ACC_BR.bin xone_dongle_091e.bin
-  '';
-
-  installPhase = ''
-    mkdir -p $out/lib/firmware/
-    cp xone_dongle_*.bin $out/lib/firmware/
-  '';
-
-  meta = {
-    description = "Xbox One wireless dongle firmware";
-    homepage = "https://www.microsoft.com/en-us/d/xbox-wireless-adapter-for-windows/91dqrb97l130";
-    license = lib.licenses.unfree;
-    maintainers = with lib.maintainers; [
-      rhysmdnz
-      fazzi
-    ];
-    platforms = lib.platforms.linux;
-    sourceProvenance = [ lib.sourceTypes.binaryFirmware ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 287bbf8e3094..774ae09f3be4 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1952,6 +1952,7 @@ mapAliases {
   xorg-autoconf = util-macros; # Added 2025-08-18
   xorgdocs = xorg-docs; # Added 2026-01-19
   xorgsgmldoctools = xorg-sgml-doctools; # Added 2026-01-19
+  xow_dongle-firmware = throw "'xow_dongle-firmware' has been renamed to/replaced by 'xone-dongle-firmware'"; # Added 2025-12-30
   xsw = throw "'xsw' has been removed due to lack of upstream maintenance"; # Added 2025-08-22
   xsynth-dssi = throw "'xsynth-dssi' was removed due to lack of upstream maintenance and relying on gtk2"; # Added 2025-12-02
   xtrap = throw "XTrap was a proposed X11 extension that hasn't been in Xorg since X11R6 in 1994, it is deprecated and archived upstream."; # added 2025-12-13
