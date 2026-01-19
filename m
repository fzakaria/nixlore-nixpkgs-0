From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] pantheon.gnome-settings-daemon: 46.0 -> 48.1
Date: Mon, 19 Jan 2026 15:18:20 +0000
Message-ID: <481657.patch.d9871383f673@nixpkgs.nixlore.dev>
In-Reply-To: <481657@nixpkgs.nixlore.dev>
References: <481657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481657/commits/d9871383f673e9040c331b070e735d6fa6f341ad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/GNOME/gnome-settings-daemon/blob/48.1/NEWS
---
 .../add-gnome-session-ctl-option.patch        |  58 --------
 .../gnome-settings-daemon46/fix-paths.patch   |  15 --
 .../gn/gnome-settings-daemon46/package.nix    | 119 ---------------
 .../add-gnome-session-ctl-option.patch        |  58 ++++++++
 .../gnome-settings-daemon48/fix-paths.patch   |  15 ++
 .../gn/gnome-settings-daemon48/package.nix    | 136 ++++++++++++++++++
 pkgs/desktops/pantheon/default.nix            |   4 +-
 pkgs/top-level/aliases.nix                    |   1 +
 8 files changed, 212 insertions(+), 194 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnome-settings-daemon46/add-gnome-session-ctl-option.patch
 delete mode 100644 pkgs/by-name/gn/gnome-settings-daemon46/fix-paths.patch
 delete mode 100644 pkgs/by-name/gn/gnome-settings-daemon46/package.nix
 create mode 100644 pkgs/by-name/gn/gnome-settings-daemon48/add-gnome-session-ctl-option.patch
 create mode 100644 pkgs/by-name/gn/gnome-settings-daemon48/fix-paths.patch
 create mode 100644 pkgs/by-name/gn/gnome-settings-daemon48/package.nix

