From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/10] xmonad_log_applet: Move to top-level
Date: Tue, 23 Dec 2025 14:19:03 +0000
Message-ID: <473588.patch.ef9581e784b7@nixpkgs.nixlore.dev>
In-Reply-To: <473588@nixpkgs.nixlore.dev>
References: <473588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473588/commits/ef9581e784b702bbf7aca8b944b4e1aa0a115bbb
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../xmonad/log-applet/default.nix             | 73 -------------------
 .../xmonad/log-applet/fix-paths.patch         | 57 ---------------
 .../xm/xmonad_log_applet/fix-paths.patch      | 57 +++++++++++++++
 pkgs/by-name/xm/xmonad_log_applet/package.nix | 73 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 -
 5 files changed, 130 insertions(+), 132 deletions(-)
 delete mode 100644 pkgs/applications/window-managers/xmonad/log-applet/default.nix
 delete mode 100644 pkgs/applications/window-managers/xmonad/log-applet/fix-paths.patch
 create mode 100644 pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch
 create mode 100644 pkgs/by-name/xm/xmonad_log_applet/package.nix

diff --git a/pkgs/applications/window-managers/xmonad/log-applet/default.nix b/pkgs/applications/window-managers/xmonad/log-applet/default.nix
deleted file mode 100644
index 069d5e9a9604..000000000000
--- a/pkgs/applications/window-managers/xmonad/log-applet/default.nix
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
-  xorg,
-  gtk2,
-  gtk3,
-  gnome-panel,
-  mate,
-  libxfce4util,
-  xfce4-panel,
-}:
-
-assert desktopSupport == "gnomeflashback" || desktopSupport == "mate" || desktopSupport == "xfce4";
-
-stdenv.mkDerivation rec {
-  version = "unstable-2017-09-15";
-  pname = "xmonad-log-applet";
-  name = "xmonad-log-applet-${desktopSupport}-${version}";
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
-    xorg.xcbutilwm
-  ]
-  ++ lib.optionals (desktopSupport == "gnomeflashback") [
-    gtk3
-    gnome-panel
-  ]
-  ++ lib.optionals (desktopSupport == "mate") [
-    gtk3
-    mate.mate-panel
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
-  PKG_CONFIG_LIBXFCE4PANEL_1_0_LIBDIR = "$(out)/lib";
-
-  meta = {
-    homepage = "https://github.com/kalj/xmonad-log-applet";
-    license = lib.licenses.bsd3;
-    broken = desktopSupport == "gnomeflashback" || desktopSupport == "xfce4";
-    description = "Applet that will display XMonad log information (${desktopSupport} version)";
-    platforms = lib.platforms.linux;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/window-managers/xmonad/log-applet/fix-paths.patch b/pkgs/applications/window-managers/xmonad/log-applet/fix-paths.patch
deleted file mode 100644
index 5e1fc7114dc8..000000000000
--- a/pkgs/applications/window-managers/xmonad/log-applet/fix-paths.patch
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
diff --git a/pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch b/pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch
new file mode 100644
index 000000000000..5e1fc7114dc8
--- /dev/null
+++ b/pkgs/by-name/xm/xmonad_log_applet/fix-paths.patch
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
diff --git a/pkgs/by-name/xm/xmonad_log_applet/package.nix b/pkgs/by-name/xm/xmonad_log_applet/package.nix
new file mode 100644
index 000000000000..069d5e9a9604
--- /dev/null
+++ b/pkgs/by-name/xm/xmonad_log_applet/package.nix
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
+  xorg,
+  gtk2,
+  gtk3,
+  gnome-panel,
+  mate,
+  libxfce4util,
+  xfce4-panel,
+}:
+
+assert desktopSupport == "gnomeflashback" || desktopSupport == "mate" || desktopSupport == "xfce4";
+
+stdenv.mkDerivation rec {
+  version = "unstable-2017-09-15";
+  pname = "xmonad-log-applet";
+  name = "xmonad-log-applet-${desktopSupport}-${version}";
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
+    xorg.xcbutilwm
+  ]
+  ++ lib.optionals (desktopSupport == "gnomeflashback") [
+    gtk3
+    gnome-panel
+  ]
+  ++ lib.optionals (desktopSupport == "mate") [
+    gtk3
+    mate.mate-panel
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
+  PKG_CONFIG_LIBXFCE4PANEL_1_0_LIBDIR = "$(out)/lib";
+
+  meta = {
+    homepage = "https://github.com/kalj/xmonad-log-applet";
+    license = lib.licenses.bsd3;
+    broken = desktopSupport == "gnomeflashback" || desktopSupport == "xfce4";
+    description = "Applet that will display XMonad log information (${desktopSupport} version)";
+    platforms = lib.platforms.linux;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3b16a60afbfc..632201b98804 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12466,8 +12466,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  xmonad_log_applet = callPackage ../applications/window-managers/xmonad/log-applet { };
-
   xmonad_log_applet_mate = xmonad_log_applet.override {
     desktopSupport = "mate";
   };
