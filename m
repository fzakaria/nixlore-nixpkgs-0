From: "coolcuber" <rpgeorg@clemson.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xmonad-log-applet: rename from xmonad_log_applet
Date: Tue, 28 Jul 2026 00:15:13 +0000
Message-ID: <546494.patch.eea5d75c62b8@nixpkgs.nixlore.dev>
In-Reply-To: <546494@nixpkgs.nixlore.dev>
References: <546494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546494/commits/eea5d75c62b840cd59e6d5e7690083a54c633323
X-GitHub-Login: coolcuber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xm/xmonad-log-applet/fix-paths.patch      | 57 +++++++++++++++
 pkgs/by-name/xm/xmonad-log-applet/package.nix | 73 +++++++++++++++++++
 .../xm/xmonad_log_applet/fix-paths.patch      | 57 ---------------
 pkgs/by-name/xm/xmonad_log_applet/package.nix | 73 -------------------
 pkgs/top-level/aliases.nix                    |  3 +
 pkgs/top-level/all-packages.nix               |  4 +-
 6 files changed, 135 insertions(+), 132 deletions(-)
 create mode 100644 pkgs/by-name/xm/xmonad-log-applet/fix-paths.patch
 create mode 100644 pkgs/by-name/xm/xmonad-log-applet/package.nix
 delete mode 100644 pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch
 delete mode 100644 pkgs/by-name/xm/xmonad_log_applet/package.nix

