From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] cinnamon: Renamed from cinnamon-common
Date: Wed, 06 Aug 2025 15:58:14 +0000
Message-ID: <431487.patch.2c551ea2d350@nixpkgs.nixlore.dev>
In-Reply-To: <431487@nixpkgs.nixlore.dev>
References: <431487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431487/commits/2c551ea2d35051b0e4f166b8a7fa659b01205c6c
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the upstream project name.
---
 .../x11/desktop-managers/cinnamon.nix         |  10 +-
 pkgs/by-name/ar/arc-theme/package.nix         |   4 +-
 pkgs/by-name/ci/cinnamon-common/libdir.patch  |  25 --
 pkgs/by-name/ci/cinnamon-common/package.nix   | 226 ------------------
 .../use-sane-install-dir.patch                |  33 ---
 pkgs/by-name/ci/cinnamon-desktop/package.nix  |   2 +-
 .../cinnamon-gsettings-overrides/package.nix  |   4 +-
 .../ci/cinnamon-screensaver/package.nix       |   4 +-
 pkgs/by-name/ci/cinnamon/libdir.patch         |  25 ++
 pkgs/by-name/ci/cinnamon/package.nix          | 225 +++++++++++++++++
 .../ci/cinnamon/use-sane-install-dir.patch    |  33 +++
 pkgs/top-level/aliases.nix                    |   2 +-
 12 files changed, 296 insertions(+), 297 deletions(-)
 delete mode 100644 pkgs/by-name/ci/cinnamon-common/libdir.patch
 delete mode 100644 pkgs/by-name/ci/cinnamon-common/package.nix
 delete mode 100644 pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch
 create mode 100644 pkgs/by-name/ci/cinnamon/libdir.patch
 create mode 100644 pkgs/by-name/ci/cinnamon/package.nix
 create mode 100644 pkgs/by-name/ci/cinnamon/use-sane-install-dir.patch

