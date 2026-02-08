From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 17/52] mate.mate-indicator-applet: move to top-level
Date: Sun, 08 Feb 2026 21:25:06 +0000
Message-ID: <488488.patch.c684bfa50980@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/c684bfa509801b2b68fcba093915c98d03f234cc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-indicator-applet/package.nix      | 74 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-indicator-applet/default.nix    | 74 -------------------
 3 files changed, 75 insertions(+), 75 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-indicator-applet/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-indicator-applet/default.nix

diff --git a/pkgs/by-name/ma/mate-indicator-applet/package.nix b/pkgs/by-name/ma/mate-indicator-applet/package.nix
new file mode 100644
index 000000000000..e3137e73cac6
--- /dev/null
+++ b/pkgs/by-name/ma/mate-indicator-applet/package.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  gtk3,
+  libayatana-indicator,
+  mate-panel,
+  hicolor-icon-theme,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-indicator-applet";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-indicator-applet-${finalAttrs.version}.tar.xz";
+    sha256 = "zrPXA5cKPlWNfNffCxwhceOvdSolSVrO0uIiwemtSc0=";
+  };
+
+  postPatch = ''
+    # Find installed Unity & Ayatana (new-style) indicators
+    substituteInPlace src/applet-main.c \
+      --replace-fail '/usr/share' '/run/current-system/sw/share'
+  '';
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk3
+    libayatana-indicator
+    mate-panel
+    hicolor-icon-theme
+  ];
+
+  configureFlags = [ "--with-ayatana-indicators" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-indicator-applet";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    homepage = "https://github.com/mate-desktop/mate-indicator-applet";
+    description = "MATE panel indicator applet";
+    longDescription = ''
+      A small applet to display information from various applications
+      consistently in the panel.
+
+      The indicator applet exposes Ayatana Indicators in the MATE Panel.
+      Ayatana Indicators are an initiative by Canonical to provide crisp and
+      clean system and application status indication. They take the form of
+      an icon and associated menu, displayed (usually) in the desktop panel.
+      Existing indicators include the Message Menu, Battery Menu and Sound
+      menu.
+    '';
+    license = with lib.licenses; [
+      gpl3Plus
+      lgpl2Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 703edddbcd54..496bb675195a 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-indicator-applet = callPackage ./mate-indicator-applet { };
       mate-media = callPackage ./mate-media { };
       mate-menus = callPackage ./mate-menus { };
       mate-netbook = callPackage ./mate-netbook { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-gsettings-overrides = lib.warnOnInstantiate "‘mate.mate-gsettings-overrides’ was moved to top-level. Please use ‘pkgs.mate-gsettings-overrides’ directly" pkgs.mate-gsettings-overrides; # Added on 2026-02-08
   mate-icon-theme = lib.warnOnInstantiate "‘mate.mate-icon-theme’ was moved to top-level. Please use ‘pkgs.mate-icon-theme’ directly" pkgs.mate-icon-theme; # Added on 2026-02-08
   mate-icon-theme-faenza = lib.warnOnInstantiate "‘mate.mate-icon-theme-faenza’ was moved to top-level. Please use ‘pkgs.mate-icon-theme-faenza’ directly" pkgs.mate-icon-theme-faenza; # Added on 2026-02-08
+  mate-indicator-applet = lib.warnOnInstantiate "‘mate.mate-indicator-applet’ was moved to top-level. Please use ‘pkgs.mate-indicator-applet’ directly" pkgs.mate-indicator-applet; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-indicator-applet/default.nix b/pkgs/desktops/mate/mate-indicator-applet/default.nix
deleted file mode 100644
index e3137e73cac6..000000000000
--- a/pkgs/desktops/mate/mate-indicator-applet/default.nix
+++ /dev/null
@@ -1,74 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  gtk3,
-  libayatana-indicator,
-  mate-panel,
-  hicolor-icon-theme,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-indicator-applet";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-indicator-applet-${finalAttrs.version}.tar.xz";
-    sha256 = "zrPXA5cKPlWNfNffCxwhceOvdSolSVrO0uIiwemtSc0=";
-  };
-
-  postPatch = ''
-    # Find installed Unity & Ayatana (new-style) indicators
-    substituteInPlace src/applet-main.c \
-      --replace-fail '/usr/share' '/run/current-system/sw/share'
-  '';
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk3
-    libayatana-indicator
-    mate-panel
-    hicolor-icon-theme
-  ];
-
-  configureFlags = [ "--with-ayatana-indicators" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-indicator-applet";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    homepage = "https://github.com/mate-desktop/mate-indicator-applet";
-    description = "MATE panel indicator applet";
-    longDescription = ''
-      A small applet to display information from various applications
-      consistently in the panel.
-
-      The indicator applet exposes Ayatana Indicators in the MATE Panel.
-      Ayatana Indicators are an initiative by Canonical to provide crisp and
-      clean system and application status indication. They take the form of
-      an icon and associated menu, displayed (usually) in the desktop panel.
-      Existing indicators include the Message Menu, Battery Menu and Sound
-      menu.
-    '';
-    license = with lib.licenses; [
-      gpl3Plus
-      lgpl2Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
