From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] {gphoto2,gphoto2fs}: migrate to by-name
Date: Fri, 12 Sep 2025 14:21:01 +0000
Message-ID: <442386.patch.ccb5cdde64ce@nixpkgs.nixlore.dev>
In-Reply-To: <442386@nixpkgs.nixlore.dev>
References: <442386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442386/commits/ccb5cdde64ceefc84614bcdf3e79848c71823046
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/gphoto2/default.nix  | 56 ---------------------
 pkgs/applications/misc/gphoto2/gphotofs.nix | 39 --------------
 pkgs/by-name/gp/gphoto2/package.nix         | 56 +++++++++++++++++++++
 pkgs/by-name/gp/gphoto2fs/package.nix       | 39 ++++++++++++++
 pkgs/top-level/all-packages.nix             |  4 --
 5 files changed, 95 insertions(+), 99 deletions(-)
 delete mode 100644 pkgs/applications/misc/gphoto2/default.nix
 delete mode 100644 pkgs/applications/misc/gphoto2/gphotofs.nix
 create mode 100644 pkgs/by-name/gp/gphoto2/package.nix
 create mode 100644 pkgs/by-name/gp/gphoto2fs/package.nix

diff --git a/pkgs/applications/misc/gphoto2/default.nix b/pkgs/applications/misc/gphoto2/default.nix
deleted file mode 100644
index 2c5e1483f332..000000000000
--- a/pkgs/applications/misc/gphoto2/default.nix
+++ /dev/null
@@ -1,56 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  libexif,
-  libgphoto2,
-  libjpeg,
-  libtool,
-  popt,
-  readline,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gphoto2";
-  version = "2.5.32";
-
-  src = fetchFromGitHub {
-    owner = "gphoto";
-    repo = "gphoto2";
-    rev = "v${version}";
-    sha256 = "sha256-9Tn6CBxZpzPnlyiBYdpQGViT3NEcup6AXT7Z0DqI/vA=";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-    gettext
-    libtool
-  ];
-
-  buildInputs = [
-    libexif
-    libgphoto2
-    libjpeg
-    popt
-    readline
-  ];
-
-  meta = {
-    description = "Ready to use set of digital camera software applications";
-    longDescription = ''
-
-      A set of command line utilities for manipulating over 1400 different
-      digital cameras. Through libgphoto2, it supports PTP, MTP, and much more..
-
-    '';
-    homepage = "http://www.gphoto.org/";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = [ lib.maintainers.jcumming ];
-    mainProgram = "gphoto2";
-  };
-}
diff --git a/pkgs/applications/misc/gphoto2/gphotofs.nix b/pkgs/applications/misc/gphoto2/gphotofs.nix
deleted file mode 100644
index 9232705e06d3..000000000000
--- a/pkgs/applications/misc/gphoto2/gphotofs.nix
+++ /dev/null
@@ -1,39 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libtool,
-  pkg-config,
-  libgphoto2,
-  fuse,
-  glib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "gphoto2fs";
-  version = "0.5.0";
-  src = fetchurl {
-    url = "mirror://sourceforge/gphoto/gphotofs/${version}/gphotofs-0.5.tar.bz2";
-    sha256 = "1k23ncbsbh64r7kz050bg31jqamchyswgg9izhzij758d7gc8vk7";
-  };
-
-  nativeBuildInputs = [ pkg-config ];
-  buildInputs = [
-    libgphoto2
-    fuse
-    glib
-    libtool
-  ];
-
-  meta = {
-    description = "Fuse FS to mount a digital camera";
-    mainProgram = "gphotofs";
-    homepage = "http://www.gphoto.org/";
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
-    license = with lib.licenses; [
-      lgpl2
-      gpl2
-    ];
-  };
-}
diff --git a/pkgs/by-name/gp/gphoto2/package.nix b/pkgs/by-name/gp/gphoto2/package.nix
new file mode 100644
index 000000000000..2c5e1483f332
--- /dev/null
+++ b/pkgs/by-name/gp/gphoto2/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  libexif,
+  libgphoto2,
+  libjpeg,
+  libtool,
+  popt,
+  readline,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gphoto2";
+  version = "2.5.32";
+
+  src = fetchFromGitHub {
+    owner = "gphoto";
+    repo = "gphoto2";
+    rev = "v${version}";
+    sha256 = "sha256-9Tn6CBxZpzPnlyiBYdpQGViT3NEcup6AXT7Z0DqI/vA=";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    gettext
+    libtool
+  ];
+
+  buildInputs = [
+    libexif
+    libgphoto2
+    libjpeg
+    popt
+    readline
+  ];
+
+  meta = {
+    description = "Ready to use set of digital camera software applications";
+    longDescription = ''
+
+      A set of command line utilities for manipulating over 1400 different
+      digital cameras. Through libgphoto2, it supports PTP, MTP, and much more..
+
+    '';
+    homepage = "http://www.gphoto.org/";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = [ lib.maintainers.jcumming ];
+    mainProgram = "gphoto2";
+  };
+}
diff --git a/pkgs/by-name/gp/gphoto2fs/package.nix b/pkgs/by-name/gp/gphoto2fs/package.nix
new file mode 100644
index 000000000000..9232705e06d3
--- /dev/null
+++ b/pkgs/by-name/gp/gphoto2fs/package.nix
@@ -0,0 +1,39 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libtool,
+  pkg-config,
+  libgphoto2,
+  fuse,
+  glib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "gphoto2fs";
+  version = "0.5.0";
+  src = fetchurl {
+    url = "mirror://sourceforge/gphoto/gphotofs/${version}/gphotofs-0.5.tar.bz2";
+    sha256 = "1k23ncbsbh64r7kz050bg31jqamchyswgg9izhzij758d7gc8vk7";
+  };
+
+  nativeBuildInputs = [ pkg-config ];
+  buildInputs = [
+    libgphoto2
+    fuse
+    glib
+    libtool
+  ];
+
+  meta = {
+    description = "Fuse FS to mount a digital camera";
+    mainProgram = "gphotofs";
+    homepage = "http://www.gphoto.org/";
+    maintainers = [ lib.maintainers.raskin ];
+    platforms = lib.platforms.linux;
+    license = with lib.licenses; [
+      lgpl2
+      gpl2
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 16750049b837..3eab3344b026 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9887,10 +9887,6 @@ with pkgs;
 
   molsketch = libsForQt5.callPackage ../applications/editors/molsketch { };
 
-  gphoto2 = callPackage ../applications/misc/gphoto2 { };
-
-  gphoto2fs = callPackage ../applications/misc/gphoto2/gphotofs.nix { };
-
   graphicsmagick_q16 = graphicsmagick.override { quantumdepth = 16; };
   graphicsmagick-imagemagick-compat = graphicsmagick.imagemagick-compat;
 
