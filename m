From: "GraysonTinker" <graysontinker@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] qsstv: migrate to by-name
Date: Thu, 16 Apr 2026 14:05:15 +0000
Message-ID: <510598.patch.46cc2270ce70@nixpkgs.nixlore.dev>
In-Reply-To: <510598@nixpkgs.nixlore.dev>
References: <510598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510598/commits/46cc2270ce702a5a70c699b1ed87e2951f6b68c9
X-GitHub-Login: GraysonTinker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/radio/qsstv/default.nix | 61 -----------------------
 pkgs/by-name/qs/qsstv/package.nix         | 59 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 -
 3 files changed, 59 insertions(+), 63 deletions(-)
 delete mode 100644 pkgs/applications/radio/qsstv/default.nix
 create mode 100644 pkgs/by-name/qs/qsstv/package.nix

diff --git a/pkgs/applications/radio/qsstv/default.nix b/pkgs/applications/radio/qsstv/default.nix
deleted file mode 100644
index 4cee9ac0820f..000000000000
--- a/pkgs/applications/radio/qsstv/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  qtbase,
-  qmake,
-  openjpeg,
-  pkg-config,
-  wrapQtAppsHook,
-  fftw,
-  libpulseaudio,
-  alsa-lib,
-  hamlib,
-  libv4l,
-  fftwFloat,
-  imagemagick,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "9.5.8";
-  pname = "qsstv";
-
-  src = fetchurl {
-    url = "https://www.qsl.net/o/on4qz/qsstv/downloads/qsstv_${finalAttrs.version}.tar.gz";
-    sha256 = "0s3sivc0xan6amibdiwfnknrl3248wzgy98w6gyxikl0qsjpygy0";
-  };
-
-  nativeBuildInputs = [
-    qmake
-    pkg-config
-    wrapQtAppsHook
-    imagemagick
-  ];
-
-  buildInputs = [
-    qtbase
-    openjpeg
-    fftw
-    libpulseaudio
-    alsa-lib
-    hamlib
-    libv4l
-    fftwFloat
-  ];
-
-  postInstall = ''
-    # Install desktop icon
-    mkdir -p $out/share/icons/hicolor/32x32/apps
-    magick icons/qsstv.png -resize 32x32 $out/share/icons/hicolor/32x32/apps/qsstv.png
-    install -D qsstv.desktop $out/share/applications/qsstv.desktop
-  '';
-
-  meta = {
-    description = "Qt-based slow-scan TV and fax";
-    mainProgram = "qsstv";
-    homepage = "https://www.qsl.net/on4qz/";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ hax404 ];
-  };
-})
diff --git a/pkgs/by-name/qs/qsstv/package.nix b/pkgs/by-name/qs/qsstv/package.nix
new file mode 100644
index 000000000000..0b93a79a08c8
--- /dev/null
+++ b/pkgs/by-name/qs/qsstv/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  openjpeg,
+  pkg-config,
+  libsForQt5,
+  fftw,
+  libpulseaudio,
+  alsa-lib,
+  hamlib,
+  libv4l,
+  fftwFloat,
+  imagemagick,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "9.5.8";
+  pname = "qsstv";
+
+  src = fetchurl {
+    url = "https://www.qsl.net/o/on4qz/qsstv/downloads/qsstv_${finalAttrs.version}.tar.gz";
+    sha256 = "0s3sivc0xan6amibdiwfnknrl3248wzgy98w6gyxikl0qsjpygy0";
+  };
+
+  nativeBuildInputs = [
+    libsForQt5.qmake
+    pkg-config
+    libsForQt5.wrapQtAppsHook
+    imagemagick
+  ];
+
+  buildInputs = [
+    libsForQt5.qtbase
+    openjpeg
+    fftw
+    libpulseaudio
+    alsa-lib
+    hamlib
+    libv4l
+    fftwFloat
+  ];
+
+  postInstall = ''
+    # Install desktop icon
+    mkdir -p $out/share/icons/hicolor/32x32/apps
+    magick icons/qsstv.png -resize 32x32 $out/share/icons/hicolor/32x32/apps/qsstv.png
+    install -D qsstv.desktop $out/share/applications/qsstv.desktop
+  '';
+
+  meta = {
+    description = "Qt-based slow-scan TV and fax";
+    mainProgram = "qsstv";
+    homepage = "https://www.qsl.net/on4qz/";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ hax404 ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 190019dcc06a..53e190609774 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10223,8 +10223,6 @@ with pkgs;
   qmplay2-qt5 = qmplay2.override { qtVersion = "5"; };
   qmplay2-qt6 = qmplay2.override { qtVersion = "6"; };
 
-  qsstv = qt5.callPackage ../applications/radio/qsstv { };
-
   qsudo = libsForQt5.callPackage ../applications/misc/qsudo { };
 
   qtbitcointrader = libsForQt5.callPackage ../applications/misc/qtbitcointrader { };
