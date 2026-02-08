From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/52] mate.mate-icon-theme: move to top-level
Date: Sun, 08 Feb 2026 21:25:04 +0000
Message-ID: <488488.patch.e04a34e14a78@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/e04a34e14a785d72330c5adfd843a2c1c2023241
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-icon-theme/package.nix   | 60 +++++++++++++++++++
 pkgs/desktops/mate/default.nix                |  2 +-
 .../desktops/mate/mate-icon-theme/default.nix | 60 -------------------
 3 files changed, 61 insertions(+), 61 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-icon-theme/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-icon-theme/default.nix

diff --git a/pkgs/by-name/ma/mate-icon-theme/package.nix b/pkgs/by-name/ma/mate-icon-theme/package.nix
new file mode 100644
index 000000000000..b5ff3c9cadff
--- /dev/null
+++ b/pkgs/by-name/ma/mate-icon-theme/package.nix
@@ -0,0 +1,60 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  iconnamingutils,
+  librsvg,
+  gtk3,
+  hicolor-icon-theme,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-icon-theme";
+  version = "1.28.0";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-icon-theme-${finalAttrs.version}.tar.xz";
+    sha256 = "lNYHkGDKXfdFQpId5O6ji30C0HVhyRk1bZXeh2+abTo=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    iconnamingutils
+  ];
+
+  buildInputs = [
+    librsvg
+  ];
+
+  propagatedBuildInputs = [
+    hicolor-icon-theme
+  ];
+
+  dontDropIconThemeCache = true;
+
+  postInstall = ''
+    for theme in "$out"/share/icons/*; do
+      "${gtk3.out}/bin/gtk-update-icon-cache" "$theme"
+    done
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-icon-theme";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Icon themes from MATE";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.lgpl3Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 0e41c941cb75..dfee5c462870 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-icon-theme = callPackage ./mate-icon-theme { };
       mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
       mate-indicator-applet = callPackage ./mate-indicator-applet { };
       mate-media = callPackage ./mate-media { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-control-center = lib.warnOnInstantiate "‘mate.mate-control-center’ was moved to top-level. Please use ‘pkgs.mate-control-center’ directly" pkgs.mate-control-center; # Added on 2026-02-08
   mate-desktop = lib.warnOnInstantiate "‘mate.mate-desktop’ was moved to top-level. Please use ‘pkgs.mate-desktop’ directly" pkgs.mate-desktop; # Added on 2026-02-08
   mate-gsettings-overrides = lib.warnOnInstantiate "‘mate.mate-gsettings-overrides’ was moved to top-level. Please use ‘pkgs.mate-gsettings-overrides’ directly" pkgs.mate-gsettings-overrides; # Added on 2026-02-08
+  mate-icon-theme = lib.warnOnInstantiate "‘mate.mate-icon-theme’ was moved to top-level. Please use ‘pkgs.mate-icon-theme’ directly" pkgs.mate-icon-theme; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-icon-theme/default.nix b/pkgs/desktops/mate/mate-icon-theme/default.nix
deleted file mode 100644
index b5ff3c9cadff..000000000000
--- a/pkgs/desktops/mate/mate-icon-theme/default.nix
+++ /dev/null
@@ -1,60 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  iconnamingutils,
-  librsvg,
-  gtk3,
-  hicolor-icon-theme,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-icon-theme";
-  version = "1.28.0";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-icon-theme-${finalAttrs.version}.tar.xz";
-    sha256 = "lNYHkGDKXfdFQpId5O6ji30C0HVhyRk1bZXeh2+abTo=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    iconnamingutils
-  ];
-
-  buildInputs = [
-    librsvg
-  ];
-
-  propagatedBuildInputs = [
-    hicolor-icon-theme
-  ];
-
-  dontDropIconThemeCache = true;
-
-  postInstall = ''
-    for theme in "$out"/share/icons/*; do
-      "${gtk3.out}/bin/gtk-update-icon-cache" "$theme"
-    done
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-icon-theme";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Icon themes from MATE";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.lgpl3Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-})
