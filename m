From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/52] mate.eom: move to top-level
Date: Sun, 08 Feb 2026 21:24:52 +0000
Message-ID: <488488.patch.d48f98370743@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/d48f98370743a960a7eaeca54d50330289d2b01f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/eo/eom/package.nix    | 80 ++++++++++++++++++++++++++++++
 pkgs/desktops/mate/default.nix     |  2 +-
 pkgs/desktops/mate/eom/default.nix | 80 ------------------------------
 3 files changed, 81 insertions(+), 81 deletions(-)
 create mode 100644 pkgs/by-name/eo/eom/package.nix
 delete mode 100644 pkgs/desktops/mate/eom/default.nix

diff --git a/pkgs/by-name/eo/eom/package.nix b/pkgs/by-name/eo/eom/package.nix
new file mode 100644
index 000000000000..e8d86ae5898c
--- /dev/null
+++ b/pkgs/by-name/eo/eom/package.nix
@@ -0,0 +1,80 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  autoconf-archive,
+  autoreconfHook,
+  gtk-doc,
+  mate-common,
+  pkg-config,
+  gettext,
+  itstool,
+  exempi,
+  lcms2,
+  libexif,
+  libjpeg,
+  librsvg,
+  libxml2,
+  libpeas,
+  shared-mime-info,
+  gtk3,
+  mate-desktop,
+  hicolor-icon-theme,
+  wrapGAppsHook3,
+  yelp-tools,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "eom";
+  version = "1.28.1";
+
+  src = fetchFromGitHub {
+    owner = "mate-desktop";
+    repo = "eom";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-2MO8z30Styv5vAnNVFpETAZtZ+LMbgBSDq1mUQZ9X1c=";
+  };
+
+  nativeBuildInputs = [
+    autoconf-archive
+    autoreconfHook
+    gtk-doc
+    mate-common # mate-common.m4 macros
+    pkg-config
+    gettext
+    itstool
+    wrapGAppsHook3
+    yelp-tools
+  ];
+
+  buildInputs = [
+    exempi
+    lcms2
+    libexif
+    libjpeg
+    librsvg
+    libxml2
+    shared-mime-info
+    gtk3
+    libpeas
+    mate-desktop
+    hicolor-icon-theme
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Image viewing and cataloging program for the MATE desktop";
+    mainProgram = "eom";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 09fb152caf33..7fe6d0ae443b 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      eom = callPackage ./eom { };
       libmatekbd = callPackage ./libmatekbd { };
       libmatemixer = callPackage ./libmatemixer { };
       libmateweather = callPackage ./libmateweather { };
@@ -127,4 +126,5 @@ lib.makeScope pkgs.newScope packages
 // lib.optionalAttrs config.allowAliases {
   atril = lib.warnOnInstantiate "‘mate.atril’ was moved to top-level. Please use ‘pkgs.atril’ directly" pkgs.atril; # Added on 2026-02-08
   engrampa = lib.warnOnInstantiate "‘mate.engrampa’ was moved to top-level. Please use ‘pkgs.engrampa’ directly" pkgs.engrampa; # Added on 2026-02-08
+  eom = lib.warnOnInstantiate "‘mate.eom’ was moved to top-level. Please use ‘pkgs.eom’ directly" pkgs.eom; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/eom/default.nix b/pkgs/desktops/mate/eom/default.nix
deleted file mode 100644
index e8d86ae5898c..000000000000
--- a/pkgs/desktops/mate/eom/default.nix
+++ /dev/null
@@ -1,80 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  autoconf-archive,
-  autoreconfHook,
-  gtk-doc,
-  mate-common,
-  pkg-config,
-  gettext,
-  itstool,
-  exempi,
-  lcms2,
-  libexif,
-  libjpeg,
-  librsvg,
-  libxml2,
-  libpeas,
-  shared-mime-info,
-  gtk3,
-  mate-desktop,
-  hicolor-icon-theme,
-  wrapGAppsHook3,
-  yelp-tools,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "eom";
-  version = "1.28.1";
-
-  src = fetchFromGitHub {
-    owner = "mate-desktop";
-    repo = "eom";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-2MO8z30Styv5vAnNVFpETAZtZ+LMbgBSDq1mUQZ9X1c=";
-  };
-
-  nativeBuildInputs = [
-    autoconf-archive
-    autoreconfHook
-    gtk-doc
-    mate-common # mate-common.m4 macros
-    pkg-config
-    gettext
-    itstool
-    wrapGAppsHook3
-    yelp-tools
-  ];
-
-  buildInputs = [
-    exempi
-    lcms2
-    libexif
-    libjpeg
-    librsvg
-    libxml2
-    shared-mime-info
-    gtk3
-    libpeas
-    mate-desktop
-    hicolor-icon-theme
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Image viewing and cataloging program for the MATE desktop";
-    mainProgram = "eom";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
