From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/52] mate.mate-desktop: move to top-level
Date: Sun, 08 Feb 2026 21:25:02 +0000
Message-ID: <488488.patch.b7913bd89e60@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/b7913bd89e60d42756d2d72c8316b254c0fd9e91
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-desktop/package.nix    | 61 +++++++++++++++++++++
 pkgs/desktops/mate/default.nix              |  2 +-
 pkgs/desktops/mate/mate-desktop/default.nix | 61 ---------------------
 3 files changed, 62 insertions(+), 62 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-desktop/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-desktop/default.nix

diff --git a/pkgs/by-name/ma/mate-desktop/package.nix b/pkgs/by-name/ma/mate-desktop/package.nix
new file mode 100644
index 000000000000..085ed1d72db0
--- /dev/null
+++ b/pkgs/by-name/ma/mate-desktop/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  isocodes,
+  libstartup_notification,
+  gtk3,
+  dconf,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-desktop";
+  version = "1.28.2";
+
+  outputs = [
+    "out"
+    "dev"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-desktop-${finalAttrs.version}.tar.xz";
+    sha256 = "MrtLeSAUs5HB4biunBioK01EdlCYS0y6fSjpVWSWSqI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    dconf
+    isocodes
+  ];
+
+  propagatedBuildInputs = [
+    gtk3
+    libstartup_notification
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-desktop";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Library with common API for various MATE modules";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 1a128302a422..3663afd20bfd 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-desktop = callPackage ./mate-desktop { };
       mate-gsettings-overrides = callPackage ./mate-gsettings-overrides { };
       mate-icon-theme = callPackage ./mate-icon-theme { };
       mate-icon-theme-faenza = callPackage ./mate-icon-theme-faenza { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-calc = lib.warnOnInstantiate "‘mate.mate-calc’ was moved to top-level. Please use ‘pkgs.mate-calc’ directly" pkgs.mate-calc; # Added on 2026-02-08
   mate-common = lib.warnOnInstantiate "‘mate.mate-common’ was moved to top-level. Please use ‘pkgs.mate-common’ directly" pkgs.mate-common; # Added on 2026-02-08
   mate-control-center = lib.warnOnInstantiate "‘mate.mate-control-center’ was moved to top-level. Please use ‘pkgs.mate-control-center’ directly" pkgs.mate-control-center; # Added on 2026-02-08
+  mate-desktop = lib.warnOnInstantiate "‘mate.mate-desktop’ was moved to top-level. Please use ‘pkgs.mate-desktop’ directly" pkgs.mate-desktop; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-desktop/default.nix b/pkgs/desktops/mate/mate-desktop/default.nix
deleted file mode 100644
index 085ed1d72db0..000000000000
--- a/pkgs/desktops/mate/mate-desktop/default.nix
+++ /dev/null
@@ -1,61 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  isocodes,
-  libstartup_notification,
-  gtk3,
-  dconf,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-desktop";
-  version = "1.28.2";
-
-  outputs = [
-    "out"
-    "dev"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-desktop-${finalAttrs.version}.tar.xz";
-    sha256 = "MrtLeSAUs5HB4biunBioK01EdlCYS0y6fSjpVWSWSqI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    dconf
-    isocodes
-  ];
-
-  propagatedBuildInputs = [
-    gtk3
-    libstartup_notification
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-desktop";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Library with common API for various MATE modules";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.linux;
-    teams = [ lib.teams.mate ];
-  };
-})
