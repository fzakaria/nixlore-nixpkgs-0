From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b43Firmware_6_30_163_46: migrate to by-name
Date: Sat, 14 Nov 2026 16:57:58 +0000
Message-ID: <588272.patch.6a21b7dc915a@nixpkgs.nixlore.dev>
In-Reply-To: <588272@nixpkgs.nixlore.dev>
References: <588272@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588272/commits/6a21b7dc915ab5468be4b448285e5838a12832ee
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../b4/b43Firmware_6_30_163_46/package.nix    | 32 +++++++++++++++++++
 .../firmware/b43-firmware/6.30.163.46.nix     | 32 -------------------
 pkgs/top-level/all-packages.nix               |  4 ---
 3 files changed, 32 insertions(+), 36 deletions(-)
 create mode 100644 pkgs/by-name/b4/b43Firmware_6_30_163_46/package.nix
 delete mode 100644 pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix

diff --git a/pkgs/by-name/b4/b43Firmware_6_30_163_46/package.nix b/pkgs/by-name/b4/b43Firmware_6_30_163_46/package.nix
new file mode 100644
index 000000000000..a82d2de3d9c9
--- /dev/null
+++ b/pkgs/by-name/b4/b43Firmware_6_30_163_46/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchurl,
+  b43-fwcutter,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "b43-firmware";
+  version = "6.30.163.46";
+
+  src = fetchurl {
+    url = "https://github.com/minios-linux/b43-firmware/releases/download/b43-firmware/broadcom-wl-${finalAttrs.version}.tar.bz2";
+    hash = "sha256-oHw7ayd4M8fb5h2qUR+QjNZsXidj63oIWavDbNkzXC0=";
+  };
+
+  nativeBuildInputs = [ b43-fwcutter ];
+
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/lib/firmware
+    b43-fwcutter -w $out/lib/firmware *.wl_apsta.o
+  '';
+
+  meta = {
+    description = "Firmware for cards supported by the b43 kernel module";
+    homepage = "https://wireless.wiki.kernel.org/en/users/drivers/b43";
+    downloadPage = "http://www.lwfinger.com/b43-firmware";
+    license = lib.licenses.unfree;
+    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
+  };
+})
diff --git a/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix b/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
deleted file mode 100644
index a82d2de3d9c9..000000000000
--- a/pkgs/os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
+++ /dev/null
@@ -1,32 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchurl,
-  b43-fwcutter,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "b43-firmware";
-  version = "6.30.163.46";
-
-  src = fetchurl {
-    url = "https://github.com/minios-linux/b43-firmware/releases/download/b43-firmware/broadcom-wl-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-oHw7ayd4M8fb5h2qUR+QjNZsXidj63oIWavDbNkzXC0=";
-  };
-
-  nativeBuildInputs = [ b43-fwcutter ];
-
-  sourceRoot = ".";
-
-  installPhase = ''
-    mkdir -p $out/lib/firmware
-    b43-fwcutter -w $out/lib/firmware *.wl_apsta.o
-  '';
-
-  meta = {
-    description = "Firmware for cards supported by the b43 kernel module";
-    homepage = "https://wireless.wiki.kernel.org/en/users/drivers/b43";
-    downloadPage = "http://www.lwfinger.com/b43-firmware";
-    license = lib.licenses.unfree;
-    sourceProvenance = with lib.sourceTypes; [ binaryFirmware ];
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 39785bc15551..36c3aa551933 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7168,10 +7168,6 @@ with pkgs;
     enableUnstable = true;
   };
 
-  b43Firmware_6_30_163_46 =
-    callPackage ../os-specific/linux/firmware/b43-firmware/6.30.163.46.nix
-      { };
-
   batctl = callPackage ../os-specific/linux/batman-adv/batctl.nix { };
 
   bluez5 = bluez;