diff --git a/pkgs/by-name/gn/gnome-settings-daemon46/add-gnome-session-ctl-option.patch b/pkgs/by-name/gn/gnome-settings-daemon46/add-gnome-session-ctl-option.patch
deleted file mode 100644
index 8bdf39ce37b6..000000000000
--- a/pkgs/by-name/gn/gnome-settings-daemon46/add-gnome-session-ctl-option.patch
+++ /dev/null
@@ -1,58 +0,0 @@
-From aae1e774dd9de22fe3520cf9eb2bfbf7216f5eb0 Mon Sep 17 00:00:00 2001
-From: WORLDofPEACE <worldofpeace@protonmail.ch>
-Date: Sun, 20 Sep 2020 16:09:36 -0400
-Subject: [PATCH] build: add a gnome_session_ctl_path option
-
-In gsd.service.in the ExecStopPost expects g-s-d libexecdir to
-be from the same prefix as gnome-session's, and this is not necessarily
-true as there are linux distro's that install their packages into their
-own individual prefixes (like NixOS or Guix).
----
- meson_options.txt      | 1 +
- plugins/gsd.service.in | 2 +-
- plugins/meson.build    | 6 ++++++
- 3 files changed, 8 insertions(+), 1 deletion(-)
-
-diff --git a/meson_options.txt b/meson_options.txt
-index 3e04cf64f..21e003c61 100644
---- a/meson_options.txt
-+++ b/meson_options.txt
-@@ -1,4 +1,5 @@
- option('udev_dir', type: 'string', value: '', description: 'Absolute path of the udev base directory')
-+option('gnome_session_ctl_path', type: 'string', value: '', description: 'Absolute path to the gnome-session-ctl binary')
- option('systemd', type: 'boolean', value: true, description: 'Enable systemd integration')
- 
- option('alsa', type: 'boolean', value: true, description: 'build with ALSA support (not optional on Linux platforms)')
-diff --git a/plugins/gsd.service.in b/plugins/gsd.service.in
-index 79b5f5536..bfbde6d05 100644
---- a/plugins/gsd.service.in
-+++ b/plugins/gsd.service.in
-@@ -23,4 +23,4 @@ BusName=@plugin_dbus_name@
- TimeoutStopSec=5
- # We cannot use OnFailure as e.g. dependency failures are normal
- # https://github.com/systemd/systemd/issues/12352
--ExecStopPost=@libexecdir@/gnome-session-ctl --exec-stop-check
-+ExecStopPost=@gnome_session_ctl@ --exec-stop-check
-diff --git a/plugins/meson.build b/plugins/meson.build
-index 83e018854..266a0f093 100644
---- a/plugins/meson.build
-+++ b/plugins/meson.build
-@@ -20,6 +20,11 @@ all_plugins = [
- 
- disabled_plugins = []
- 
-+gnome_session_ctl = get_option('gnome_session_ctl_path')
-+if gnome_session_ctl == ''
-+  gnome_session_ctl = join_paths(gsd_libexecdir, 'gnome-session-ctl')
-+endif
-+
- if not enable_smartcard
-     disabled_plugins += ['smartcard']
- endif
-@@ -125,6 +130,7 @@ foreach plugin: all_plugins
-         unit_conf.set('plugin_name', plugin_name)
-         unit_conf.set('description', plugin_description)
-         unit_conf.set('libexecdir', gsd_libexecdir)
-+        unit_conf.set('gnome_session_ctl', gnome_session_ctl)
-         unit_conf.set('plugin_dbus_name', plugin_dbus_name)
-         unit_conf.set('plugin_restart', plugin_restart_rule.get(plugin_name, 'on-failure'))
diff --git a/pkgs/by-name/gn/gnome-settings-daemon46/fix-paths.patch b/pkgs/by-name/gn/gnome-settings-daemon46/fix-paths.patch
deleted file mode 100644
index 2229302cab7c..000000000000
--- a/pkgs/by-name/gn/gnome-settings-daemon46/fix-paths.patch
+++ /dev/null
@@ -1,15 +0,0 @@
---- a/plugins/datetime/tz.h
-+++ b/plugins/datetime/tz.h
-@@ -27,11 +27,7 @@
- 
- #include <glib.h>
- 
--#ifndef __sun
--#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
--#else
--#  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab"
--#endif
-+#define TZ_DATA_FILE "@tzdata@/share/zoneinfo/zone.tab"
- 
- typedef struct _TzDB TzDB;
- typedef struct _TzLocation TzLocation;
diff --git a/pkgs/by-name/gn/gnome-settings-daemon46/package.nix b/pkgs/by-name/gn/gnome-settings-daemon46/package.nix
deleted file mode 100644
index 550c7c6d1023..000000000000
--- a/pkgs/by-name/gn/gnome-settings-daemon46/package.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-{
-  stdenv,
-  lib,
-  replaceVars,
-  fetchurl,
-  meson,
-  ninja,
-  pkg-config,
-  perl,
-  gettext,
-  gtk3,
-  glib,
-  libnotify,
-  libgnomekbd,
-  libpulseaudio,
-  alsa-lib,
-  libcanberra-gtk3,
-  upower,
-  colord,
-  libgweather,
-  polkit,
-  gsettings-desktop-schemas,
-  geoclue2,
-  systemd,
-  libgudev,
-  libwacom,
-  libxslt,
-  libxml2,
-  modemmanager,
-  networkmanager,
-  gnome-desktop,
-  geocode-glib_2,
-  docbook_xsl,
-  wrapGAppsHook3,
-  python3,
-  tzdata,
-  gcr_4,
-  gnome-session-ctl,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "gnome-settings-daemon";
-  version = "46.0";
-
-  src = fetchurl {
-    url = "mirror://gnome/sources/gnome-settings-daemon/${lib.versions.major finalAttrs.version}/gnome-settings-daemon-${finalAttrs.version}.tar.xz";
-    hash = "sha256-C5oPZPoYqOfgm0yVo/dU+gM8LNvS3DVwHwYYVywcs9c=";
-  };
-
-  patches = [
-    # https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/202
-    ./add-gnome-session-ctl-option.patch
-
-    (replaceVars ./fix-paths.patch {
-      inherit tzdata;
-    })
-  ];
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-    perl
-    gettext
-    libxml2
-    libxslt
-    docbook_xsl
-    wrapGAppsHook3
-    python3
-  ];
-
-  buildInputs = [
-    gtk3
-    glib
-    gsettings-desktop-schemas
-    modemmanager
-    networkmanager
-    libnotify
-    libgnomekbd # for org.gnome.libgnomekbd.keyboard schema
-    gnome-desktop
-    libpulseaudio
-    alsa-lib
-    libcanberra-gtk3
-    upower
-    colord
-    libgweather
-    polkit
-    geocode-glib_2
-    geoclue2
-    systemd
-    libgudev
-    libwacom
-    gcr_4
-  ];
-
-  mesonFlags = [
-    "-Dudev_dir=${placeholder "out"}/lib/udev"
-    "-Dgnome_session_ctl_path=${gnome-session-ctl}/libexec/gnome-session-ctl"
-  ];
-
-  # Default for release buildtype but passed manually because
-  # we're using plain
-  env.NIX_CFLAGS_COMPILE = "-DG_DISABLE_CAST_CHECKS";
-
-  postPatch = ''
-    for f in gnome-settings-daemon/codegen.py plugins/power/gsd-power-constants-update.pl; do
-      chmod +x $f
-      patchShebangs $f
-    done
-  '';
-
-  meta = {
-    description = "GNOME Settings Daemon";
-    homepage = "https://gitlab.gnome.org/GNOME/gnome-settings-daemon/";
-    license = lib.licenses.gpl2Plus;
-    teams = [ lib.teams.pantheon ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/add-gnome-session-ctl-option.patch b/pkgs/by-name/gn/gnome-settings-daemon48/add-gnome-session-ctl-option.patch
new file mode 100644
index 000000000000..8bdf39ce37b6
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/add-gnome-session-ctl-option.patch
@@ -0,0 +1,58 @@
+From aae1e774dd9de22fe3520cf9eb2bfbf7216f5eb0 Mon Sep 17 00:00:00 2001
+From: WORLDofPEACE <worldofpeace@protonmail.ch>
+Date: Sun, 20 Sep 2020 16:09:36 -0400
+Subject: [PATCH] build: add a gnome_session_ctl_path option
+
+In gsd.service.in the ExecStopPost expects g-s-d libexecdir to
+be from the same prefix as gnome-session's, and this is not necessarily
+true as there are linux distro's that install their packages into their
+own individual prefixes (like NixOS or Guix).
+---
+ meson_options.txt      | 1 +
+ plugins/gsd.service.in | 2 +-
+ plugins/meson.build    | 6 ++++++
+ 3 files changed, 8 insertions(+), 1 deletion(-)
+
+diff --git a/meson_options.txt b/meson_options.txt
+index 3e04cf64f..21e003c61 100644
+--- a/meson_options.txt
++++ b/meson_options.txt
+@@ -1,4 +1,5 @@
+ option('udev_dir', type: 'string', value: '', description: 'Absolute path of the udev base directory')
++option('gnome_session_ctl_path', type: 'string', value: '', description: 'Absolute path to the gnome-session-ctl binary')
+ option('systemd', type: 'boolean', value: true, description: 'Enable systemd integration')
+ 
+ option('alsa', type: 'boolean', value: true, description: 'build with ALSA support (not optional on Linux platforms)')
+diff --git a/plugins/gsd.service.in b/plugins/gsd.service.in
+index 79b5f5536..bfbde6d05 100644
+--- a/plugins/gsd.service.in
++++ b/plugins/gsd.service.in
+@@ -23,4 +23,4 @@ BusName=@plugin_dbus_name@
+ TimeoutStopSec=5
+ # We cannot use OnFailure as e.g. dependency failures are normal
+ # https://github.com/systemd/systemd/issues/12352
+-ExecStopPost=@libexecdir@/gnome-session-ctl --exec-stop-check
++ExecStopPost=@gnome_session_ctl@ --exec-stop-check
+diff --git a/plugins/meson.build b/plugins/meson.build
+index 83e018854..266a0f093 100644
+--- a/plugins/meson.build
++++ b/plugins/meson.build
+@@ -20,6 +20,11 @@ all_plugins = [
+ 
+ disabled_plugins = []
+ 
++gnome_session_ctl = get_option('gnome_session_ctl_path')
++if gnome_session_ctl == ''
++  gnome_session_ctl = join_paths(gsd_libexecdir, 'gnome-session-ctl')
++endif
++
+ if not enable_smartcard
+     disabled_plugins += ['smartcard']
+ endif
+@@ -125,6 +130,7 @@ foreach plugin: all_plugins
+         unit_conf.set('plugin_name', plugin_name)
+         unit_conf.set('description', plugin_description)
+         unit_conf.set('libexecdir', gsd_libexecdir)
++        unit_conf.set('gnome_session_ctl', gnome_session_ctl)
+         unit_conf.set('plugin_dbus_name', plugin_dbus_name)
+         unit_conf.set('plugin_restart', plugin_restart_rule.get(plugin_name, 'on-failure'))
diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/fix-paths.patch b/pkgs/by-name/gn/gnome-settings-daemon48/fix-paths.patch
new file mode 100644
index 000000000000..2229302cab7c
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/fix-paths.patch
@@ -0,0 +1,15 @@
+--- a/plugins/datetime/tz.h
++++ b/plugins/datetime/tz.h
+@@ -27,11 +27,7 @@
+ 
+ #include <glib.h>
+ 
+-#ifndef __sun
+-#  define TZ_DATA_FILE "/usr/share/zoneinfo/zone.tab"
+-#else
+-#  define TZ_DATA_FILE "/usr/share/lib/zoneinfo/tab/zone_sun.tab"
+-#endif
++#define TZ_DATA_FILE "@tzdata@/share/zoneinfo/zone.tab"
+ 
+ typedef struct _TzDB TzDB;
+ typedef struct _TzLocation TzLocation;
diff --git a/pkgs/by-name/gn/gnome-settings-daemon48/package.nix b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
new file mode 100644
index 000000000000..02c1d8ee6940
--- /dev/null
+++ b/pkgs/by-name/gn/gnome-settings-daemon48/package.nix
@@ -0,0 +1,136 @@
+{
+  stdenv,
+  lib,
+  replaceVars,
+  buildPackages,
+  fetchurl,
+  meson,
+  ninja,
+  pkg-config,
+  perl,
+  gettext,
+  gtk3,
+  glib,
+  libnotify,
+  libgnomekbd,
+  libpulseaudio,
+  alsa-lib,
+  libcanberra-gtk3,
+  upower,
+  colord,
+  libgweather,
+  polkit,
+  gsettings-desktop-schemas,
+  geoclue2,
+  systemd,
+  libgudev,
+  libwacom,
+  libxslt,
+  libxml2,
+  modemmanager,
+  networkmanager,
+  gnome-desktop,
+  geocode-glib_2,
+  docbook_xsl,
+  wrapGAppsHook3,
+  python3,
+  tzdata,
+  gcr_4,
+  gnome-session-ctl,
+  udevCheckHook,
+  withSystemd ? lib.meta.availableOn stdenv.hostPlatform systemd,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "gnome-settings-daemon";
+  version = "48.1";
+
+  src = fetchurl {
+    url = "mirror://gnome/sources/gnome-settings-daemon/${lib.versions.major finalAttrs.version}/gnome-settings-daemon-${finalAttrs.version}.tar.xz";
+    hash = "sha256-OGCi6iFNy8tmAK56HjNYpTiSFQh7w+SkfO4/h7ruBi4=";
+  };
+
+  patches = [
+    # https://gitlab.gnome.org/GNOME/gnome-settings-daemon/-/merge_requests/202
+    ./add-gnome-session-ctl-option.patch
+
+    (replaceVars ./fix-paths.patch {
+      inherit tzdata;
+    })
+  ];
+
+  depsBuildBuild = [
+    buildPackages.stdenv.cc
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+    perl
+    gettext
+    glib
+    libxml2
+    libxslt
+    docbook_xsl
+    wrapGAppsHook3
+    python3
+    udevCheckHook
+  ];
+
+  buildInputs = [
+    gtk3
+    glib
+    gsettings-desktop-schemas
+    modemmanager
+    networkmanager
+    libnotify
+    libgnomekbd # for org.gnome.libgnomekbd.keyboard schema
+    gnome-desktop
+    libpulseaudio
+    alsa-lib
+    libcanberra-gtk3
+    upower
+    colord
+    libgweather
+    polkit
+    geocode-glib_2
+    geoclue2
+    libgudev
+    libwacom
+    gcr_4
+  ]
+  ++ lib.optionals withSystemd [
+    systemd
+  ];
+
+  mesonFlags = [
+    "-Dudev_dir=${placeholder "out"}/lib/udev"
+    (lib.mesonBool "systemd" withSystemd)
+  ]
+  ++ lib.optionals withSystemd [
+    "-Dgnome_session_ctl_path=${gnome-session-ctl}/libexec/gnome-session-ctl"
+  ];
+
+  # Default for release buildtype but passed manually because
+  # we're using plain
+  env.NIX_CFLAGS_COMPILE = "-DG_DISABLE_CAST_CHECKS";
+
+  postPatch = ''
+    for f in plugins/power/gsd-power-constants-update.pl; do
+      chmod +x $f
+      patchShebangs $f
+    done
+  '';
+
+  doInstallCheck = true;
+
+  meta = {
+    description = "GNOME Settings Daemon";
+    homepage = "https://gitlab.gnome.org/GNOME/gnome-settings-daemon/";
+    license = lib.licenses.gpl2Plus;
+    teams = [ lib.teams.pantheon ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/pantheon/default.nix b/pkgs/desktops/pantheon/default.nix
index ce88d24e09d1..aa243007a710 100644
--- a/pkgs/desktops/pantheon/default.nix
+++ b/pkgs/desktops/pantheon/default.nix
@@ -47,8 +47,8 @@ lib.makeScope pkgs.newScope (
 
     mutter = pkgs.mutter48;
 
-    # Using 43 to match Mutter used in Pantheon
-    gnome-settings-daemon = pkgs.gnome-settings-daemon46;
+    # Using 48 to match Mutter used in Pantheon
+    gnome-settings-daemon = pkgs.gnome-settings-daemon48;
 
     elementary-gsettings-schemas = callPackage ./desktop/elementary-gsettings-schemas { };
 
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 1f1ae3d2d466..7189c4978b2e 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -778,6 +778,7 @@ mapAliases {
   gnome-passwordsafe = throw "'gnome-passwordsafe' has been renamed to/replaced by 'gnome-secrets'"; # Converted to throw 2025-10-27
   gnome-recipes = throw "'gnome-recipes' has been removed due to lack of upstream maintenance and dependency on insecure libraries"; # Added 2025-09-06
   gnome-resources = throw "'gnome-resources' has been renamed to/replaced by 'resources'"; # Converted to throw 2025-10-27
+  gnome-settings-daemon46 = throw "'gnome-settings-daemon46' has been removed, no longer used by Pantheon"; # Added 2026-01-24
   gns3Packages = throw "'gns3Packages' has been removed. Use 'gns3-gui' and 'gns3-server' instead."; # Added 2026-01-18
   gnu-cobol = throw "'gnu-cobol' has been renamed to/replaced by 'gnucobol'"; # Converted to throw 2025-10-27
   gnubik = throw "'gnubik' has been removed due to lack of maintenance upstream and its dependency on GTK 2"; # Added 2025-09-16
