From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/52] mate.mate-applets: move to top-level
Date: Sun, 08 Feb 2026 21:24:57 +0000
Message-ID: <488488.patch.5aac7361a992@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/5aac7361a992e9a7c0fb34c7aabfdfdc41ea5079
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-applets/package.nix    | 92 +++++++++++++++++++++
 pkgs/desktops/mate/default.nix              |  2 +-
 pkgs/desktops/mate/mate-applets/default.nix | 92 ---------------------
 3 files changed, 93 insertions(+), 93 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-applets/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-applets/default.nix

diff --git a/pkgs/by-name/ma/mate-applets/package.nix b/pkgs/by-name/ma/mate-applets/package.nix
new file mode 100644
index 000000000000..e612960e63ed
--- /dev/null
+++ b/pkgs/by-name/ma/mate-applets/package.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  dbus-glib,
+  glib,
+  gtk3,
+  gucharmap,
+  libmateweather,
+  libnl,
+  libwnck,
+  libgtop,
+  libxml2,
+  libnotify,
+  mate-desktop,
+  mate-panel,
+  polkit,
+  upower,
+  wirelesstools,
+  hicolor-icon-theme,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-applets";
+  version = "1.28.1";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-applets-${finalAttrs.version}.tar.xz";
+    sha256 = "pZZxQVJ9xbFy0yKmADwjruwlMWD2ULs2QwoG3a76fi4=";
+  };
+
+  nativeBuildInputs = [
+    gettext
+    itstool
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus-glib
+    gtk3
+    gucharmap
+    hicolor-icon-theme
+    libgtop
+    libmateweather
+    libnl
+    libnotify
+    libwnck
+    libxml2
+    mate-desktop # for org.mate.lockdown
+    mate-panel
+    polkit
+    upower
+    wirelesstools
+  ];
+
+  configureFlags = [
+    "--enable-suid=no"
+    "--enable-in-process"
+  ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-applets";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Applets for use with the MATE panel";
+    mainProgram = "mate-cpufreq-selector";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 2e7b6ba9804b..725913d208f6 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-applets = callPackage ./mate-applets { };
       mate-backgrounds = callPackage ./mate-backgrounds { };
       mate-calc = callPackage ./mate-calc { };
       mate-common = callPackage ./mate-common { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   libmatemixer = lib.warnOnInstantiate "‘mate.libmatemixer’ was moved to top-level. Please use ‘pkgs.libmatemixer’ directly" pkgs.libmatemixer; # Added on 2026-02-08
   libmateweather = lib.warnOnInstantiate "‘mate.libmateweather’ was moved to top-level. Please use ‘pkgs.libmateweather’ directly" pkgs.libmateweather; # Added on 2026-02-08
   marco = lib.warnOnInstantiate "‘mate.marco’ was moved to top-level. Please use ‘pkgs.marco’ directly" pkgs.marco; # Added on 2026-02-08
+  mate-applets = lib.warnOnInstantiate "‘mate.mate-applets’ was moved to top-level. Please use ‘pkgs.mate-applets’ directly" pkgs.mate-applets; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-applets/default.nix b/pkgs/desktops/mate/mate-applets/default.nix
deleted file mode 100644
index e612960e63ed..000000000000
--- a/pkgs/desktops/mate/mate-applets/default.nix
+++ /dev/null
@@ -1,92 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  dbus-glib,
-  glib,
-  gtk3,
-  gucharmap,
-  libmateweather,
-  libnl,
-  libwnck,
-  libgtop,
-  libxml2,
-  libnotify,
-  mate-desktop,
-  mate-panel,
-  polkit,
-  upower,
-  wirelesstools,
-  hicolor-icon-theme,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-applets";
-  version = "1.28.1";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-applets-${finalAttrs.version}.tar.xz";
-    sha256 = "pZZxQVJ9xbFy0yKmADwjruwlMWD2ULs2QwoG3a76fi4=";
-  };
-
-  nativeBuildInputs = [
-    gettext
-    itstool
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dbus-glib
-    gtk3
-    gucharmap
-    hicolor-icon-theme
-    libgtop
-    libmateweather
-    libnl
-    libnotify
-    libwnck
-    libxml2
-    mate-desktop # for org.mate.lockdown
-    mate-panel
-    polkit
-    upower
-    wirelesstools
-  ];
-
-  configureFlags = [
-    "--enable-suid=no"
-    "--enable-in-process"
-  ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-applets";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Applets for use with the MATE panel";
-    mainProgram = "mate-cpufreq-selector";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-})
