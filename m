From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] wpa_supplicant_gui: migrate to by-name
Date: Mon, 20 Apr 2026 17:57:42 +0000
Message-ID: <511813.patch.89f298ca500e@nixpkgs.nixlore.dev>
In-Reply-To: <511813@nixpkgs.nixlore.dev>
References: <511813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/511813/commits/89f298ca500e9804ddc47ccf4d1b3dd29592fd3a
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../by-name/wp/wpa_supplicant_gui/package.nix | 47 +++++++++++++++++++
 pkgs/os-specific/linux/wpa_supplicant/gui.nix | 46 ------------------
 pkgs/top-level/all-packages.nix               |  2 -
 3 files changed, 47 insertions(+), 48 deletions(-)
 create mode 100644 pkgs/by-name/wp/wpa_supplicant_gui/package.nix
 delete mode 100644 pkgs/os-specific/linux/wpa_supplicant/gui.nix

diff --git a/pkgs/by-name/wp/wpa_supplicant_gui/package.nix b/pkgs/by-name/wp/wpa_supplicant_gui/package.nix
new file mode 100644
index 000000000000..efb73f3fe865
--- /dev/null
+++ b/pkgs/by-name/wp/wpa_supplicant_gui/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  qt5,
+  inkscape,
+  imagemagick,
+  wpa_supplicant,
+}:
+
+stdenv.mkDerivation {
+  pname = "wpa_gui";
+  inherit (wpa_supplicant) version src patches;
+
+  buildInputs = [
+    qt5.qtbase
+  ];
+
+  nativeBuildInputs = [
+    qt5.qmake
+    inkscape
+    imagemagick
+    qt5.wrapQtAppsHook
+  ];
+
+  postPatch = ''
+    cd wpa_supplicant/wpa_gui-qt4
+  '';
+
+  postBuild = ''
+    make -C icons
+  '';
+
+  postInstall = ''
+    mkdir -pv $out/{bin,share/applications,share/icons}
+    cp -v wpa_gui $out/bin
+    cp -v wpa_gui.desktop $out/share/applications
+    cp -av icons/hicolor $out/share/icons
+  '';
+
+  meta = {
+    description = "Qt-based GUI for wpa_supplicant";
+    mainProgram = "wpa_gui";
+    homepage = "https://hostap.epitest.fi/wpa_supplicant/";
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/os-specific/linux/wpa_supplicant/gui.nix b/pkgs/os-specific/linux/wpa_supplicant/gui.nix
deleted file mode 100644
index b91d46bca6a6..000000000000
--- a/pkgs/os-specific/linux/wpa_supplicant/gui.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  stdenv,
-  qtbase,
-  qmake,
-  inkscape,
-  imagemagick,
-  wrapQtAppsHook,
-  wpa_supplicant,
-}:
-
-stdenv.mkDerivation {
-  pname = "wpa_gui";
-  inherit (wpa_supplicant) version src patches;
-
-  buildInputs = [ qtbase ];
-  nativeBuildInputs = [
-    qmake
-    inkscape
-    imagemagick
-    wrapQtAppsHook
-  ];
-
-  postPatch = ''
-    cd wpa_supplicant/wpa_gui-qt4
-  '';
-
-  postBuild = ''
-    make -C icons
-  '';
-
-  postInstall = ''
-    mkdir -pv $out/{bin,share/applications,share/icons}
-    cp -v wpa_gui $out/bin
-    cp -v wpa_gui.desktop $out/share/applications
-    cp -av icons/hicolor $out/share/icons
-  '';
-
-  meta = {
-    description = "Qt-based GUI for wpa_supplicant";
-    mainProgram = "wpa_gui";
-    homepage = "https://hostap.epitest.fi/wpa_supplicant/";
-    license = lib.licenses.bsd3;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 312d732b0ba0..e835f5cee1ed 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8661,8 +8661,6 @@ with pkgs;
 
   wpa_supplicant = callPackage ../os-specific/linux/wpa_supplicant { };
 
-  wpa_supplicant_gui = libsForQt5.callPackage ../os-specific/linux/wpa_supplicant/gui.nix { };
-
   inherit
     ({
       zfs_2_3 = callPackage ../os-specific/linux/zfs/2_3.nix {