diff --git a/pkgs/by-name/xm/xmonad-log-applet/fix-paths.patch b/pkgs/by-name/xm/xmonad-log-applet/fix-paths.patch
new file mode 100644
index 000000000000..5e1fc7114dc8
--- /dev/null
+++ b/pkgs/by-name/xm/xmonad-log-applet/fix-paths.patch
@@ -0,0 +1,57 @@
+--- a/configure.ac
++++ b/configure.ac
+@@ -20,7 +20,7 @@
+ PKG_CHECK_MODULES(XCB, xcb xcb-ewmh)
+ 
+ PKG_CHECK_MODULES(DBUS_GLIB, dbus-glib-1 >= 0.80)
+-SESSION_BUS_SERVICES_DIR=`$PKG_CONFIG --variable=session_bus_services_dir dbus-1`
++SESSION_BUS_SERVICES_DIR=$prefix/share/dbus-1/services
+ AC_SUBST([SESSION_BUS_SERVICES_DIR])
+ 
+ AC_ARG_WITH(
+@@ -32,35 +32,35 @@
+ AS_IF(
+     [test "x$panel" = xgnome2],
+         [PKG_CHECK_MODULES(LIBPANEL, libpanelapplet-3.0 >= 2.32.0)]
+-        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=prefix libpanelapplet-3.0`/share/gnome-panel/applets
+-        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libpanelapplet-3.0`/libexec
++        LIBPANEL_APPLET_DIR=$prefix/share/gnome-panel/applets
++        PLUGIN_DIR=$prefix/libexec
+         [AC_DEFINE(PANEL_GNOME, 1, [panel type])]
+         [AC_DEFINE(PANEL_GNOME2, 1, [panel type])]
+         ,
+     [test "x$panel" = xgnome3],
+         [PKG_CHECK_MODULES(LIBPANEL, libpanelapplet-4.0 >= 3.0.0)]
+-        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=libpanel_applet_dir libpanelapplet-4.0`
+-        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libpanelapplet-4.0`/libexec
++        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --define-variable=prefix=$prefix --variable=libpanel_applet_dir libpanelapplet-4.0`
++        PLUGIN_DIR=$prefix/libexec
+         [AC_DEFINE(PANEL_GNOME, 1, [panel type])]
+         [AC_DEFINE(PANEL_GNOME3, 1, [panel type])]
+         ,
+     [test "x$panel" = xgnomeflashback],
+         [PKG_CHECK_MODULES(LIBPANEL, libpanel-applet >= 3.0.0)]
+-        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=libpanel_applet_dir libpanel-applet`
+-        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libpanel-applet`/libexec
++        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --define-variable=prefix=$prefix --variable=libpanel_applet_dir libpanel-applet`
++        PLUGIN_DIR=$prefix/libexec
+         [AC_DEFINE(PANEL_GNOME, 1, [panel type])]
+         [AC_DEFINE(PANEL_GNOMEFLASHBACK, 1, [panel type])]
+         ,
+     [test "x$panel" = xmate],
+         [PKG_CHECK_MODULES(LIBPANEL, libmatepanelapplet-4.0 >= 1.4.0)]
+-        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=prefix libmatepanelapplet-4.0`/share/mate-panel/applets
+-        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libmatepanelapplet-4.0`/libexec
++        LIBPANEL_APPLET_DIR=$prefix/share/mate-panel/applets
++        PLUGIN_DIR=$prefix/libexec
+         [AC_DEFINE(PANEL_MATE, 1, [panel type])]
+         ,
+     [test "x$panel" = xxfce4],
+         [PKG_CHECK_MODULES(LIBPANEL, libxfce4panel-1.0 >= 4.6.0)]
+-        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=prefix libxfce4panel-1.0`/share/xfce4/panel-plugins
+-        PLUGIN_DIR=`$PKG_CONFIG --variable=libdir libxfce4panel-1.0`/xfce4/panel/plugins
++        LIBPANEL_APPLET_DIR=$prefix/share/xfce4/panel-plugins
++        PLUGIN_DIR=`$PKG_CONFIG --define-variable=prefix=$prefix --variable=libdir libxfce4panel-1.0`/xfce4/panel/plugins
+         [AC_DEFINE(PANEL_XFCE4, 1, [panel type])]
+         ,
+     [AC_MSG_ERROR([Unknown panel type, use gnome2, gnome3, gnomeflashback, mate or xfce4])]
diff --git a/pkgs/by-name/xm/xmonad-log-applet/package.nix b/pkgs/by-name/xm/xmonad-log-applet/package.nix
new file mode 100644
index 000000000000..996350e14a1e
--- /dev/null
+++ b/pkgs/by-name/xm/xmonad-log-applet/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  autoreconfHook,
+  glib,
+  dbus-glib,
+  desktopSupport ? "gnomeflashback",
+  libxcb-wm,
+  gtk2,
+  gtk3,
+  gnome-panel,
+  mate-panel,
+  libxfce4util,
+  xfce4-panel,
+}:
+
+assert desktopSupport == "gnomeflashback" || desktopSupport == "mate" || desktopSupport == "xfce4";
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "2.1.0-unstable-2017-09-15";
+  pname = "xmonad-log-applet";
+  name = "xmonad-log-applet-${desktopSupport}-${finalAttrs.version}";
+
+  src = fetchFromGitHub {
+    owner = "kalj";
+    repo = "xmonad-log-applet";
+    rev = "a1b294cad2f266e4f18d9de34167fa96a0ffdba8";
+    sha256 = "042307grf4zvn61gnflhsj5xsjykrk9sjjsprprm4iij0qpybxcw";
+  };
+
+  buildInputs = [
+    glib
+    dbus-glib
+    libxcb-wm
+  ]
+  ++ lib.optionals (desktopSupport == "gnomeflashback") [
+    gtk3
+    gnome-panel
+  ]
+  ++ lib.optionals (desktopSupport == "mate") [
+    gtk3
+    mate-panel
+  ]
+  ++ lib.optionals (desktopSupport == "xfce4") [
+    gtk2
+    libxfce4util
+    xfce4-panel
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+  ];
+
+  configureFlags = [ "--with-panel=${desktopSupport}" ];
+
+  patches = [ ./fix-paths.patch ];
+
+  # Setup hook replaces ${prefix} in pc files so we cannot use
+  # --define-variable=prefix=$prefix
+  env.PKG_CONFIG_LIBXFCE4PANEL_1_0_LIBDIR = "$(out)/lib";
+
+  meta = {
+    homepage = "https://github.com/kalj/xmonad-log-applet";
+    license = lib.licenses.bsd3;
+    broken = desktopSupport == "gnomeflashback" || desktopSupport == "xfce4";
+    description = "Applet that will display XMonad log information (${desktopSupport} version)";
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch b/pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch
deleted file mode 100644
index 5e1fc7114dc8..000000000000
--- a/pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch
+++ /dev/null
@@ -1,57 +0,0 @@
---- a/configure.ac
-+++ b/configure.ac
-@@ -20,7 +20,7 @@
- PKG_CHECK_MODULES(XCB, xcb xcb-ewmh)
- 
- PKG_CHECK_MODULES(DBUS_GLIB, dbus-glib-1 >= 0.80)
--SESSION_BUS_SERVICES_DIR=`$PKG_CONFIG --variable=session_bus_services_dir dbus-1`
-+SESSION_BUS_SERVICES_DIR=$prefix/share/dbus-1/services
- AC_SUBST([SESSION_BUS_SERVICES_DIR])
- 
- AC_ARG_WITH(
-@@ -32,35 +32,35 @@
- AS_IF(
-     [test "x$panel" = xgnome2],
-         [PKG_CHECK_MODULES(LIBPANEL, libpanelapplet-3.0 >= 2.32.0)]
--        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=prefix libpanelapplet-3.0`/share/gnome-panel/applets
--        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libpanelapplet-3.0`/libexec
-+        LIBPANEL_APPLET_DIR=$prefix/share/gnome-panel/applets
-+        PLUGIN_DIR=$prefix/libexec
-         [AC_DEFINE(PANEL_GNOME, 1, [panel type])]
-         [AC_DEFINE(PANEL_GNOME2, 1, [panel type])]
-         ,
-     [test "x$panel" = xgnome3],
-         [PKG_CHECK_MODULES(LIBPANEL, libpanelapplet-4.0 >= 3.0.0)]
--        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=libpanel_applet_dir libpanelapplet-4.0`
--        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libpanelapplet-4.0`/libexec
-+        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --define-variable=prefix=$prefix --variable=libpanel_applet_dir libpanelapplet-4.0`
-+        PLUGIN_DIR=$prefix/libexec
-         [AC_DEFINE(PANEL_GNOME, 1, [panel type])]
-         [AC_DEFINE(PANEL_GNOME3, 1, [panel type])]
-         ,
-     [test "x$panel" = xgnomeflashback],
-         [PKG_CHECK_MODULES(LIBPANEL, libpanel-applet >= 3.0.0)]
--        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=libpanel_applet_dir libpanel-applet`
--        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libpanel-applet`/libexec
-+        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --define-variable=prefix=$prefix --variable=libpanel_applet_dir libpanel-applet`
-+        PLUGIN_DIR=$prefix/libexec
-         [AC_DEFINE(PANEL_GNOME, 1, [panel type])]
-         [AC_DEFINE(PANEL_GNOMEFLASHBACK, 1, [panel type])]
-         ,
-     [test "x$panel" = xmate],
-         [PKG_CHECK_MODULES(LIBPANEL, libmatepanelapplet-4.0 >= 1.4.0)]
--        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=prefix libmatepanelapplet-4.0`/share/mate-panel/applets
--        PLUGIN_DIR=`$PKG_CONFIG --variable=prefix libmatepanelapplet-4.0`/libexec
-+        LIBPANEL_APPLET_DIR=$prefix/share/mate-panel/applets
-+        PLUGIN_DIR=$prefix/libexec
-         [AC_DEFINE(PANEL_MATE, 1, [panel type])]
-         ,
-     [test "x$panel" = xxfce4],
-         [PKG_CHECK_MODULES(LIBPANEL, libxfce4panel-1.0 >= 4.6.0)]
--        LIBPANEL_APPLET_DIR=`$PKG_CONFIG --variable=prefix libxfce4panel-1.0`/share/xfce4/panel-plugins
--        PLUGIN_DIR=`$PKG_CONFIG --variable=libdir libxfce4panel-1.0`/xfce4/panel/plugins
-+        LIBPANEL_APPLET_DIR=$prefix/share/xfce4/panel-plugins
-+        PLUGIN_DIR=`$PKG_CONFIG --define-variable=prefix=$prefix --variable=libdir libxfce4panel-1.0`/xfce4/panel/plugins
-         [AC_DEFINE(PANEL_XFCE4, 1, [panel type])]
-         ,
-     [AC_MSG_ERROR([Unknown panel type, use gnome2, gnome3, gnomeflashback, mate or xfce4])]
diff --git a/pkgs/by-name/xm/xmonad_log_applet/package.nix b/pkgs/by-name/xm/xmonad_log_applet/package.nix
deleted file mode 100644
index 996350e14a1e..000000000000
--- a/pkgs/by-name/xm/xmonad_log_applet/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  autoreconfHook,
-  glib,
-  dbus-glib,
-  desktopSupport ? "gnomeflashback",
-  libxcb-wm,
-  gtk2,
-  gtk3,
-  gnome-panel,
-  mate-panel,
-  libxfce4util,
-  xfce4-panel,
-}:
-
-assert desktopSupport == "gnomeflashback" || desktopSupport == "mate" || desktopSupport == "xfce4";
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "2.1.0-unstable-2017-09-15";
-  pname = "xmonad-log-applet";
-  name = "xmonad-log-applet-${desktopSupport}-${finalAttrs.version}";
-
-  src = fetchFromGitHub {
-    owner = "kalj";
-    repo = "xmonad-log-applet";
-    rev = "a1b294cad2f266e4f18d9de34167fa96a0ffdba8";
-    sha256 = "042307grf4zvn61gnflhsj5xsjykrk9sjjsprprm4iij0qpybxcw";
-  };
-
-  buildInputs = [
-    glib
-    dbus-glib
-    libxcb-wm
-  ]
-  ++ lib.optionals (desktopSupport == "gnomeflashback") [
-    gtk3
-    gnome-panel
-  ]
-  ++ lib.optionals (desktopSupport == "mate") [
-    gtk3
-    mate-panel
-  ]
-  ++ lib.optionals (desktopSupport == "xfce4") [
-    gtk2
-    libxfce4util
-    xfce4-panel
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    pkg-config
-  ];
-
-  configureFlags = [ "--with-panel=${desktopSupport}" ];
-
-  patches = [ ./fix-paths.patch ];
-
-  # Setup hook replaces ${prefix} in pc files so we cannot use
-  # --define-variable=prefix=$prefix
-  env.PKG_CONFIG_LIBXFCE4PANEL_1_0_LIBDIR = "$(out)/lib";
-
-  meta = {
-    homepage = "https://github.com/kalj/xmonad-log-applet";
-    license = lib.licenses.bsd3;
-    broken = desktopSupport == "gnomeflashback" || desktopSupport == "xfce4";
-    description = "Applet that will display XMonad log information (${desktopSupport} version)";
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-})
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 4d8b40b401dc..406b575bdb4d 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2552,6 +2552,9 @@ mapAliases {
   xloadimage = throw "'xloadimage' has been removed as it was unmaintained upstream"; # Added 2026-05-05
   xmlada = throw "'xmlada' has been renamed to/replaced by 'gnatPackages.xmlada'"; # Converted to throw 2025-10-27
   xmlroff = throw "'xmlroff' has been removed as it is unmaintained and broken"; # Added 2025-05-18
+  xmonad_log_applet = warnAlias "'xmonad_log_applet' has been renamed to 'xmonad-log-applet'" xmonad-log-applet; # Added 2026-07-27
+  xmonad_log_applet_mate = warnAlias "'xmonad_log_applet_mate' has been renamed to 'xmonad-log-applet-mate'" xmonad-log-applet-mate; # Added 2026-07-27
+  xmonad_log_applet_xfce = warnAlias "'xmonad_log_applet_xfce' has been renamed to 'xmonad-log-applet-xfce'" xmonad-log-applet-xfce; # Added 2026-07-27
   xneur = throw "'xneur' has been removed as it is unmaintained and depends on pcre, which is deprecated"; # Added 2026-06-06
   xo = throw "Use 'dbtpl' instead of 'xo'"; # Added 2025-09-28
   xonsh-unwrapped = throw "'xonsh-unwrapped' has been renamed to/replaced by 'python3Packages.xonsh'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 90657647587f..5034f95dd587 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9762,11 +9762,11 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  xmonad_log_applet_mate = xmonad_log_applet.override {
+  xmonad-log-applet-mate = xmonad-log-applet.override {
     desktopSupport = "mate";
   };
 
-  xmonad_log_applet_xfce = xmonad_log_applet.override {
+  xmonad-log-applet-xfce = xmonad-log-applet.override {
     desktopSupport = "xfce4";
   };
 
