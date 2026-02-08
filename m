From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/52] mate.mate-control-center: move to top-level
Date: Sun, 08 Feb 2026 21:25:01 +0000
Message-ID: <488488.patch.2389011e0405@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/2389011e0405b3bbe81f92c4e152d02e11a1d74c
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-control-center/package.nix        | 116 ++++++++++++++++++
 pkgs/desktops/mate/default.nix                |   2 +-
 .../mate/mate-control-center/default.nix      | 116 ------------------
 3 files changed, 117 insertions(+), 117 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-control-center/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-control-center/default.nix

diff --git a/pkgs/by-name/ma/mate-control-center/package.nix b/pkgs/by-name/ma/mate-control-center/package.nix
new file mode 100644
index 000000000000..63374a83fe80
--- /dev/null
+++ b/pkgs/by-name/ma/mate-control-center/package.nix
@@ -0,0 +1,116 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  pkg-config,
+  gettext,
+  itstool,
+  libxml2,
+  accountsservice,
+  caja,
+  dbus-glib,
+  libxklavier,
+  libcanberra-gtk3,
+  libgtop,
+  libmatekbd,
+  librsvg,
+  libayatana-appindicator,
+  glib,
+  desktop-file-utils,
+  dconf,
+  gtk3,
+  polkit,
+  marco,
+  mate-common,
+  mate-desktop,
+  mate-menus,
+  mate-panel,
+  mate-settings-daemon,
+  udisks,
+  systemd,
+  hicolor-icon-theme,
+  wrapGAppsHook3,
+  yelp-tools,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-control-center";
+  version = "1.28.1";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "mate-control-center";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rsEu3Ig6GxqPOvAFOXhkEoXM+etyjWpQWHGOsA+myJs=";
+  };
+
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    pkg-config
+    gettext
+    itstool
+    desktop-file-utils
+    mate-common # mate-common.m4 macros
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    accountsservice
+    libxml2
+    dbus-glib
+    libxklavier
+    libcanberra-gtk3
+    libgtop
+    libmatekbd
+    librsvg
+    libayatana-appindicator
+    gtk3
+    dconf
+    polkit
+    hicolor-icon-theme
+    marco
+    mate-desktop
+    mate-menus
+    mate-panel # for org.mate.panel schema, see m-c-c#678
+    mate-settings-daemon
+    udisks
+    systemd
+  ];
+
+  postPatch = ''
+    substituteInPlace capplets/system-info/mate-system-info.c \
+      --replace-fail "/usr/bin/mate-about" "${mate-desktop}/bin/mate-about"
+  '';
+
+  configureFlags = [ "--disable-update-mimedb" ];
+
+  preFixup = ''
+    gappsWrapperArgs+=(
+      # WM keyboard shortcuts
+      --prefix XDG_DATA_DIRS : "${marco}/share"
+      # Desktop font, works only when passed after gtk3 schemas in the wrapper for some reason
+      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath caja}"
+    )
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-control-center";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Utilities to configure the MATE desktop";
+    homepage = "https://github.com/mate-desktop/mate-control-center";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index a0ac1919356d..1a128302a422 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-control-center = callPackage ./mate-control-center { };
       mate-desktop = callPackage ./mate-desktop { };
       mate-gsettings-overrides = callPackage ./mate-gsettings-overrides { };
       mate-icon-theme = callPackage ./mate-icon-theme { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-backgrounds = lib.warnOnInstantiate "‘mate.mate-backgrounds’ was moved to top-level. Please use ‘pkgs.mate-backgrounds’ directly" pkgs.mate-backgrounds; # Added on 2026-02-08
   mate-calc = lib.warnOnInstantiate "‘mate.mate-calc’ was moved to top-level. Please use ‘pkgs.mate-calc’ directly" pkgs.mate-calc; # Added on 2026-02-08
   mate-common = lib.warnOnInstantiate "‘mate.mate-common’ was moved to top-level. Please use ‘pkgs.mate-common’ directly" pkgs.mate-common; # Added on 2026-02-08
+  mate-control-center = lib.warnOnInstantiate "‘mate.mate-control-center’ was moved to top-level. Please use ‘pkgs.mate-control-center’ directly" pkgs.mate-control-center; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-control-center/default.nix b/pkgs/desktops/mate/mate-control-center/default.nix
deleted file mode 100644
index 63374a83fe80..000000000000
--- a/pkgs/desktops/mate/mate-control-center/default.nix
+++ /dev/null
@@ -1,116 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  pkg-config,
-  gettext,
-  itstool,
-  libxml2,
-  accountsservice,
-  caja,
-  dbus-glib,
-  libxklavier,
-  libcanberra-gtk3,
-  libgtop,
-  libmatekbd,
-  librsvg,
-  libayatana-appindicator,
-  glib,
-  desktop-file-utils,
-  dconf,
-  gtk3,
-  polkit,
-  marco,
-  mate-common,
-  mate-desktop,
-  mate-menus,
-  mate-panel,
-  mate-settings-daemon,
-  udisks,
-  systemd,
-  hicolor-icon-theme,
-  wrapGAppsHook3,
-  yelp-tools,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-control-center";
-  version = "1.28.1";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "mate-control-center";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rsEu3Ig6GxqPOvAFOXhkEoXM+etyjWpQWHGOsA+myJs=";
-  };
-
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    pkg-config
-    gettext
-    itstool
-    desktop-file-utils
-    mate-common # mate-common.m4 macros
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    accountsservice
-    libxml2
-    dbus-glib
-    libxklavier
-    libcanberra-gtk3
-    libgtop
-    libmatekbd
-    librsvg
-    libayatana-appindicator
-    gtk3
-    dconf
-    polkit
-    hicolor-icon-theme
-    marco
-    mate-desktop
-    mate-menus
-    mate-panel # for org.mate.panel schema, see m-c-c#678
-    mate-settings-daemon
-    udisks
-    systemd
-  ];
-
-  postPatch = ''
-    substituteInPlace capplets/system-info/mate-system-info.c \
-      --replace-fail "/usr/bin/mate-about" "${mate-desktop}/bin/mate-about"
-  '';
-
-  configureFlags = [ "--disable-update-mimedb" ];
-
-  preFixup = ''
-    gappsWrapperArgs+=(
-      # WM keyboard shortcuts
-      --prefix XDG_DATA_DIRS : "${marco}/share"
-      # Desktop font, works only when passed after gtk3 schemas in the wrapper for some reason
-      --prefix XDG_DATA_DIRS : "${glib.getSchemaDataDirPath caja}"
-    )
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-control-center";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Utilities to configure the MATE desktop";
-    homepage = "https://github.com/mate-desktop/mate-control-center";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
