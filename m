From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ksnip: migrate to by-name
Date: Tue, 22 Jul 2025 14:40:04 +0000
Message-ID: <427466.patch.7793a47c4cf4@nixpkgs.nixlore.dev>
In-Reply-To: <427466@nixpkgs.nixlore.dev>
References: <427466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427466/commits/7793a47c4cf418dab2adeb6098eb2eeddead2ccc
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ks/ksnip/package.nix | 88 +++++++++++++++++++++++++++++++
 pkgs/tools/misc/ksnip/default.nix | 88 -------------------------------
 pkgs/top-level/all-packages.nix   |  2 -
 3 files changed, 88 insertions(+), 90 deletions(-)
 create mode 100644 pkgs/by-name/ks/ksnip/package.nix
 delete mode 100644 pkgs/tools/misc/ksnip/default.nix

diff --git a/pkgs/by-name/ks/ksnip/package.nix b/pkgs/by-name/ks/ksnip/package.nix
new file mode 100644
index 000000000000..f56c9a537378
--- /dev/null
+++ b/pkgs/by-name/ks/ksnip/package.nix
@@ -0,0 +1,88 @@
+{
+  stdenv,
+  lib,
+  cmake,
+  extra-cmake-modules,
+  fetchFromGitHub,
+  fetchpatch,
+  kcolorpicker,
+  kimageannotator,
+  wrapQtAppsHook,
+  qtsvg,
+  qttools,
+  qtx11extras,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "ksnip";
+  version = "1.10.1";
+
+  src = fetchFromGitHub {
+    owner = "ksnip";
+    repo = "ksnip";
+    rev = "v${version}";
+    sha256 = "sha256-n7YwDXd73hyrzb6L8utZFuHh9HnjVtkU6CC4jfWPj/I=";
+  };
+
+  patches = [
+    # Fix build with latest kImageAnnotator
+    (fetchpatch {
+      url = "https://github.com/ksnip/ksnip/commit/76f4b381971eead6ff31b8bf3bb64bb5717469c3.patch";
+      hash = "sha256-JWoI974qDNZIzr/8oksI8m6g3XNWEaQRGsqSfvQrmao=";
+    })
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    extra-cmake-modules
+    wrapQtAppsHook
+    qttools
+  ];
+
+  buildInputs = [
+    kcolorpicker
+    kimageannotator
+    qtsvg
+    qtx11extras
+  ];
+
+  meta = with lib; {
+    homepage = "https://github.com/ksnip/ksnip";
+    description = "Cross-platform screenshot tool with many annotation features";
+    longDescription = ''
+      Features:
+
+      - Supports Linux (X11, Plasma Wayland, GNOME Wayland and xdg-desktop-portal Wayland), Windows and macOS.
+      - Screenshot of a custom rectangular area that can be drawn with mouse cursor.
+      - Screenshot of last selected rectangular area without selecting again.
+      - Screenshot of the screen/monitor where the mouse cursor is currently located.
+      - Screenshot of full-screen, including all screens/monitors.
+      - Screenshot of window that currently has focus.
+      - Screenshot of window under mouse cursor.
+      - Screenshot with or without mouse cursor.
+      - Capture mouse cursor as annotation item that can be moved and deleted.
+      - Customizable capture delay for all capture options.
+      - Upload screenshots directly to imgur.com in anonymous or user mode.
+      - Upload screenshots via custom user defined scripts.
+      - Command-line support, for capturing screenshots and saving to default location, filename and format.
+      - Filename wildcards for Year ($Y), Month ($M), Day ($D), Time ($T) and Counter (multiple # characters for number with zero-leading padding).
+      - Print screenshot or save it to PDF/PS.
+      - Annotate screenshots with pen, marker, rectangles, ellipses, texts and other tools.
+      - Annotate screenshots with stickers and add custom stickers.
+      - Obfuscate image regions with blur and pixelate.
+      - Add effects to image (Drop Shadow, Grayscale, invert color or Border).
+      - Add watermarks to captured images.
+      - Global hotkeys for capturing screenshots (currently only for Windows and X11).
+      - Tabs for screenshots and images.
+      - Open existing images via dialog, drag-and-drop or paste from clipboard.
+      - Run as single instance application (secondary instances send cli parameter to primary instance).
+      - Pin screenshots in frameless windows that stay atop other windows.
+      - User-defined actions for taking screenshot and post-processing.
+      - Many configuration options.
+    '';
+    license = licenses.gpl2Plus;
+    maintainers = with maintainers; [ x3ro ];
+    platforms = platforms.linux;
+    mainProgram = "ksnip";
+  };
+}
diff --git a/pkgs/tools/misc/ksnip/default.nix b/pkgs/tools/misc/ksnip/default.nix
deleted file mode 100644
index f56c9a537378..000000000000
--- a/pkgs/tools/misc/ksnip/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  stdenv,
-  lib,
-  cmake,
-  extra-cmake-modules,
-  fetchFromGitHub,
-  fetchpatch,
-  kcolorpicker,
-  kimageannotator,
-  wrapQtAppsHook,
-  qtsvg,
-  qttools,
-  qtx11extras,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "ksnip";
-  version = "1.10.1";
-
-  src = fetchFromGitHub {
-    owner = "ksnip";
-    repo = "ksnip";
-    rev = "v${version}";
-    sha256 = "sha256-n7YwDXd73hyrzb6L8utZFuHh9HnjVtkU6CC4jfWPj/I=";
-  };
-
-  patches = [
-    # Fix build with latest kImageAnnotator
-    (fetchpatch {
-      url = "https://github.com/ksnip/ksnip/commit/76f4b381971eead6ff31b8bf3bb64bb5717469c3.patch";
-      hash = "sha256-JWoI974qDNZIzr/8oksI8m6g3XNWEaQRGsqSfvQrmao=";
-    })
-  ];
-
-  nativeBuildInputs = [
-    cmake
-    extra-cmake-modules
-    wrapQtAppsHook
-    qttools
-  ];
-
-  buildInputs = [
-    kcolorpicker
-    kimageannotator
-    qtsvg
-    qtx11extras
-  ];
-
-  meta = with lib; {
-    homepage = "https://github.com/ksnip/ksnip";
-    description = "Cross-platform screenshot tool with many annotation features";
-    longDescription = ''
-      Features:
-
-      - Supports Linux (X11, Plasma Wayland, GNOME Wayland and xdg-desktop-portal Wayland), Windows and macOS.
-      - Screenshot of a custom rectangular area that can be drawn with mouse cursor.
-      - Screenshot of last selected rectangular area without selecting again.
-      - Screenshot of the screen/monitor where the mouse cursor is currently located.
-      - Screenshot of full-screen, including all screens/monitors.
-      - Screenshot of window that currently has focus.
-      - Screenshot of window under mouse cursor.
-      - Screenshot with or without mouse cursor.
-      - Capture mouse cursor as annotation item that can be moved and deleted.
-      - Customizable capture delay for all capture options.
-      - Upload screenshots directly to imgur.com in anonymous or user mode.
-      - Upload screenshots via custom user defined scripts.
-      - Command-line support, for capturing screenshots and saving to default location, filename and format.
-      - Filename wildcards for Year ($Y), Month ($M), Day ($D), Time ($T) and Counter (multiple # characters for number with zero-leading padding).
-      - Print screenshot or save it to PDF/PS.
-      - Annotate screenshots with pen, marker, rectangles, ellipses, texts and other tools.
-      - Annotate screenshots with stickers and add custom stickers.
-      - Obfuscate image regions with blur and pixelate.
-      - Add effects to image (Drop Shadow, Grayscale, invert color or Border).
-      - Add watermarks to captured images.
-      - Global hotkeys for capturing screenshots (currently only for Windows and X11).
-      - Tabs for screenshots and images.
-      - Open existing images via dialog, drag-and-drop or paste from clipboard.
-      - Run as single instance application (secondary instances send cli parameter to primary instance).
-      - Pin screenshots in frameless windows that stay atop other windows.
-      - User-defined actions for taking screenshot and post-processing.
-      - Many configuration options.
-    '';
-    license = licenses.gpl2Plus;
-    maintainers = with maintainers; [ x3ro ];
-    platforms = platforms.linux;
-    mainProgram = "ksnip";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bdbc642c239a..29131757a2cd 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1097,8 +1097,6 @@ with pkgs;
 
   kanata-with-cmd = kanata.override { withCmd = true; };
 
-  ksnip = libsForQt5.callPackage ../tools/misc/ksnip { };
-
   linux-router-without-wifi = linux-router.override { useWifiDependencies = false; };
 
   makehuman = libsForQt5.callPackage ../applications/misc/makehuman { };
