From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] pinentry: migrate to by-name
Date: Thu, 05 Mar 2026 21:48:03 +0000
Message-ID: <496999.patch.80da2846b682@nixpkgs.nixlore.dev>
In-Reply-To: <496999@nixpkgs.nixlore.dev>
References: <496999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496999/commits/80da2846b6827bb3891171ead9c987466f15e130
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pi/pinentry/autoconf-ar.patch    |  35 ++++
 pkgs/by-name/pi/pinentry/gettext-0.25.patch   |  29 +++
 pkgs/by-name/pi/pinentry/package.nix          | 186 ++++++++++++++++++
 .../tools/security/pinentry/autoconf-ar.patch |  35 ----
 pkgs/tools/security/pinentry/default.nix      | 186 ------------------
 pkgs/top-level/all-packages.nix               |   2 +-
 6 files changed, 251 insertions(+), 222 deletions(-)
 create mode 100644 pkgs/by-name/pi/pinentry/autoconf-ar.patch
 create mode 100644 pkgs/by-name/pi/pinentry/gettext-0.25.patch
 create mode 100644 pkgs/by-name/pi/pinentry/package.nix
 delete mode 100644 pkgs/tools/security/pinentry/autoconf-ar.patch
 delete mode 100644 pkgs/tools/security/pinentry/default.nix

