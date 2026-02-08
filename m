From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/52] mate.mate-session-manager: move to top-level
Date: Sun, 08 Feb 2026 21:25:15 +0000
Message-ID: <488488.patch.5d8fea3625ed@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/5d8fea3625edf27746032de48cadf241a0ce912d
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-session-manager/package.nix       | 88 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-session-manager/default.nix     | 88 -------------------
 3 files changed, 89 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-session-manager/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-session-manager/default.nix

diff --git a/pkgs/by-name/ma/mate-session-manager/package.nix b/pkgs/by-name/ma/mate-session-manager/package.nix
new file mode 100644
index 000000000000..ce3705193afb
--- /dev/null
+++ b/pkgs/by-name/ma/mate-session-manager/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  xtrans,
+  dbus-glib,
+  systemd,
+  libsm,
+  libxtst,
+  glib,
+  gtk3,
+  libepoxy,
+  polkit,
+  hicolor-icon-theme,
+  mate-desktop,
+  mate-screensaver,
+  wrapGAppsHook3,
+  fetchpatch,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-session-manager";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-session-manager-${finalAttrs.version}.tar.xz";
+    sha256 = "0yzkWVuh2mUpB3cgPyvIK9lzshSjoECAoe9caJkKLXs=";
+  };
+
+  patches = [
+    # allow turning on debugging from environment variable
+    (fetchpatch {
+      url = "https://github.com/mate-desktop/mate-session-manager/commit/3ab6fbfc811d00100d7a2959f8bbb157b536690d.patch";
+      sha256 = "0yjaklq0mp44clymyhy240kxlw95z3azmravh4f5pfm9dys33sg0";
+    })
+  ];
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    xtrans
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dbus-glib
+    systemd
+    libsm
+    libxtst
+    gtk3
+    mate-desktop
+    mate-screensaver # for gsm_manager_init
+    hicolor-icon-theme
+    libepoxy
+    polkit
+  ];
+
+  enableParallelBuilding = true;
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  postFixup = ''
+    substituteInPlace $out/share/xsessions/mate.desktop \
+      --replace-fail "Exec=mate-session" "Exec=$out/bin/mate-session"
+  '';
+
+  passthru.providedSessions = [ "mate" ];
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-session-manager";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "MATE Desktop session manager";
+    homepage = "https://github.com/mate-desktop/mate-session-manager";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index e833700925f1..aa6eddeda42d 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -27,7 +27,6 @@ let
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
       mate-panel = callPackage ./mate-panel { };
       mate-panel-with-applets = callPackage ./mate-panel/with-applets.nix { };
-      mate-session-manager = callPackage ./mate-session-manager { };
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
       mate-system-monitor = callPackage ./mate-system-monitor { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-power-manager = lib.warnOnInstantiate "‘mate.mate-power-manager’ was moved to top-level. Please use ‘pkgs.mate-power-manager’ directly" pkgs.mate-power-manager; # Added on 2026-02-08
   mate-screensaver = lib.warnOnInstantiate "‘mate.mate-screensaver’ was moved to top-level. Please use ‘pkgs.mate-screensaver’ directly" pkgs.mate-screensaver; # Added on 2026-02-08
   mate-sensors-applet = lib.warnOnInstantiate "‘mate.mate-sensors-applet’ was moved to top-level. Please use ‘pkgs.mate-sensors-applet’ directly" pkgs.mate-sensors-applet; # Added on 2026-02-08
+  mate-session-manager = lib.warnOnInstantiate "‘mate.mate-session-manager’ was moved to top-level. Please use ‘pkgs.mate-session-manager’ directly" pkgs.mate-session-manager; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-session-manager/default.nix b/pkgs/desktops/mate/mate-session-manager/default.nix
deleted file mode 100644
index ce3705193afb..000000000000
--- a/pkgs/desktops/mate/mate-session-manager/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  xtrans,
-  dbus-glib,
-  systemd,
-  libsm,
-  libxtst,
-  glib,
-  gtk3,
-  libepoxy,
-  polkit,
-  hicolor-icon-theme,
-  mate-desktop,
-  mate-screensaver,
-  wrapGAppsHook3,
-  fetchpatch,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-session-manager";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-session-manager-${finalAttrs.version}.tar.xz";
-    sha256 = "0yzkWVuh2mUpB3cgPyvIK9lzshSjoECAoe9caJkKLXs=";
-  };
-
-  patches = [
-    # allow turning on debugging from environment variable
-    (fetchpatch {
-      url = "https://github.com/mate-desktop/mate-session-manager/commit/3ab6fbfc811d00100d7a2959f8bbb157b536690d.patch";
-      sha256 = "0yjaklq0mp44clymyhy240kxlw95z3azmravh4f5pfm9dys33sg0";
-    })
-  ];
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    xtrans
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dbus-glib
-    systemd
-    libsm
-    libxtst
-    gtk3
-    mate-desktop
-    mate-screensaver # for gsm_manager_init
-    hicolor-icon-theme
-    libepoxy
-    polkit
-  ];
-
-  enableParallelBuilding = true;
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  postFixup = ''
-    substituteInPlace $out/share/xsessions/mate.desktop \
-      --replace-fail "Exec=mate-session" "Exec=$out/bin/mate-session"
-  '';
-
-  passthru.providedSessions = [ "mate" ];
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-session-manager";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "MATE Desktop session manager";
-    homepage = "https://github.com/mate-desktop/mate-session-manager";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
