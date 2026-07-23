From: "whispers" <whispersofthedawn@duck.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/19] gtkglext: move to by-name
Date: Thu, 23 Jul 2026 14:52:51 +0000
Message-ID: <544888.patch.7796168a3c61@nixpkgs.nixlore.dev>
In-Reply-To: <544888@nixpkgs.nixlore.dev>
References: <544888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544888/commits/7796168a3c61f43efc5238446f31022a2a271490
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This was part of the gnome2 package set, which is being removed. This is
likely to be removed soon as well for depending on GTK2, but for now we
can move it to by-name at the top level.
---
 pkgs/by-name/gt/gtkglext/package.nix          | 75 +++++++++++++++++++
 pkgs/by-name/gw/gwyddion/package.nix          |  4 +-
 pkgs/by-name/in/industrializer/package.nix    |  2 -
 pkgs/desktops/gnome-2/default.nix             |  6 +-
 .../gnome-2/platform/gtkglext/default.nix     | 72 ------------------
 .../compilers/factor-lang/wrapper.nix         |  4 +-
 6 files changed, 80 insertions(+), 83 deletions(-)
 create mode 100644 pkgs/by-name/gt/gtkglext/package.nix
 delete mode 100644 pkgs/desktops/gnome-2/platform/gtkglext/default.nix

diff --git a/pkgs/by-name/gt/gtkglext/package.nix b/pkgs/by-name/gt/gtkglext/package.nix
new file mode 100644
index 000000000000..ef8f849efd77
--- /dev/null
+++ b/pkgs/by-name/gt/gtkglext/package.nix
@@ -0,0 +1,75 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  gtk-doc,
+  autoconf,
+  automake,
+  which,
+  libtool,
+  gobject-introspection,
+  glib,
+  gtk2,
+  libGLU,
+  libGL,
+  pango,
+  libxmu,
+  libx11,
+}:
+
+stdenv.mkDerivation {
+  pname = "gtkglext";
+  version = "unstable-2019-12-19";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.gnome.org";
+    owner = "Archive";
+    repo = "gtkglext";
+    # build fixes
+    # https://gitlab.gnome.org/Archive/gtkglext/merge_requests/1
+    rev = "ad95fbab68398f81d7a5c895276903b0695887e2";
+    sha256 = "1d1bp4635nla7d07ci40c7w4drkagdqk8wg93hywvdipmjfb4yqb";
+  };
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    gtk-doc
+    autoconf
+    automake
+    which
+    libtool
+    gobject-introspection
+  ];
+
+  buildInputs = [
+    glib
+    gtk2
+    libGLU
+    libGL
+    pango
+    libx11
+    libxmu
+  ];
+
+  preConfigure = ''
+    NOCONFIGURE=1 ./autogen.sh
+  '';
+
+  meta = {
+    homepage = "https://projects.gnome.org/gtkglext/";
+    description = "GtkGLExt, an OpenGL extension to GTK";
+    longDescription = ''
+      GtkGLExt is an OpenGL extension to GTK. It provides additional GDK
+      objects which support OpenGL rendering in GTK and GtkWidget API
+      add-ons to make GTK widgets OpenGL-capable.  In contrast to Janne
+      Löf's GtkGLArea, GtkGLExt provides a GtkWidget API that enables
+      OpenGL drawing for standard and custom GTK widgets.
+    '';
+    license = lib.licenses.lgpl2Plus;
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/gw/gwyddion/package.nix b/pkgs/by-name/gw/gwyddion/package.nix
index 367303383de2..429a93c0ce87 100644
--- a/pkgs/by-name/gw/gwyddion/package.nix
+++ b/pkgs/by-name/gw/gwyddion/package.nix
@@ -6,7 +6,6 @@
   pkg-config,
   fftw,
   file,
-  gnome2,
   openexrSupport ? true,
   openexr,
   libzipSupport ? true,
@@ -29,6 +28,7 @@
   libpngSupport ? true,
   libpng,
   openglSupport ? !stdenv.hostPlatform.isDarwin,
+  gtkglext,
   libGL,
 }:
 
