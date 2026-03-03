From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] raspberrypifw: migrate to by-name
Date: Tue, 03 Mar 2026 22:47:02 +0000
Message-ID: <496369.patch.c2652c9bf4ca@nixpkgs.nixlore.dev>
In-Reply-To: <496369@nixpkgs.nixlore.dev>
References: <496369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496369/commits/c2652c9bf4caffede79c636b86d6c51587cee6b7
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ra/raspberrypifw/package.nix     | 37 +++++++++++++++++++
 .../linux/firmware/raspberrypi/default.nix    | 37 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 3 files changed, 37 insertions(+), 38 deletions(-)
 create mode 100644 pkgs/by-name/ra/raspberrypifw/package.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/raspberrypi/default.nix

diff --git a/pkgs/by-name/ra/raspberrypifw/package.nix b/pkgs/by-name/ra/raspberrypifw/package.nix
new file mode 100644
index 000000000000..c550039bdd7b
--- /dev/null
+++ b/pkgs/by-name/ra/raspberrypifw/package.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  # NOTE: this should be updated with linux_rpi
+  pname = "raspberrypi-firmware";
+  version = "1.20250430";
+
+  src = fetchFromGitHub {
+    owner = "raspberrypi";
+    repo = "firmware";
+    rev = version;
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
+    maintainers = [ ];
+    # Hash mismatch on source, mystery.
+    # Maybe due to https://github.com/NixOS/nix/issues/847
+    broken = stdenvNoCC.hostPlatform.isDarwin;
+  };
+}
diff --git a/pkgs/os-specific/linux/firmware/raspberrypi/default.nix b/pkgs/os-specific/linux/firmware/raspberrypi/default.nix
deleted file mode 100644
index c550039bdd7b..000000000000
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
-  meta = {
-    description = "Firmware for the Raspberry Pi board";
-    homepage = "https://github.com/raspberrypi/firmware";
-    license = lib.licenses.unfreeRedistributableFirmware; # See https://github.com/raspberrypi/firmware/blob/master/boot/LICENCE.broadcom
-    maintainers = [ ];
-    # Hash mismatch on source, mystery.
-    # Maybe due to https://github.com/NixOS/nix/issues/847
-    broken = stdenvNoCC.hostPlatform.isDarwin;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b7dd32a0c162..50fcdecb120c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8851,7 +8851,6 @@ with pkgs;
     }
   );
 
-  raspberrypifw = callPackage ../os-specific/linux/firmware/raspberrypi { };
   raspberrypi-armstubs = callPackage ../os-specific/linux/firmware/raspberrypi/armstubs.nix { };
 
   rfkill_udev = callPackage ../os-specific/linux/rfkill/udev.nix { };
