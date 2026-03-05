From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] device-tree_rpi: migrate to by-name
Date: Thu, 05 Mar 2026 00:35:28 +0000
Message-ID: <496737.patch.a89c8e48b7ff@nixpkgs.nixlore.dev>
In-Reply-To: <496737@nixpkgs.nixlore.dev>
References: <496737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496737/commits/a89c8e48b7ffeb122ee53691131ddb74402b92f3
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/device-tree_rpi/package.nix   | 42 +++++++++++++++++++
 .../linux/device-tree/raspberrypi.nix         | 42 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 42 insertions(+), 44 deletions(-)
 create mode 100644 pkgs/by-name/de/device-tree_rpi/package.nix
 delete mode 100644 pkgs/os-specific/linux/device-tree/raspberrypi.nix

diff --git a/pkgs/by-name/de/device-tree_rpi/package.nix b/pkgs/by-name/de/device-tree_rpi/package.nix
new file mode 100644
index 000000000000..0e80cfad8605
--- /dev/null
+++ b/pkgs/by-name/de/device-tree_rpi/package.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  raspberrypifw,
+}:
+
+stdenvNoCC.mkDerivation {
+  pname = "raspberrypi-dtbs";
+  version = raspberrypifw.version;
+  nativeBuildInputs = [ raspberrypifw ];
+
+  # Rename DTBs so u-boot finds them, like linux-rpi.nix
+  buildCommand = ''
+    mkdir -p $out/broadcom/
+    cd $out/broadcom/
+
+    cp ${raspberrypifw}/share/raspberrypi/boot/bcm*.dtb .
+
+    cp bcm2708-rpi-zero-w.dtb bcm2835-rpi-zero-w.dtb
+    cp bcm2708-rpi-b.dtb bcm2835-rpi-a.dtb
+    cp bcm2708-rpi-b.dtb bcm2835-rpi-b.dtb
+    cp bcm2708-rpi-b.dtb bcm2835-rpi-b-rev2.dtb
+    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-a-plus
+    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-b-plus
+    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-zero.dtb
+    cp bcm2708-rpi-cm.dtb bcm2835-rpi-cm.dtb
+    cp bcm2709-rpi-2-b.dtb bcm2836-rpi-2-b.dtb
+    cp bcm2710-rpi-3-b.dtb bcm2837-rpi-3-b.dtb
+    cp bcm2710-rpi-3-b-plus.dtb bcm2837-rpi-3-b-plus.dtb
+    cp bcm2710-rpi-cm3.dtb bcm2837-rpi-cm3.dtb
+    cp bcm2711-rpi-4-b.dtb bcm2838-rpi-4-b.dtb
+  '';
+
+  passthru = {
+    # Compatible overlays that may be used
+    overlays = "${raspberrypifw}/share/raspberrypi/boot/overlays";
+  };
+  meta = {
+    inherit (raspberrypifw.meta) homepage license;
+    description = "DTBs for the Raspberry Pi";
+  };
+}
diff --git a/pkgs/os-specific/linux/device-tree/raspberrypi.nix b/pkgs/os-specific/linux/device-tree/raspberrypi.nix
deleted file mode 100644
index 0e80cfad8605..000000000000
--- a/pkgs/os-specific/linux/device-tree/raspberrypi.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  raspberrypifw,
-}:
-
-stdenvNoCC.mkDerivation {
-  pname = "raspberrypi-dtbs";
-  version = raspberrypifw.version;
-  nativeBuildInputs = [ raspberrypifw ];
-
-  # Rename DTBs so u-boot finds them, like linux-rpi.nix
-  buildCommand = ''
-    mkdir -p $out/broadcom/
-    cd $out/broadcom/
-
-    cp ${raspberrypifw}/share/raspberrypi/boot/bcm*.dtb .
-
-    cp bcm2708-rpi-zero-w.dtb bcm2835-rpi-zero-w.dtb
-    cp bcm2708-rpi-b.dtb bcm2835-rpi-a.dtb
-    cp bcm2708-rpi-b.dtb bcm2835-rpi-b.dtb
-    cp bcm2708-rpi-b.dtb bcm2835-rpi-b-rev2.dtb
-    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-a-plus
-    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-b-plus
-    cp bcm2708-rpi-b-plus.dtb bcm2835-rpi-zero.dtb
-    cp bcm2708-rpi-cm.dtb bcm2835-rpi-cm.dtb
-    cp bcm2709-rpi-2-b.dtb bcm2836-rpi-2-b.dtb
-    cp bcm2710-rpi-3-b.dtb bcm2837-rpi-3-b.dtb
-    cp bcm2710-rpi-3-b-plus.dtb bcm2837-rpi-3-b-plus.dtb
-    cp bcm2710-rpi-cm3.dtb bcm2837-rpi-cm3.dtb
-    cp bcm2711-rpi-4-b.dtb bcm2838-rpi-4-b.dtb
-  '';
-
-  passthru = {
-    # Compatible overlays that may be used
-    overlays = "${raspberrypifw}/share/raspberrypi/boot/overlays";
-  };
-  meta = {
-    inherit (raspberrypifw.meta) homepage license;
-    description = "DTBs for the Raspberry Pi";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d57ac640cf35..5f728ab0a41e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -382,8 +382,6 @@ with pkgs;
   ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
   ollama-vulkan = callPackage ../by-name/ol/ollama/package.nix { acceleration = "vulkan"; };
 
-  device-tree_rpi = callPackage ../os-specific/linux/device-tree/raspberrypi.nix { };
-
   diffPlugins = (callPackage ../build-support/plugins.nix { }).diffPlugins;
 
   dieHook = makeSetupHook {
