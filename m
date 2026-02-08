From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/52] mate.mate-icon-theme-faenza: move to top-level
Date: Sun, 08 Feb 2026 21:25:05 +0000
Message-ID: <488488.patch.c1943646b688@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/c1943646b688cdd73b79531e1fe1e4c10a0f5c7e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ma/mate-icon-theme-faenza/package.nix     | 53 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../mate/mate-icon-theme-faenza/default.nix   | 53 -------------------
 3 files changed, 54 insertions(+), 54 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-icon-theme-faenza/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-icon-theme-faenza/default.nix

diff --git a/pkgs/by-name/ma/mate-icon-theme-faenza/package.nix b/pkgs/by-name/ma/mate-icon-theme-faenza/package.nix
new file mode 100644
index 000000000000..8e87c6fc1c88
--- /dev/null
+++ b/pkgs/by-name/ma/mate-icon-theme-faenza/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  autoreconfHook,
+  gtk3,
+  mate,
+  hicolor-icon-theme,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-icon-theme-faenza";
+  version = "1.20.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-icon-theme-faenza-${finalAttrs.version}.tar.xz";
+    sha256 = "000vr9cnbl2qlysf2gyg1lsjirqdzmwrnh6d3hyrsfc0r2vh4wna";
+  };
+
+  nativeBuildInputs = [
+    autoreconfHook
+    gtk3
+  ];
+
+  propagatedBuildInputs = [
+    mate.mate-icon-theme
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  postInstall = ''
+    for theme in "$out"/share/icons/*; do
+      gtk-update-icon-cache "$theme"
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://github.com/mate-desktop-legacy-archive/mate-icon-theme-faenza";
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Faenza icon theme from MATE";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index dfee5c462870..703edddbcd54 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
       mate-indicator-applet = callPackage ./mate-indicator-applet { };
       mate-media = callPackage ./mate-media { };
       mate-menus = callPackage ./mate-menus { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-desktop = lib.warnOnInstantiate "‘mate.mate-desktop’ was moved to top-level. Please use ‘pkgs.mate-desktop’ directly" pkgs.mate-desktop; # Added on 2026-02-08
   mate-gsettings-overrides = lib.warnOnInstantiate "‘mate.mate-gsettings-overrides’ was moved to top-level. Please use ‘pkgs.mate-gsettings-overrides’ directly" pkgs.mate-gsettings-overrides; # Added on 2026-02-08
   mate-icon-theme = lib.warnOnInstantiate "‘mate.mate-icon-theme’ was moved to top-level. Please use ‘pkgs.mate-icon-theme’ directly" pkgs.mate-icon-theme; # Added on 2026-02-08
+  mate-icon-theme-faenza = lib.warnOnInstantiate "‘mate.mate-icon-theme-faenza’ was moved to top-level. Please use ‘pkgs.mate-icon-theme-faenza’ directly" pkgs.mate-icon-theme-faenza; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix b/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
deleted file mode 100644
index 8e87c6fc1c88..000000000000
--- a/pkgs/desktops/mate/mate-icon-theme-faenza/default.nix
+++ /dev/null
@@ -1,53 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  autoreconfHook,
-  gtk3,
-  mate,
-  hicolor-icon-theme,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-icon-theme-faenza";
-  version = "1.20.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-icon-theme-faenza-${finalAttrs.version}.tar.xz";
-    sha256 = "000vr9cnbl2qlysf2gyg1lsjirqdzmwrnh6d3hyrsfc0r2vh4wna";
-  };
-
-  nativeBuildInputs = [
-    autoreconfHook
-    gtk3
-  ];
-
-  propagatedBuildInputs = [
-    mate.mate-icon-theme
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  postInstall = ''
-    for theme in "$out"/share/icons/*; do
-      gtk-update-icon-cache "$theme"
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://github.com/mate-desktop-legacy-archive/mate-icon-theme-faenza";
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Faenza icon theme from MATE";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
