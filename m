From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/16] tango-icon-theme: move to by-name/
Date: Sat, 06 Dec 2025 02:25:36 +0000
Message-ID: <468303.patch.94a8c7e9237e@nixpkgs.nixlore.dev>
In-Reply-To: <468303@nixpkgs.nixlore.dev>
References: <468303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/468303/commits/94a8c7e9237e711789d7aaf0d598505405f07783
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tango-icon-theme/package.nix  | 56 +++++++++++++++++++
 .../ta/tango-icon-theme/rsvg-convert.patch    | 34 +++++++++++
 pkgs/data/icons/tango-icon-theme/default.nix  | 53 ------------------
 .../icons/tango-icon-theme/rsvg-convert.patch | 34 -----------
 pkgs/top-level/all-packages.nix               |  4 --
 5 files changed, 90 insertions(+), 91 deletions(-)
 create mode 100644 pkgs/by-name/ta/tango-icon-theme/package.nix
 create mode 100644 pkgs/by-name/ta/tango-icon-theme/rsvg-convert.patch
 delete mode 100644 pkgs/data/icons/tango-icon-theme/default.nix
 delete mode 100644 pkgs/data/icons/tango-icon-theme/rsvg-convert.patch

diff --git a/pkgs/by-name/ta/tango-icon-theme/package.nix b/pkgs/by-name/ta/tango-icon-theme/package.nix
new file mode 100644
index 000000000000..5e41a3f2b697
--- /dev/null
+++ b/pkgs/by-name/ta/tango-icon-theme/package.nix
@@ -0,0 +1,56 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  intltool,
+  pkg-config,
+  iconnamingutils,
+  imagemagick,
+  librsvg,
+  gtk3, # any version
+  gnome-icon-theme,
+  hicolor-icon-theme,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "tango-icon-theme";
+  version = "0.8.90";
+
+  src = fetchurl {
+    url = "http://tango.freedesktop.org/releases/tango-icon-theme-${finalAttrs.version}.tar.gz";
+    sha256 = "13n8cpml71w6zfm2jz5fa7r1z18qlzk4gv07r6n1in2p5l1xi63f";
+  };
+
+  patches = [ ./rsvg-convert.patch ];
+
+  nativeBuildInputs = [
+    pkg-config
+    intltool
+    gtk3
+  ];
+  buildInputs = [
+    iconnamingutils
+    imagemagick
+    librsvg
+  ];
+  propagatedBuildInputs = [
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
+  # still missing parent icon themes: cristalsvg
+
+  dontDropIconThemeCache = true;
+
+  configureFlags = [ "--enable-png-creation" ];
+
+  postInstall = ''
+    gtk-update-icon-cache $out/share/icons/Tango
+  '';
+
+  meta = {
+    description = "Basic set of icons";
+    homepage = "https://tango.freedesktop.org/Tango_Icon_Library";
+    platforms = lib.platforms.linux;
+    license = lib.licenses.publicDomain;
+  };
+})
diff --git a/pkgs/by-name/ta/tango-icon-theme/rsvg-convert.patch b/pkgs/by-name/ta/tango-icon-theme/rsvg-convert.patch
new file mode 100644
index 000000000000..ee3d00ccf3ed
--- /dev/null
+++ b/pkgs/by-name/ta/tango-icon-theme/rsvg-convert.patch
@@ -0,0 +1,34 @@
+Based on https://build.opensuse.org/package/view_file?file=tango-icon-theme-rsvg-2_35_2.patch&package=tango-icon-theme&project=openSUSE%3A12.2&rev=faf71bf8278d5df6ec8a31726e5b8542
+
+diff -ru -x '*~' tango-icon-theme-0.8.90/configure tango-icon-theme-0.8.90-new/configure
+--- tango-icon-theme-0.8.90/configure	2009-02-26 04:08:00.000000000 +0100
++++ tango-icon-theme-0.8.90-new/configure	2013-08-15 17:54:24.167065399 +0200
+@@ -6554,7 +6554,7 @@
+   enable_large_bitmaps=no
+ fi
+    if test "x$enable_large_bitmaps" = "xyes"; then
+-      svgconvert_prog="rsvg"
++      svgconvert_prog="rsvg-convert"
+    else
+       svgconvert_prog="ksvgtopng"
+    fi
+diff -ru -x '*~' tango-icon-theme-0.8.90/svg2png.sh.in tango-icon-theme-0.8.90-new/svg2png.sh.in
+--- tango-icon-theme-0.8.90/svg2png.sh.in	2007-02-16 21:04:29.000000000 +0100
++++ tango-icon-theme-0.8.90-new/svg2png.sh.in	2013-08-15 17:54:08.275084837 +0200
+@@ -9,12 +9,14 @@
+ 
+ ICONFILE=`basename ${3}`
+ ICONNAME=`echo ${ICONFILE} | sed -e "s/.svg//"`
+-if test `basename $SVGCONVERT` = "rsvg"; then
++if test `basename $SVGCONVERT` = "rsvg-convert"; then
+     OPTIONS="-w ${1} -h ${1}"
++    OUTPUT="-o"
+ else
+     OPTIONS="${1} ${1}"
++    OUTPUT=""
+ fi
+ 
+ echo "${SVGCONVERT} ${OPTIONS} ${3} ${2}/${ICONNAME}.png"
+-${SVGCONVERT} ${OPTIONS} ${3} ${2}/${ICONNAME}.png
++${SVGCONVERT} ${OPTIONS} ${3} ${OUTPUT} ${2}/${ICONNAME}.png
+ 
diff --git a/pkgs/data/icons/tango-icon-theme/default.nix b/pkgs/data/icons/tango-icon-theme/default.nix
deleted file mode 100644
index 5d9a4883b7ba..000000000000
--- a/pkgs/data/icons/tango-icon-theme/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  intltool,
-  pkg-config,
-  iconnamingutils,
-  imagemagick,
-  librsvg,
-  gtk, # any version
-  gnome-icon-theme,
-  hicolor-icon-theme,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "tango-icon-theme";
-  version = "0.8.90";
-
-  src = fetchurl {
-    url = "http://tango.freedesktop.org/releases/tango-icon-theme-${version}.tar.gz";
-    sha256 = "13n8cpml71w6zfm2jz5fa7r1z18qlzk4gv07r6n1in2p5l1xi63f";
-  };
-
-  patches = [ ./rsvg-convert.patch ];
-
-  nativeBuildInputs = [
-    pkg-config
-    intltool
-  ];
-  buildInputs = [
-    iconnamingutils
-    imagemagick
-    librsvg
-  ];
-  propagatedBuildInputs = [
-    gnome-icon-theme
-    hicolor-icon-theme
-  ];
-  # still missing parent icon themes: cristalsvg
-
-  dontDropIconThemeCache = true;
-
-  configureFlags = [ "--enable-png-creation" ];
-
-  postInstall = '''${gtk.out}/bin/gtk-update-icon-cache' "$out/share/icons/Tango" '';
-
-  meta = with lib; {
-    description = "Basic set of icons";
-    homepage = "https://tango.freedesktop.org/Tango_Icon_Library";
-    platforms = platforms.linux;
-    license = licenses.publicDomain;
-  };
-}
diff --git a/pkgs/data/icons/tango-icon-theme/rsvg-convert.patch b/pkgs/data/icons/tango-icon-theme/rsvg-convert.patch
deleted file mode 100644
index ee3d00ccf3ed..000000000000
--- a/pkgs/data/icons/tango-icon-theme/rsvg-convert.patch
+++ /dev/null
@@ -1,34 +0,0 @@
-Based on https://build.opensuse.org/package/view_file?file=tango-icon-theme-rsvg-2_35_2.patch&package=tango-icon-theme&project=openSUSE%3A12.2&rev=faf71bf8278d5df6ec8a31726e5b8542
-
-diff -ru -x '*~' tango-icon-theme-0.8.90/configure tango-icon-theme-0.8.90-new/configure
---- tango-icon-theme-0.8.90/configure	2009-02-26 04:08:00.000000000 +0100
-+++ tango-icon-theme-0.8.90-new/configure	2013-08-15 17:54:24.167065399 +0200
-@@ -6554,7 +6554,7 @@
-   enable_large_bitmaps=no
- fi
-    if test "x$enable_large_bitmaps" = "xyes"; then
--      svgconvert_prog="rsvg"
-+      svgconvert_prog="rsvg-convert"
-    else
-       svgconvert_prog="ksvgtopng"
-    fi
-diff -ru -x '*~' tango-icon-theme-0.8.90/svg2png.sh.in tango-icon-theme-0.8.90-new/svg2png.sh.in
---- tango-icon-theme-0.8.90/svg2png.sh.in	2007-02-16 21:04:29.000000000 +0100
-+++ tango-icon-theme-0.8.90-new/svg2png.sh.in	2013-08-15 17:54:08.275084837 +0200
-@@ -9,12 +9,14 @@
- 
- ICONFILE=`basename ${3}`
- ICONNAME=`echo ${ICONFILE} | sed -e "s/.svg//"`
--if test `basename $SVGCONVERT` = "rsvg"; then
-+if test `basename $SVGCONVERT` = "rsvg-convert"; then
-     OPTIONS="-w ${1} -h ${1}"
-+    OUTPUT="-o"
- else
-     OPTIONS="${1} ${1}"
-+    OUTPUT=""
- fi
- 
- echo "${SVGCONVERT} ${OPTIONS} ${3} ${2}/${ICONNAME}.png"
--${SVGCONVERT} ${OPTIONS} ${3} ${2}/${ICONNAME}.png
-+${SVGCONVERT} ${OPTIONS} ${3} ${OUTPUT} ${2}/${ICONNAME}.png
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3fceac5dfd79..ecfd17534928 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10491,10 +10491,6 @@ with pkgs;
   source-han-serif-vf-otf = sourceHanPackages.serif-vf-otf;
   source-han-serif-vf-ttf = sourceHanPackages.serif-vf-ttf;
 
-  tango-icon-theme = callPackage ../data/icons/tango-icon-theme {
-    gtk = res.gtk2;
-  };
-
   themes = name: callPackage (../data/misc/themes + ("/" + name + ".nix")) { };
 
   tex-gyre = recurseIntoAttrs (callPackages ../data/fonts/tex-gyre { });
