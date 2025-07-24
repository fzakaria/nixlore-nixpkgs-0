From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] plater: migrate to by-name
Date: Thu, 24 Jul 2025 14:23:45 +0000
Message-ID: <428075.patch.53479e04c4ad@nixpkgs.nixlore.dev>
In-Reply-To: <428075@nixpkgs.nixlore.dev>
References: <428075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428075/commits/53479e04c4adffeb4fb09870f2515ff488c9df2d
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

plater: refactor package definitions and meta

plater: unstable-2020-07-30 -> unstable-2025-03-24

plater: 2020-07-30 -> 1.0.0-unstable-2025-03-24

Co-authored-by: Aleksana <alexander.huang.y@gmail.com>
---
 pkgs/applications/misc/plater/default.nix | 57 -----------------------
 pkgs/by-name/pl/plater/package.nix        | 56 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 56 insertions(+), 59 deletions(-)
 delete mode 100644 pkgs/applications/misc/plater/default.nix
 create mode 100644 pkgs/by-name/pl/plater/package.nix

diff --git a/pkgs/applications/misc/plater/default.nix b/pkgs/applications/misc/plater/default.nix
deleted file mode 100644
index 80cd745f8b9a..000000000000
--- a/pkgs/applications/misc/plater/default.nix
+++ /dev/null
@@ -1,57 +0,0 @@
-{
-  mkDerivation,
-  cmake,
-  fetchFromGitHub,
-  lib,
-  libGLU,
-  makeDesktopItem,
-  qtbase,
-  wrapQtAppsHook,
-}:
-
-mkDerivation rec {
-  pname = "plater";
-  version = "2020-07-30";
-
-  src = fetchFromGitHub {
-    owner = "Rhoban";
-    repo = "Plater";
-    rev = "f8de6d038f95a9edebfcfe142c8e9783697d5b47";
-    sha256 = "0r20mbzd16zv1aiadjqdy7z6sp09rr6lgfxhvir4ll3cpakkynr4";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    wrapQtAppsHook
-  ];
-  buildInputs = [
-    libGLU
-    qtbase
-  ];
-
-  desktopItem = makeDesktopItem {
-    name = pname;
-    exec = pname;
-    icon = pname;
-    desktopName = "Ideamaker";
-    genericName = meta.description;
-    categories = [
-      "Utility"
-      "Engineering"
-    ];
-  };
-
-  postInstall = ''
-    mkdir -p $out/share/pixmaps
-    ln -s ${desktopItem}/share/applications $out/share/
-    cp $src/gui/img/plater.png $out/share/pixmaps/${pname}.png
-  '';
-
-  meta = with lib; {
-    description = "3D-printer parts placer and plate generator";
-    homepage = "https://github.com/Rhoban/Plater";
-    maintainers = with maintainers; [ lovesegfault ];
-    platforms = platforms.linux;
-    license = licenses.cc-by-nc-30;
-  };
-}
diff --git a/pkgs/by-name/pl/plater/package.nix b/pkgs/by-name/pl/plater/package.nix
new file mode 100644
index 000000000000..800c9299d8ca
--- /dev/null
+++ b/pkgs/by-name/pl/plater/package.nix
@@ -0,0 +1,56 @@
+{
+  stdenv,
+  cmake,
+  fetchFromGitHub,
+  lib,
+  libGLU,
+  makeDesktopItem,
+  qt5,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "plater";
+  version = "1.0.0-unstable-2025-03-24";
+
+  src = fetchFromGitHub {
+    owner = "Rhoban";
+    repo = "Plater";
+    rev = "6c4f924504979095b1b45cf8fd81b1e38f0f8642";
+    hash = "sha256-+iL5Gl7k4lPikRwkyhaXSEcFYmhXV4ubAvP3iTBXDO8=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    qt5.wrapQtAppsHook
+  ];
+  buildInputs = [
+    libGLU
+    qt5.qtbase
+  ];
+
+  desktopItem = makeDesktopItem {
+    name = "plater";
+    exec = "plater";
+    icon = "plater";
+    desktopName = "Ideamaker";
+    genericName = meta.description;
+    categories = [
+      "Utility"
+      "Engineering"
+    ];
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/pixmaps
+    ln -s ${desktopItem}/share/applications $out/share/
+    cp $src/gui/img/plater.png $out/share/pixmaps/${pname}.png
+  '';
+
+  meta = {
+    description = "3D-printer parts placer and plate generator";
+    homepage = "https://github.com/Rhoban/Plater";
+    maintainers = with lib.maintainers; [ lovesegfault ];
+    platforms = lib.platforms.linux;
+    license = lib.licenses.cc-by-nc-30;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 15b7b79653f4..b97c9e135b21 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13340,8 +13340,6 @@ with pkgs;
 
   pineapple-pictures = qt6Packages.callPackage ../applications/graphics/pineapple-pictures { };
 
-  plater = libsForQt5.callPackage ../applications/misc/plater { };
-
   plexamp = callPackage ../applications/audio/plexamp { };
 
   plex-mpv-shim = python3Packages.callPackage ../applications/video/plex-mpv-shim { };