@@ -50,7 +50,7 @@ stdenv.mkDerivation (finalAttrs: {
     fftw
   ]
   ++ lib.optionals openglSupport [
-    gnome2.gtkglext
+    gtkglext
     libGL
   ]
   ++ lib.optional openexrSupport openexr
diff --git a/pkgs/by-name/in/industrializer/package.nix b/pkgs/by-name/in/industrializer/package.nix
index 0d6b8916697c..6a6644e27331 100644
--- a/pkgs/by-name/in/industrializer/package.nix
+++ b/pkgs/by-name/in/industrializer/package.nix
@@ -8,7 +8,6 @@
   automake,
   autoreconfHook,
   gettext,
-  gnome2,
   gtk2,
   libGL,
   libjack2,
@@ -41,7 +40,6 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     alsa-lib
     audiofile
-    gnome2.gtkglext
     gtk2
     libGL
     libjack2
diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 194a860fff97..ade9e733c938 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -7,11 +7,6 @@
 
 lib.makeScope pkgs.newScope (
   self: with self; {
-
-    #### PLATFORM
-
-    gtkglext = callPackage ./platform/gtkglext { };
-
   }
 )
 // lib.optionalAttrs config.allowAliases {
@@ -33,6 +28,7 @@ lib.makeScope pkgs.newScope (
   gtk = throw "gnome2.gtk has been removed, please use top-level gtk2";
   gtkmm = throw "gnome2.gtkmm has been removed, please use top-level gtkmm2";
   gtkdoc = throw "gnome2.gtkdoc has been removed, please use top-level gtk-doc";
+  gtkglext = throw "gnome2.gtkglext has been removed, please use top-level gtkglext";
   startup_notification = throw "gnome2.startup_notification has been removed, please use top-level libstartup_notification";
   startupnotification = throw "gnome2.startupnotification has been removed, please use top-level libstartup_notification";
   gnomedocutils = throw "gnome2.gnomedocutils has been removed, please use top-level gnome-doc-utils";
diff --git a/pkgs/desktops/gnome-2/platform/gtkglext/default.nix b/pkgs/desktops/gnome-2/platform/gtkglext/default.nix
deleted file mode 100644
index e37414a46b9a..000000000000
--- a/pkgs/desktops/gnome-2/platform/gtkglext/default.nix
+++ /dev/null
@@ -1,72 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitLab,
-  pkg-config,
-  gtk-doc,
-  autoconf,
-  automake,
-  which,
-  libtool,
-  gobject-introspection,
-  glib,
-  gtk2,
-  libGLU,
-  libGL,
-  pango,
-  libxmu,
-  libx11,
-}:
-
-stdenv.mkDerivation {
-  pname = "gtkglext";
-  version = "unstable-2019-12-19";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.gnome.org";
-    owner = "Archive";
-    repo = "gtkglext";
-    # build fixes
-    # https://gitlab.gnome.org/Archive/gtkglext/merge_requests/1
-    rev = "ad95fbab68398f81d7a5c895276903b0695887e2";
-    sha256 = "1d1bp4635nla7d07ci40c7w4drkagdqk8wg93hywvdipmjfb4yqb";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gtk-doc
-    autoconf
-    automake
-    which
-    libtool
-    gobject-introspection
-  ];
-
-  buildInputs = [
-    glib
-    gtk2
-    libGLU
-    libGL
-    pango
-    libx11
-    libxmu
-  ];
-
-  preConfigure = ''
-    NOCONFIGURE=1 ./autogen.sh
-  '';
-
-  meta = {
-    homepage = "https://projects.gnome.org/gtkglext/";
-    description = "GtkGLExt, an OpenGL extension to GTK";
-    longDescription = ''
-      GtkGLExt is an OpenGL extension to GTK. It provides additional GDK
-      objects which support OpenGL rendering in GTK and GtkWidget API
-      add-ons to make GTK widgets OpenGL-capable.  In contrast to Janne
-      Löf's GtkGLArea, GtkGLExt provides a GtkWidget API that enables
-      OpenGL drawing for standard and custom GTK widgets.
-    '';
-    license = lib.licenses.lgpl2Plus;
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/development/compilers/factor-lang/wrapper.nix b/pkgs/development/compilers/factor-lang/wrapper.nix
index 80d3def2df04..65cdf4ce50b0 100644
--- a/pkgs/development/compilers/factor-lang/wrapper.nix
+++ b/pkgs/development/compilers/factor-lang/wrapper.nix
@@ -13,8 +13,8 @@
   freealut,
   gdk-pixbuf,
   glib,
-  gnome2,
   gtk2-x11,
+  gtkglext,
   libGL,
   libGLU,
   librsvg,
@@ -70,8 +70,8 @@ let
       freealut
       gdk-pixbuf
       glib
-      gnome2.gtkglext
       gtk2-x11
+      gtkglext
       libGL
       libGLU
       pango
