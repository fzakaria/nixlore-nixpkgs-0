From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] xfce4-i3-workspaces-plugin: move to top-level
Date: Sat, 20 Dec 2025 03:02:09 +0000
Message-ID: <472595.patch.dfd759331b34@nixpkgs.nixlore.dev>
In-Reply-To: <472595@nixpkgs.nixlore.dev>
References: <472595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/472595/commits/dfd759331b344dd022199149debafe7c51a7773b
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../gettext-0.25.patch                        | 21 +++++++
 .../xf/xfce4-i3-workspaces-plugin/package.nix | 59 +++++++++++++++++++
 pkgs/desktops/xfce/default.nix                |  3 +-
 .../xfce4-i3-workspaces-plugin/default.nix    | 59 -------------------
 .../gettext-0.25.patch                        | 21 -------
 5 files changed, 81 insertions(+), 82 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfce4-i3-workspaces-plugin/gettext-0.25.patch
 create mode 100644 pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
 delete mode 100644 pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/gettext-0.25.patch

diff --git a/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/gettext-0.25.patch b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/gettext-0.25.patch
new file mode 100644
index 000000000000..307c8ca563ef
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/gettext-0.25.patch
@@ -0,0 +1,21 @@
+diff --git a/configure.ac.in b/configure.ac.in
+index 7932c16..1778d38 100644
+--- a/configure.ac.in
++++ b/configure.ac.in
+@@ -24,6 +24,7 @@ AC_COPYRIGHT([Copyright (C) 2014
+ AC_INIT([xfce4-i3-workspaces-plugin], [plugin_version], [https://github.com/denesb/xfce4-i3-workspaces-plugin/issues], [xfce4-i3-workspaces-plugin])
+ AC_PREREQ([2.50])
+ AC_REVISION([xfce4_panel_version_build])
++AC_CONFIG_MACRO_DIRS([m4])
+ 
+ dnl ***************************
+ dnl *** Initialize automake ***
+@@ -31,6 +32,8 @@ dnl ***************************
+ AM_INIT_AUTOMAKE([1.8 no-dist-gzip dist-bzip2 tar-ustar])
+ AM_CONFIG_HEADER([config.h])
+ AM_MAINTAINER_MODE()
++AM_GNU_GETTEXT_VERSION([0.21])
++AM_GNU_GETTEXT([external])
+ m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES([yes])])
+ 
+ dnl **************************
diff --git a/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
new file mode 100644
index 000000000000..cffdb404c097
--- /dev/null
+++ b/pkgs/by-name/xf/xfce4-i3-workspaces-plugin/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gettext,
+  pkg-config,
+  intltool,
+  gtk3,
+  libxfce4ui,
+  libxfce4util,
+  xfce4-dev-tools,
+  xfce4-panel,
+  i3ipc-glib,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "xfce4-i3-workspaces-plugin";
+  version = "1.4.2";
+
+  src = fetchFromGitHub {
+    owner = "denesb";
+    repo = "xfce4-i3-workspaces-plugin";
+    rev = version;
+    sha256 = "sha256-CKpofupoJhe5IORJgij6gOGotB+dGkUDtTUdon8/JdE=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    pkg-config
+    intltool
+    xfce4-dev-tools
+  ];
+
+  buildInputs = [
+    gtk3
+    libxfce4ui
+    libxfce4util
+    xfce4-panel
+    i3ipc-glib
+  ];
+
+  patches = [
+    # Fix build with gettext 0.25
+    # https://hydra.nixos.org/build/302762031/nixlog/2
+    # FIXME: remove when gettext is fixed
+    ./gettext-0.25.patch
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    homepage = "https://github.com/denesb/xfce4-i3-workspaces-plugin";
+    description = "Workspace switcher plugin for xfce4-panel which can be used for the i3 window manager";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ berbiche ];
+    teams = [ lib.teams.xfce ];
+  };
+}
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index 8db8899e8c49..1d8e295718dd 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -89,8 +89,6 @@ makeScopeWithSplicing' {
 
       #### PANEL PLUGINS
 