diff --git a/nixos/modules/services/x11/desktop-managers/cinnamon.nix b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
index ef8e2000e21c..ddb9b00c3e49 100644
--- a/nixos/modules/services/x11/desktop-managers/cinnamon.nix
+++ b/nixos/modules/services/x11/desktop-managers/cinnamon.nix
@@ -66,7 +66,7 @@ in
 
   config = mkMerge [
     (mkIf cfg.enable {
-      services.displayManager.sessionPackages = [ pkgs.cinnamon-common ];
+      services.displayManager.sessionPackages = [ pkgs.cinnamon ];
 
       services.xserver.displayManager.lightdm.greeters.slick = {
         enable = mkDefault true;
@@ -114,7 +114,7 @@ in
       services.accounts-daemon.enable = true;
       services.system-config-printer.enable = (mkIf config.services.printing.enable (mkDefault true));
       services.dbus.packages = with pkgs; [
-        cinnamon-common
+        cinnamon
         cinnamon-screensaver
         nemo-with-extensions
         xapp
@@ -166,7 +166,7 @@ in
             desktop-file-utils
 
             # common-files
-            cinnamon-common
+            cinnamon
             cinnamon-session
             cinnamon-desktop
             cinnamon-menus
@@ -177,7 +177,7 @@ in
 
             # session requirements
             cinnamon-screensaver
-            # cinnamon-killer-daemon: provided by cinnamon-common
+            # cinnamon-killer-daemon: provided by cinnamon
             networkmanagerapplet # session requirement - also nm-applet not needed
 
             # packages
@@ -225,7 +225,7 @@ in
 
       services.orca.enable = mkDefault (notExcluded pkgs.orca);
 
-      xdg.portal.configPackages = mkDefault [ pkgs.cinnamon-common ];
+      xdg.portal.configPackages = mkDefault [ pkgs.cinnamon ];
 
       # Override GSettings schemas
       environment.sessionVariables.NIX_GSETTINGS_OVERRIDES_DIR = "${nixos-gsettings-overrides}/share/gsettings-schemas/nixos-gsettings-overrides/glib-2.0/schemas";
diff --git a/pkgs/by-name/ar/arc-theme/package.nix b/pkgs/by-name/ar/arc-theme/package.nix
index 8f6e90986c6f..d92f85e0c870 100644
--- a/pkgs/by-name/ar/arc-theme/package.nix
+++ b/pkgs/by-name/ar/arc-theme/package.nix
@@ -10,7 +10,7 @@
   gnome-themes-extra,
   gtk-engine-murrine,
   inkscape,
-  cinnamon-common,
+  cinnamon,
   makeFontsConf,
   python3,
 }:
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
   mesonFlags = [
     # "-Dthemes=cinnamon,gnome-shell,gtk2,gtk3,plank,xfwm,metacity"
     # "-Dvariants=light,darker,dark,lighter"
-    "-Dcinnamon_version=${cinnamon-common.version}"
+    "-Dcinnamon_version=${cinnamon.version}"
     "-Dgnome_shell_version=${gnome-shell.version}"
     # You will need to patch gdm to make use of this.
     "-Dgnome_shell_gresource=true"
diff --git a/pkgs/by-name/ci/cinnamon-common/libdir.patch b/pkgs/by-name/ci/cinnamon-common/libdir.patch
deleted file mode 100644
index 7783d0b3ad12..000000000000
--- a/pkgs/by-name/ci/cinnamon-common/libdir.patch
+++ /dev/null
@@ -1,25 +0,0 @@
-From 1c99ff9b042d77d97a0841c78fceb7cfbf41aa8b Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sun, 28 Feb 2021 05:58:09 +0100
-Subject: [PATCH] libdir patch
-
----
- meson.build | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/meson.build b/meson.build
-index 3c1e9a4f..a77d9b3c 100644
---- a/meson.build
-+++ b/meson.build
-@@ -14,7 +14,7 @@ includedir = get_option('includedir')
- libexecdir = get_option('libexecdir')
- desktopdir = join_paths(datadir, 'applications')
- schemadir = join_paths(datadir, 'glib-2.0', 'schemas')
--pkglibdir = join_paths(libdir, meson.project_name().to_lower())
-+pkglibdir = libdir
- servicedir = join_paths(datadir, 'dbus-1', 'services')
- pkgdatadir = join_paths(datadir, meson.project_name().to_lower())
- po_dir = join_paths(meson.source_root(), 'po')
--- 
-2.30.0
-
diff --git a/pkgs/by-name/ci/cinnamon-common/package.nix b/pkgs/by-name/ci/cinnamon-common/package.nix
deleted file mode 100644
index 3a9f33995283..000000000000
--- a/pkgs/by-name/ci/cinnamon-common/package.nix
+++ /dev/null
@@ -1,226 +0,0 @@
-{
-  atk,
-  cacert,
-  dbus,
-  cinnamon-control-center,
-  cinnamon-desktop,
-  cinnamon-menus,
-  cinnamon-session,
-  cinnamon-translations,
-  cjs,
-  evolution-data-server,
-  fetchFromGitHub,
-  gcr,
-  gdk-pixbuf,
-  gettext,
-  libgnomekbd,
-  glib,
-  gobject-introspection,
-  gsound,
-  gtk3,
-  intltool,
-  json-glib,
-  libsecret,
-  libstartup_notification,
-  libXtst,
-  libXdamage,
-  libgbm,
-  muffin,
-  networkmanager,
-  pkg-config,
-  polkit,
-  lib,
-  stdenv,
-  wrapGAppsHook3,
-  libxml2,
-  gtk-doc,
-  caribou,
-  python3,
-  keybinder3,
-  cairo,
-  xapp,
-  upower,
-  nemo,
-  libnotify,
-  accountsservice,
-  gnome-online-accounts,
-  glib-networking,
-  pciutils,
-  timezonemap,
-  libnma,
-  meson,
-  ninja,
-  gst_all_1,
-  perl,
-}:
-
-let
-  pythonEnv = python3.withPackages (
-    pp: with pp; [
-      dbus-python
-      setproctitle
-      pygobject3
-      pycairo
-      python-xapp
-      pillow
-      pyinotify # for looking-glass
-      pytz
-      tinycss2
-      python-pam
-      pexpect
-      distro
-      requests
-    ]
-  );
-in
-# TODO (after 25.05 branch-off): Rename to pkgs.cinnamon
-stdenv.mkDerivation rec {
-  pname = "cinnamon-common";
-  version = "6.4.10";
-
-  src = fetchFromGitHub {
-    owner = "linuxmint";
-    repo = "cinnamon";
-    rev = version;
-    hash = "sha256-8yg39x5rWxJ2IcDFO4AjqrctPSjqdUSfmrKbjT3Yx+0=";
-  };
-
-  patches = [
-    ./use-sane-install-dir.patch
-    ./libdir.patch
-  ];
-
-  buildInputs = [
-    atk
-    cacert
-    cinnamon-control-center
-    cinnamon-desktop
-    cinnamon-menus
-    cjs
-    dbus
-    evolution-data-server # for calendar-server
-    gcr
-    gdk-pixbuf
-    glib
-    gsound
-    gtk3
-    json-glib
-    libsecret
-    libstartup_notification
-    libXtst
-    libXdamage
-    libgbm
-    muffin
-    networkmanager
-    polkit
-    pythonEnv
-    libxml2
-    libgnomekbd
-    gst_all_1.gstreamer
-
-    # bindings
-    cairo
-    caribou
-    keybinder3
-    upower
-    xapp
-    timezonemap
-    nemo
-    libnotify
-    accountsservice
-    libnma
-
-    # gsi bindings
-    gnome-online-accounts
-    glib-networking # for goa
-  ];
-
-  nativeBuildInputs = [
-    gobject-introspection
-    meson
-    ninja
-    wrapGAppsHook3
-    intltool
-    gtk-doc
-    perl
-    python3.pkgs.libsass # for pysassc
-    python3.pkgs.wrapPython
-    pkg-config
-  ];
-
-  postPatch = ''
-    find . -type f -exec sed -i \
-      -e s,/usr/share/cinnamon,$out/share/cinnamon,g \
-      -e s,/usr/share/locale,/run/current-system/sw/share/locale,g \
-      {} +
-
-    # All optional and may introduce circular dependency.
-    find ./files/usr/share/cinnamon/applets -type f -exec sed -i \
-      -e '/^#/!s,/usr/bin,/run/current-system/sw/bin,g' \
-      {} +
-
-    pushd ./files/usr/share/cinnamon/cinnamon-settings
-      substituteInPlace ./bin/capi.py                     --replace-fail '"/usr/lib"' '"${cinnamon-control-center}/lib"'
-      substituteInPlace ./bin/SettingsWidgets.py          --replace-fail "/usr/share/sounds" "/run/current-system/sw/share/sounds"
-      substituteInPlace ./bin/Spices.py                   --replace-fail "subprocess.run(['/usr/bin/" "subprocess.run(['" \
-                                                          --replace-fail 'subprocess.run(["/usr/bin/' 'subprocess.run(["' \
-                                                          --replace-fail "msgfmt" "${gettext}/bin/msgfmt"
-      substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${pciutils}/bin/lspci"
-      substituteInPlace ./modules/cs_keyboard.py          --replace-fail "/usr/bin/cinnamon-dbus-command" "$out/bin/cinnamon-dbus-command"
-      substituteInPlace ./modules/cs_themes.py            --replace-fail "$out/share/cinnamon/styles.d" "/run/current-system/sw/share/cinnamon/styles.d"
-      substituteInPlace ./modules/cs_user.py              --replace-fail "/usr/bin/passwd" "/run/wrappers/bin/passwd"
-    popd
-
-    # In preFixup we make these executable.
-    substituteInPlace ./files/usr/share/cinnamon/applets/printers@cinnamon.org/applet.js \
-      --replace-fail "Util.spawn_async(['python3'," "Util.spawn_async(["
-
-    substituteInPlace ./files/usr/bin/cinnamon-session-{cinnamon,cinnamon2d} \
-      --replace-fail "exec cinnamon-session" "exec ${cinnamon-session}/bin/cinnamon-session"
-
-    patchShebangs src/data-to-c.pl data/theme/parse-sass.sh
-  '';
-
-  postInstall = ''
-    # Use locales from cinnamon-translations.
-    ln -s ${cinnamon-translations}/share/locale $out/share/locale
-  '';
-
-  preFixup = ''
-    # https://github.com/NixOS/nixpkgs/issues/101881
-    gappsWrapperArgs+=(
-      --prefix XDG_DATA_DIRS : "${caribou}/share"
-    )
-
-    buildPythonPath "$out ${python3.pkgs.python-xapp}"
-
-    # https://github.com/NixOS/nixpkgs/issues/200397
-    patchPythonScript $out/bin/cinnamon-spice-updater
-
-    # https://github.com/NixOS/nixpkgs/issues/129946
-    patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
-
-    # Called as `pkexec cinnamon-settings-users.py`.
-    wrapGApp $out/share/cinnamon/cinnamon-settings-users/cinnamon-settings-users.py
-
-    # postPatch touches both but we mainly want to wrap cancel-print-dialog.
-    chmod +x $out/share/cinnamon/applets/printers@cinnamon.org/{cancel-print-dialog,lpstat-a}.py
-    wrapGApp $out/share/cinnamon/applets/printers@cinnamon.org/cancel-print-dialog.py
-  '';
-
-  passthru = {
-    providedSessions = [
-      "cinnamon"
-      "cinnamon2d"
-      "cinnamon-wayland"
-    ];
-  };
-
-  meta = with lib; {
-    homepage = "https://github.com/linuxmint/cinnamon";
-    description = "Cinnamon desktop environment";
-    license = [ licenses.gpl2 ];
-    platforms = platforms.linux;
-    teams = [ teams.cinnamon ];
-  };
-}
diff --git a/pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch b/pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch
deleted file mode 100644
index 8cb6949cb2d3..000000000000
--- a/pkgs/by-name/ci/cinnamon-common/use-sane-install-dir.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From f7e802959d7a5c217ed574cab30404fc769f174d Mon Sep 17 00:00:00 2001
-From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
-Date: Sat, 6 Feb 2021 14:26:26 +0100
-Subject: [PATCH] use sane install dir
-
----
- meson.build | 10 ++++++++--
- 1 file changed, 8 insertions(+), 2 deletions(-)
-
-diff --git a/meson.build b/meson.build
-index bd803f20..3c1e9a4f 100644
---- a/meson.build
-+++ b/meson.build
-@@ -127,8 +127,14 @@ configure_file(
- )
- 
- install_subdir(
--    'files',
--    install_dir: '/',
-+    'files/usr',
-+    install_dir: get_option('prefix'),
-+    strip_directory: true,
-+)
-+
-+install_subdir(
-+    'files/etc',
-+    install_dir: join_paths(get_option('prefix'), 'etc'),
-     strip_directory: true,
- )
- 
--- 
-2.30.0
-
diff --git a/pkgs/by-name/ci/cinnamon-desktop/package.nix b/pkgs/by-name/ci/cinnamon-desktop/package.nix
index a58b09a422d3..ece170d57a4c 100644
--- a/pkgs/by-name/ci/cinnamon-desktop/package.nix
+++ b/pkgs/by-name/ci/cinnamon-desktop/package.nix
@@ -64,7 +64,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     chmod +x install-scripts/meson_install_schemas.py # patchShebangs requires executable file
     patchShebangs install-scripts/meson_install_schemas.py
-    sed "s|/usr/share|/run/current-system/sw/share|g" -i ./schemas/* # NOTE: unless this causes a circular dependency, we could link it to cinnamon-common/share/cinnamon
+    sed "s|/usr/share|/run/current-system/sw/share|g" -i ./schemas/* # NOTE: unless this causes a circular dependency, we could link it to cinnamon/share/cinnamon
   '';
 
   meta = with lib; {
diff --git a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
index e2984b5e00a3..ecbe130d8f5f 100644
--- a/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
+++ b/pkgs/by-name/ci/cinnamon-gsettings-overrides/package.nix
@@ -15,7 +15,7 @@
   cinnamon-desktop,
   cinnamon-session,
   cinnamon-settings-daemon,
-  cinnamon-common,
+  cinnamon,
   bulky,
 }:
 
@@ -35,7 +35,7 @@ let
     cinnamon-desktop
     cinnamon-session
     cinnamon-settings-daemon
-    cinnamon-common
+    cinnamon
     gnome-terminal
     gsettings-desktop-schemas
     gtk3
diff --git a/pkgs/by-name/ci/cinnamon-screensaver/package.nix b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
index 77e434714b65..14fc59669d4a 100644
--- a/pkgs/by-name/ci/cinnamon-screensaver/package.nix
+++ b/pkgs/by-name/ci/cinnamon-screensaver/package.nix
@@ -9,7 +9,7 @@
   dbus,
   gettext,
   cinnamon-desktop,
-  cinnamon-common,
+  cinnamon,
   intltool,
   libxslt,
   gtk3,
@@ -80,7 +80,7 @@ stdenv.mkDerivation rec {
     pam
     cairo
     cinnamon-desktop
-    cinnamon-common
+    cinnamon
     libgnomekbd
     caribou
   ];
diff --git a/pkgs/by-name/ci/cinnamon/libdir.patch b/pkgs/by-name/ci/cinnamon/libdir.patch
new file mode 100644
index 000000000000..7783d0b3ad12
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon/libdir.patch
@@ -0,0 +1,25 @@
+From 1c99ff9b042d77d97a0841c78fceb7cfbf41aa8b Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Sun, 28 Feb 2021 05:58:09 +0100
+Subject: [PATCH] libdir patch
+
+---
+ meson.build | 2 +-
+ 1 file changed, 1 insertion(+), 1 deletion(-)
+
+diff --git a/meson.build b/meson.build
+index 3c1e9a4f..a77d9b3c 100644
+--- a/meson.build
++++ b/meson.build
+@@ -14,7 +14,7 @@ includedir = get_option('includedir')
+ libexecdir = get_option('libexecdir')
+ desktopdir = join_paths(datadir, 'applications')
+ schemadir = join_paths(datadir, 'glib-2.0', 'schemas')
+-pkglibdir = join_paths(libdir, meson.project_name().to_lower())
++pkglibdir = libdir
+ servicedir = join_paths(datadir, 'dbus-1', 'services')
+ pkgdatadir = join_paths(datadir, meson.project_name().to_lower())
+ po_dir = join_paths(meson.source_root(), 'po')
+-- 
+2.30.0
+
diff --git a/pkgs/by-name/ci/cinnamon/package.nix b/pkgs/by-name/ci/cinnamon/package.nix
new file mode 100644
index 000000000000..5d47b88cc244
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon/package.nix
@@ -0,0 +1,225 @@
+{
+  atk,
+  cacert,
+  dbus,
+  cinnamon-control-center,
+  cinnamon-desktop,
+  cinnamon-menus,
+  cinnamon-session,
+  cinnamon-translations,
+  cjs,
+  evolution-data-server,
+  fetchFromGitHub,
+  gcr,
+  gdk-pixbuf,
+  gettext,
+  libgnomekbd,
+  glib,
+  gobject-introspection,
+  gsound,
+  gtk3,
+  intltool,
+  json-glib,
+  libsecret,
+  libstartup_notification,
+  libXtst,
+  libXdamage,
+  libgbm,
+  muffin,
+  networkmanager,
+  pkg-config,
+  polkit,
+  lib,
+  stdenv,
+  wrapGAppsHook3,
+  libxml2,
+  gtk-doc,
+  caribou,
+  python3,
+  keybinder3,
+  cairo,
+  xapp,
+  upower,
+  nemo,
+  libnotify,
+  accountsservice,
+  gnome-online-accounts,
+  glib-networking,
+  pciutils,
+  timezonemap,
+  libnma,
+  meson,
+  ninja,
+  gst_all_1,
+  perl,
+}:
+
+let
+  pythonEnv = python3.withPackages (
+    pp: with pp; [
+      dbus-python
+      setproctitle
+      pygobject3
+      pycairo
+      python-xapp
+      pillow
+      pyinotify # for looking-glass
+      pytz
+      tinycss2
+      python-pam
+      pexpect
+      distro
+      requests
+    ]
+  );
+in
+stdenv.mkDerivation rec {
+  pname = "cinnamon";
+  version = "6.4.10";
+
+  src = fetchFromGitHub {
+    owner = "linuxmint";
+    repo = "cinnamon";
+    rev = version;
+    hash = "sha256-8yg39x5rWxJ2IcDFO4AjqrctPSjqdUSfmrKbjT3Yx+0=";
+  };
+
+  patches = [
+    ./use-sane-install-dir.patch
+    ./libdir.patch
+  ];
+
+  buildInputs = [
+    atk
+    cacert
+    cinnamon-control-center
+    cinnamon-desktop
+    cinnamon-menus
+    cjs
+    dbus
+    evolution-data-server # for calendar-server
+    gcr
+    gdk-pixbuf
+    glib
+    gsound
+    gtk3
+    json-glib
+    libsecret
+    libstartup_notification
+    libXtst
+    libXdamage
+    libgbm
+    muffin
+    networkmanager
+    polkit
+    pythonEnv
+    libxml2
+    libgnomekbd
+    gst_all_1.gstreamer
+
+    # bindings
+    cairo
+    caribou
+    keybinder3
+    upower
+    xapp
+    timezonemap
+    nemo
+    libnotify
+    accountsservice
+    libnma
+
+    # gsi bindings
+    gnome-online-accounts
+    glib-networking # for goa
+  ];
+
+  nativeBuildInputs = [
+    gobject-introspection
+    meson
+    ninja
+    wrapGAppsHook3
+    intltool
+    gtk-doc
+    perl
+    python3.pkgs.libsass # for pysassc
+    python3.pkgs.wrapPython
+    pkg-config
+  ];
+
+  postPatch = ''
+    find . -type f -exec sed -i \
+      -e s,/usr/share/cinnamon,$out/share/cinnamon,g \
+      -e s,/usr/share/locale,/run/current-system/sw/share/locale,g \
+      {} +
+
+    # All optional and may introduce circular dependency.
+    find ./files/usr/share/cinnamon/applets -type f -exec sed -i \
+      -e '/^#/!s,/usr/bin,/run/current-system/sw/bin,g' \
+      {} +
+
+    pushd ./files/usr/share/cinnamon/cinnamon-settings
+      substituteInPlace ./bin/capi.py                     --replace-fail '"/usr/lib"' '"${cinnamon-control-center}/lib"'
+      substituteInPlace ./bin/SettingsWidgets.py          --replace-fail "/usr/share/sounds" "/run/current-system/sw/share/sounds"
+      substituteInPlace ./bin/Spices.py                   --replace-fail "subprocess.run(['/usr/bin/" "subprocess.run(['" \
+                                                          --replace-fail 'subprocess.run(["/usr/bin/' 'subprocess.run(["' \
+                                                          --replace-fail "msgfmt" "${gettext}/bin/msgfmt"
+      substituteInPlace ./modules/cs_info.py              --replace-fail "lspci" "${pciutils}/bin/lspci"
+      substituteInPlace ./modules/cs_keyboard.py          --replace-fail "/usr/bin/cinnamon-dbus-command" "$out/bin/cinnamon-dbus-command"
+      substituteInPlace ./modules/cs_themes.py            --replace-fail "$out/share/cinnamon/styles.d" "/run/current-system/sw/share/cinnamon/styles.d"
+      substituteInPlace ./modules/cs_user.py              --replace-fail "/usr/bin/passwd" "/run/wrappers/bin/passwd"
+    popd
+
+    # In preFixup we make these executable.
+    substituteInPlace ./files/usr/share/cinnamon/applets/printers@cinnamon.org/applet.js \
+      --replace-fail "Util.spawn_async(['python3'," "Util.spawn_async(["
+
+    substituteInPlace ./files/usr/bin/cinnamon-session-{cinnamon,cinnamon2d} \
+      --replace-fail "exec cinnamon-session" "exec ${cinnamon-session}/bin/cinnamon-session"
+
+    patchShebangs src/data-to-c.pl data/theme/parse-sass.sh
+  '';
+
+  postInstall = ''
+    # Use locales from cinnamon-translations.
+    ln -s ${cinnamon-translations}/share/locale $out/share/locale
+  '';
+
+  preFixup = ''
+    # https://github.com/NixOS/nixpkgs/issues/101881
+    gappsWrapperArgs+=(
+      --prefix XDG_DATA_DIRS : "${caribou}/share"
+    )
+
+    buildPythonPath "$out ${python3.pkgs.python-xapp}"
+
+    # https://github.com/NixOS/nixpkgs/issues/200397
+    patchPythonScript $out/bin/cinnamon-spice-updater
+
+    # https://github.com/NixOS/nixpkgs/issues/129946
+    patchPythonScript $out/share/cinnamon/cinnamon-desktop-editor/cinnamon-desktop-editor.py
+
+    # Called as `pkexec cinnamon-settings-users.py`.
+    wrapGApp $out/share/cinnamon/cinnamon-settings-users/cinnamon-settings-users.py
+
+    # postPatch touches both but we mainly want to wrap cancel-print-dialog.
+    chmod +x $out/share/cinnamon/applets/printers@cinnamon.org/{cancel-print-dialog,lpstat-a}.py
+    wrapGApp $out/share/cinnamon/applets/printers@cinnamon.org/cancel-print-dialog.py
+  '';
+
+  passthru = {
+    providedSessions = [
+      "cinnamon"
+      "cinnamon2d"
+      "cinnamon-wayland"
+    ];
+  };
+
+  meta = with lib; {
+    homepage = "https://github.com/linuxmint/cinnamon";
+    description = "Cinnamon desktop environment";
+    license = [ licenses.gpl2 ];
+    platforms = platforms.linux;
+    teams = [ teams.cinnamon ];
+  };
+}
diff --git a/pkgs/by-name/ci/cinnamon/use-sane-install-dir.patch b/pkgs/by-name/ci/cinnamon/use-sane-install-dir.patch
new file mode 100644
index 000000000000..8cb6949cb2d3
--- /dev/null
+++ b/pkgs/by-name/ci/cinnamon/use-sane-install-dir.patch
@@ -0,0 +1,33 @@
+From f7e802959d7a5c217ed574cab30404fc769f174d Mon Sep 17 00:00:00 2001
+From: =?UTF-8?q?Maciej=20Kr=C3=BCger?= <mkg20001@gmail.com>
+Date: Sat, 6 Feb 2021 14:26:26 +0100
+Subject: [PATCH] use sane install dir
+
+---
+ meson.build | 10 ++++++++--
+ 1 file changed, 8 insertions(+), 2 deletions(-)
+
+diff --git a/meson.build b/meson.build
+index bd803f20..3c1e9a4f 100644
+--- a/meson.build
++++ b/meson.build
+@@ -127,8 +127,14 @@ configure_file(
+ )
+ 
+ install_subdir(
+-    'files',
+-    install_dir: '/',
++    'files/usr',
++    install_dir: get_option('prefix'),
++    strip_directory: true,
++)
++
++install_subdir(
++    'files/etc',
++    install_dir: join_paths(get_option('prefix'), 'etc'),
+     strip_directory: true,
+ )
+ 
+-- 
+2.30.0
+
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9d4edfce56d6..8590df37049c 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -443,7 +443,7 @@ mapAliases {
   CHOWTapeModel = chow-tape-model; # Added 2024-06-12
   chromatic = throw "chromatic has been removed due to being unmaintained and failing to build"; # Added 2025-04-18
   chrome-gnome-shell = gnome-browser-connector; # Added 2022-07-27
-  cinnamon = throw "The cinnamon scope has been removed and all packages have been moved to the top-level"; # Added 2024-11-25
+  cinnamon-common = cinnamon; # Added 2025-08-06
   citra = throw "citra has been removed from nixpkgs, as it has been taken down upstream"; # added 2024-03-04
   citra-nightly = throw "citra-nightly has been removed from nixpkgs, as it has been taken down upstream"; # added 2024-03-04
   citra-canary = throw "citra-canary has been removed from nixpkgs, as it has been taken down upstream"; # added 2024-03-04