diff --git a/pkgs/by-name/pi/pinentry/autoconf-ar.patch b/pkgs/by-name/pi/pinentry/autoconf-ar.patch
new file mode 100644
index 000000000000..6f531cfce325
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry/autoconf-ar.patch
@@ -0,0 +1,35 @@
+diff -ur a/configure.ac b/configure.ac
+--- a/configure.ac	2019-09-14 11:30:11.584847746 +0000
++++ b/configure.ac	2019-09-14 11:31:26.692355265 +0000
+@@ -81,6 +81,7 @@
+ AC_PROG_CPP
+ AC_PROG_INSTALL
+ AC_PROG_RANLIB
++AC_CHECK_TOOL(AR, ar)
+ # We need to check for cplusplus here because we may not do the test
+ # for Qt and autoconf does does not allow that.
+ AC_PROG_CXX
+diff -ur a/pinentry/Makefile.in b/pinentry/Makefile.in
+--- a/pinentry/Makefile.in	2017-12-03 17:43:23.000000000 +0000
++++ b/pinentry/Makefile.in	2019-09-14 11:32:02.532000236 +0000
+@@ -113,7 +113,7 @@
+ CONFIG_CLEAN_FILES =
+ CONFIG_CLEAN_VPATH_FILES =
+ LIBRARIES = $(noinst_LIBRARIES)
+-AR = ar
++AR = @AR@
+ ARFLAGS = cru
+ AM_V_AR = $(am__v_AR_@AM_V@)
+ am__v_AR_ = $(am__v_AR_@AM_DEFAULT_V@)
+diff -ur a/secmem/Makefile.in b/secmem/Makefile.in
+--- a/secmem/Makefile.in	2017-12-03 17:43:23.000000000 +0000
++++ b/secmem/Makefile.in	2019-09-14 11:31:58.764934552 +0000
+@@ -113,7 +113,7 @@
+ CONFIG_CLEAN_FILES =
+ CONFIG_CLEAN_VPATH_FILES =
+ LIBRARIES = $(noinst_LIBRARIES)
+-AR = ar
++AR = @AR@
+ ARFLAGS = cru
+ AM_V_AR = $(am__v_AR_@AM_V@)
+ am__v_AR_ = $(am__v_AR_@AM_DEFAULT_V@)
diff --git a/pkgs/by-name/pi/pinentry/gettext-0.25.patch b/pkgs/by-name/pi/pinentry/gettext-0.25.patch
new file mode 100644
index 000000000000..d38289950b2f
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry/gettext-0.25.patch
@@ -0,0 +1,29 @@
+diff --git a/configure.ac b/configure.ac
+index 2a9f5d2..a3d9b79 100644
+--- a/configure.ac
++++ b/configure.ac
+@@ -45,6 +45,7 @@ m4_esyscmd([echo ]mym4_version[>VERSION])
+ 
+ AC_INIT([mym4_package],[mym4_version],[https://bugs.gnupg.org])
+ 
++AC_CONFIG_MACRO_DIRS([m4])
+ AC_CONFIG_AUX_DIR([build-aux])
+ AC_CONFIG_HEADERS([config.h])
+ AC_CONFIG_SRCDIR(pinentry/pinentry.h)
+@@ -329,13 +330,15 @@ if test "$pinentry_tty" = "yes"; then
+            [The TTY version of Pinentry is to be build])
+ fi
+ 
++AM_GNU_GETTEXT_VERSION([0.21])
++AM_GNU_GETTEXT([external])
++AM_ICONV
+ 
+ dnl
+ dnl Additional checks pinentry Curses.
+ dnl
+ if test "$pinentry_curses" = "yes" \
+         -o "$fallback_curses" = "yes" ; then
+-  AM_ICONV
+   if test "$am_cv_func_iconv" != "yes"; then
+     AC_MSG_ERROR([[
+ ***
diff --git a/pkgs/by-name/pi/pinentry/package.nix b/pkgs/by-name/pi/pinentry/package.nix
new file mode 100644
index 000000000000..bbda793a4448
--- /dev/null
+++ b/pkgs/by-name/pi/pinentry/package.nix
@@ -0,0 +1,186 @@
+{
+  stdenv,
+  lib,
+  fetchurl,
+  fetchpatch,
+  pkg-config,
+  autoreconfHook,
+  wrapGAppsHook3,
+  kdePackages,
+  libgpg-error,
+  libassuan,
+  libsForQt5,
+  qt6,
+  ncurses,
+  gtk2,
+  gcr,
+  withLibsecret ? true,
+  libsecret,
+}:
+
+let
+  flavorInfo = {
+    tty = {
+      flag = "tty";
+    };
+    curses = {
+      flag = "curses";
+      buildInputs = [ ncurses ];
+    };
+    gtk2 = {
+      flag = "gtk2";
+      buildInputs = [ gtk2 ];
+    };
+    gnome3 = {
+      flag = "gnome3";
+      buildInputs = [ gcr ];
+      nativeBuildInputs = [ wrapGAppsHook3 ];
+    };
+    qt5 = {
+      flag = "qt5";
+      buildInputs = [
+        libsForQt5.qtbase
+        libsForQt5.kwayland
+        libsForQt5.qtx11extras
+      ];
+      nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
+    };
+    qt = {
+      flag = "qt";
+      buildInputs = [
+        qt6.qtbase
+        qt6.qtwayland
+        kdePackages.kguiaddons
+      ];
+      nativeBuildInputs = [ qt6.wrapQtAppsHook ];
+    };
+    emacs = {
+      flag = "emacs";
+    };
+  };
+
+  buildPinentry =
+    pinentryExtraPname: buildFlavors:
+    let
+      enableFeaturePinentry =
+        f: lib.enableFeature (lib.elem f buildFlavors) ("pinentry-" + flavorInfo.${f}.flag);
+    in
+    stdenv.mkDerivation rec {
+      pname = "pinentry-${pinentryExtraPname}";
+      version = "1.3.2";
+
+      src = fetchurl {
+        url = "mirror://gnupg/pinentry/pinentry-${version}.tar.bz2";
+        hash = "sha256-jphu2IVhtNpunv4MVPpMqJIwNcmSZN8LBGRJfF+5Tp4=";
+      };
+
+      nativeBuildInputs = [
+        pkg-config
+        autoreconfHook
+      ]
+      ++ lib.concatMap (f: flavorInfo.${f}.nativeBuildInputs or [ ]) buildFlavors;
+
+      buildInputs = [
+        libgpg-error
+        libassuan
+      ]
+      ++ lib.optional withLibsecret libsecret
+      ++ lib.concatMap (f: flavorInfo.${f}.buildInputs or [ ]) buildFlavors;
+
+      dontWrapGApps = true;
+      dontWrapQtApps = true;
+
+      patches = [
+        ./autoconf-ar.patch
+        ./gettext-0.25.patch
+      ]
+      ++ lib.optionals (lib.elem "gtk2" buildFlavors) [
+        (fetchpatch {
+          url = "https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch";
+          sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
+        })
+      ];
+
+      configureFlags = [
+        "--with-libgpg-error-prefix=${libgpg-error.dev}"
+        "--with-libassuan-prefix=${libassuan.dev}"
+        (lib.enableFeature withLibsecret "libsecret")
+      ]
+      ++ (map enableFeaturePinentry (lib.attrNames flavorInfo));
+
+      postInstall =
+        lib.optionalString (lib.elem "gnome3" buildFlavors) ''
+          wrapGApp $out/bin/pinentry-gnome3
+        ''
+        + lib.optionalString (lib.elem "qt5" buildFlavors) ''
+          wrapQtApp $out/bin/pinentry-qt5
+          ln -sf $out/bin/pinentry-qt5 $out/bin/pinentry-qt
+        ''
+        + lib.optionalString (lib.elem "qt" buildFlavors) ''
+          wrapQtApp $out/bin/pinentry-qt
+        '';
+
+      passthru = {
+        flavors = buildFlavors;
+      };
+
+      meta = {
+        homepage = "https://gnupg.org/software/pinentry/index.html";
+        description = "GnuPG’s interface to passphrase input";
+        license = lib.licenses.gpl2Plus;
+        platforms =
+          if lib.elem "gnome3" buildFlavors then
+            lib.platforms.linux
+          else if (lib.elem "qt5" buildFlavors || lib.elem "qt" buildFlavors) then
+            (lib.remove "aarch64-darwin" lib.platforms.all)
+          else
+            lib.platforms.all;
+        longDescription = ''
+          Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
+          to enter a passphrase when `gpg` or `gpg2` is run and needs it.
+        '';
+        maintainers = with lib.maintainers; [ fpletz ];
+        mainProgram = "pinentry";
+      };
+    };
+in
+{
+  pinentry-curses = buildPinentry "curses" [
+    "curses"
+    "tty"
+  ];
+  pinentry-emacs = buildPinentry "emacs" [
+    "emacs"
+    "curses"
+    "tty"
+  ];
+  pinentry-gnome3 = buildPinentry "gnome3" [
+    "gnome3"
+    "curses"
+    "tty"
+  ];
+  pinentry-gtk2 = buildPinentry "gtk2" [
+    "gtk2"
+    "curses"
+    "tty"
+  ];
+  pinentry-qt5 = buildPinentry "qt5" [
+    "qt5"
+    "curses"
+    "tty"
+  ];
+  pinentry-qt = buildPinentry "qt" [
+    "qt"
+    "curses"
+    "tty"
+  ];
+  pinentry-tty = buildPinentry "tty" [ "tty" ];
+  pinentry-all = buildPinentry "all" [
+    "curses"
+    "tty"
+    "gtk2"
+    "gnome3"
+    "qt"
+    "emacs"
+  ];
+}
diff --git a/pkgs/tools/security/pinentry/autoconf-ar.patch b/pkgs/tools/security/pinentry/autoconf-ar.patch
deleted file mode 100644
index 6f531cfce325..000000000000
--- a/pkgs/tools/security/pinentry/autoconf-ar.patch
+++ /dev/null
@@ -1,35 +0,0 @@
-diff -ur a/configure.ac b/configure.ac
---- a/configure.ac	2019-09-14 11:30:11.584847746 +0000
-+++ b/configure.ac	2019-09-14 11:31:26.692355265 +0000
-@@ -81,6 +81,7 @@
- AC_PROG_CPP
- AC_PROG_INSTALL
- AC_PROG_RANLIB
-+AC_CHECK_TOOL(AR, ar)
- # We need to check for cplusplus here because we may not do the test
- # for Qt and autoconf does does not allow that.
- AC_PROG_CXX
-diff -ur a/pinentry/Makefile.in b/pinentry/Makefile.in
---- a/pinentry/Makefile.in	2017-12-03 17:43:23.000000000 +0000
-+++ b/pinentry/Makefile.in	2019-09-14 11:32:02.532000236 +0000
-@@ -113,7 +113,7 @@
- CONFIG_CLEAN_FILES =
- CONFIG_CLEAN_VPATH_FILES =
- LIBRARIES = $(noinst_LIBRARIES)
--AR = ar
-+AR = @AR@
- ARFLAGS = cru
- AM_V_AR = $(am__v_AR_@AM_V@)
- am__v_AR_ = $(am__v_AR_@AM_DEFAULT_V@)
-diff -ur a/secmem/Makefile.in b/secmem/Makefile.in
---- a/secmem/Makefile.in	2017-12-03 17:43:23.000000000 +0000
-+++ b/secmem/Makefile.in	2019-09-14 11:31:58.764934552 +0000
-@@ -113,7 +113,7 @@
- CONFIG_CLEAN_FILES =
- CONFIG_CLEAN_VPATH_FILES =
- LIBRARIES = $(noinst_LIBRARIES)
--AR = ar
-+AR = @AR@
- ARFLAGS = cru
- AM_V_AR = $(am__v_AR_@AM_V@)
- am__v_AR_ = $(am__v_AR_@AM_DEFAULT_V@)
diff --git a/pkgs/tools/security/pinentry/default.nix b/pkgs/tools/security/pinentry/default.nix
deleted file mode 100644
index bbda793a4448..000000000000
--- a/pkgs/tools/security/pinentry/default.nix
+++ /dev/null
@@ -1,186 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  autoreconfHook,
-  wrapGAppsHook3,
-  kdePackages,
-  libgpg-error,
-  libassuan,
-  libsForQt5,
-  qt6,
-  ncurses,
-  gtk2,
-  gcr,
-  withLibsecret ? true,
-  libsecret,
-}:
-
-let
-  flavorInfo = {
-    tty = {
-      flag = "tty";
-    };
-    curses = {
-      flag = "curses";
-      buildInputs = [ ncurses ];
-    };
-    gtk2 = {
-      flag = "gtk2";
-      buildInputs = [ gtk2 ];
-    };
-    gnome3 = {
-      flag = "gnome3";
-      buildInputs = [ gcr ];
-      nativeBuildInputs = [ wrapGAppsHook3 ];
-    };
-    qt5 = {
-      flag = "qt5";
-      buildInputs = [
-        libsForQt5.qtbase
-        libsForQt5.kwayland
-        libsForQt5.qtx11extras
-      ];
-      nativeBuildInputs = [ libsForQt5.wrapQtAppsHook ];
-    };
-    qt = {
-      flag = "qt";
-      buildInputs = [
-        qt6.qtbase
-        qt6.qtwayland
-        kdePackages.kguiaddons
-      ];
-      nativeBuildInputs = [ qt6.wrapQtAppsHook ];
-    };
-    emacs = {
-      flag = "emacs";
-    };
-  };
-
-  buildPinentry =
-    pinentryExtraPname: buildFlavors:
-    let
-      enableFeaturePinentry =
-        f: lib.enableFeature (lib.elem f buildFlavors) ("pinentry-" + flavorInfo.${f}.flag);
-    in
-    stdenv.mkDerivation rec {
-      pname = "pinentry-${pinentryExtraPname}";
-      version = "1.3.2";
-
-      src = fetchurl {
-        url = "mirror://gnupg/pinentry/pinentry-${version}.tar.bz2";
-        hash = "sha256-jphu2IVhtNpunv4MVPpMqJIwNcmSZN8LBGRJfF+5Tp4=";
-      };
-
-      nativeBuildInputs = [
-        pkg-config
-        autoreconfHook
-      ]
-      ++ lib.concatMap (f: flavorInfo.${f}.nativeBuildInputs or [ ]) buildFlavors;
-
-      buildInputs = [
-        libgpg-error
-        libassuan
-      ]
-      ++ lib.optional withLibsecret libsecret
-      ++ lib.concatMap (f: flavorInfo.${f}.buildInputs or [ ]) buildFlavors;
-
-      dontWrapGApps = true;
-      dontWrapQtApps = true;
-
-      patches = [
-        ./autoconf-ar.patch
-        ./gettext-0.25.patch
-      ]
-      ++ lib.optionals (lib.elem "gtk2" buildFlavors) [
-        (fetchpatch {
-          url = "https://salsa.debian.org/debian/pinentry/raw/debian/1.1.0-1/debian/patches/0007-gtk2-When-X11-input-grabbing-fails-try-again-over-0..patch";
-          sha256 = "15r1axby3fdlzz9wg5zx7miv7gqx2jy4immaw4xmmw5skiifnhfd";
-        })
-      ];
-
-      configureFlags = [
-        "--with-libgpg-error-prefix=${libgpg-error.dev}"
-        "--with-libassuan-prefix=${libassuan.dev}"
-        (lib.enableFeature withLibsecret "libsecret")
-      ]
-      ++ (map enableFeaturePinentry (lib.attrNames flavorInfo));
-
-      postInstall =
-        lib.optionalString (lib.elem "gnome3" buildFlavors) ''
-          wrapGApp $out/bin/pinentry-gnome3
-        ''
-        + lib.optionalString (lib.elem "qt5" buildFlavors) ''
-          wrapQtApp $out/bin/pinentry-qt5
-          ln -sf $out/bin/pinentry-qt5 $out/bin/pinentry-qt
-        ''
-        + lib.optionalString (lib.elem "qt" buildFlavors) ''
-          wrapQtApp $out/bin/pinentry-qt
-        '';
-
-      passthru = {
-        flavors = buildFlavors;
-      };
-
-      meta = {
-        homepage = "https://gnupg.org/software/pinentry/index.html";
-        description = "GnuPG’s interface to passphrase input";
-        license = lib.licenses.gpl2Plus;
-        platforms =
-          if lib.elem "gnome3" buildFlavors then
-            lib.platforms.linux
-          else if (lib.elem "qt5" buildFlavors || lib.elem "qt" buildFlavors) then
-            (lib.remove "aarch64-darwin" lib.platforms.all)
-          else
-            lib.platforms.all;
-        longDescription = ''
-          Pinentry provides a console and (optional) GTK and Qt GUIs allowing users
-          to enter a passphrase when `gpg` or `gpg2` is run and needs it.
-        '';
-        maintainers = with lib.maintainers; [ fpletz ];
-        mainProgram = "pinentry";
-      };
-    };
-in
-{
-  pinentry-curses = buildPinentry "curses" [
-    "curses"
-    "tty"
-  ];
-  pinentry-emacs = buildPinentry "emacs" [
-    "emacs"
-    "curses"
-    "tty"
-  ];
-  pinentry-gnome3 = buildPinentry "gnome3" [
-    "gnome3"
-    "curses"
-    "tty"
-  ];
-  pinentry-gtk2 = buildPinentry "gtk2" [
-    "gtk2"
-    "curses"
-    "tty"
-  ];
-  pinentry-qt5 = buildPinentry "qt5" [
-    "qt5"
-    "curses"
-    "tty"
-  ];
-  pinentry-qt = buildPinentry "qt" [
-    "qt"
-    "curses"
-    "tty"
-  ];
-  pinentry-tty = buildPinentry "tty" [ "tty" ];
-  pinentry-all = buildPinentry "all" [
-    "curses"
-    "tty"
-    "gtk2"
-    "gnome3"
-    "qt"
-    "emacs"
-  ];
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f31ca8803ddc..9bac162e415e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3234,7 +3234,7 @@ with pkgs;
     callPackage ../applications/window-managers/phosh/phosh-mobile-settings.nix
       { };
 
-  inherit (callPackages ../tools/security/pinentry { })
+  inherit (callPackages ../by-name/pi/pinentry/package.nix { })
     pinentry-curses
     pinentry-emacs
     pinentry-gtk2