-      xfce4-i3-workspaces-plugin = callPackage ./panel-plugins/xfce4-i3-workspaces-plugin { };
-
       xfce4-netload-plugin = callPackage ./panel-plugins/xfce4-netload-plugin { };
 
       xfce4-notes-plugin = callPackage ./panel-plugins/xfce4-notes-plugin { };
@@ -161,5 +159,6 @@ makeScopeWithSplicing' {
   xfce4-eyes-plugin = lib.warnOnInstantiate "‘xfce.xfce4-eyes-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-eyes-plugin’ directly" pkgs.xfce4-eyes-plugin; # Added on 2025-12-19
   xfce4-fsguard-plugin = lib.warnOnInstantiate "‘xfce.xfce4-fsguard-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-fsguard-plugin’ directly" pkgs.xfce4-fsguard-plugin; # Added on 2025-12-19
   xfce4-genmon-plugin = lib.warnOnInstantiate "‘xfce.xfce4-genmon-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-genmon-plugin’ directly" pkgs.xfce4-genmon-plugin; # Added on 2025-12-19
+  xfce4-i3-workspaces-plugin = lib.warnOnInstantiate "‘xfce.xfce4-i3-workspaces-plugin’ was moved to top-level. Please use ‘pkgs.xfce4-i3-workspaces-plugin’ directly" pkgs.xfce4-i3-workspaces-plugin; # Added on 2025-12-19
 
 }
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix b/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
deleted file mode 100644
index cffdb404c097..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/default.nix
+++ /dev/null
@@ -1,59 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gettext,
-  pkg-config,
-  intltool,
-  gtk3,
-  libxfce4ui,
-  libxfce4util,
-  xfce4-dev-tools,
-  xfce4-panel,
-  i3ipc-glib,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "xfce4-i3-workspaces-plugin";
-  version = "1.4.2";
-
-  src = fetchFromGitHub {
-    owner = "denesb";
-    repo = "xfce4-i3-workspaces-plugin";
-    rev = version;
-    sha256 = "sha256-CKpofupoJhe5IORJgij6gOGotB+dGkUDtTUdon8/JdE=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    pkg-config
-    intltool
-    xfce4-dev-tools
-  ];
-
-  buildInputs = [
-    gtk3
-    libxfce4ui
-    libxfce4util
-    xfce4-panel
-    i3ipc-glib
-  ];
-
-  patches = [
-    # Fix build with gettext 0.25
-    # https://hydra.nixos.org/build/302762031/nixlog/2
-    # FIXME: remove when gettext is fixed
-    ./gettext-0.25.patch
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = {
-    homepage = "https://github.com/denesb/xfce4-i3-workspaces-plugin";
-    description = "Workspace switcher plugin for xfce4-panel which can be used for the i3 window manager";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ berbiche ];
-    teams = [ lib.teams.xfce ];
-  };
-}
diff --git a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/gettext-0.25.patch b/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/gettext-0.25.patch
deleted file mode 100644
index 307c8ca563ef..000000000000
--- a/pkgs/desktops/xfce/panel-plugins/xfce4-i3-workspaces-plugin/gettext-0.25.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/configure.ac.in b/configure.ac.in
-index 7932c16..1778d38 100644
---- a/configure.ac.in
-+++ b/configure.ac.in
-@@ -24,6 +24,7 @@ AC_COPYRIGHT([Copyright (C) 2014
- AC_INIT([xfce4-i3-workspaces-plugin], [plugin_version], [https://github.com/denesb/xfce4-i3-workspaces-plugin/issues], [xfce4-i3-workspaces-plugin])
- AC_PREREQ([2.50])
- AC_REVISION([xfce4_panel_version_build])
-+AC_CONFIG_MACRO_DIRS([m4])
- 
- dnl ***************************
- dnl *** Initialize automake ***
-@@ -31,6 +32,8 @@ dnl ***************************
- AM_INIT_AUTOMAKE([1.8 no-dist-gzip dist-bzip2 tar-ustar])
- AM_CONFIG_HEADER([config.h])
- AM_MAINTAINER_MODE()
-+AM_GNU_GETTEXT_VERSION([0.21])
-+AM_GNU_GETTEXT([external])
- m4_ifdef([AM_SILENT_RULES], [AM_SILENT_RULES([yes])])
- 
- dnl **************************
