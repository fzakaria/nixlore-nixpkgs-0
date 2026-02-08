From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 18/52] mate.mate-media: move to top-level
Date: Sun, 08 Feb 2026 21:25:07 +0000
Message-ID: <488488.patch.9986751e70f8@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/9986751e70f8f91a61b8e986b17ff82b57786ee8
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-media/package.nix    | 69 +++++++++++++++++++++++
 pkgs/desktops/mate/default.nix            |  2 +-
 pkgs/desktops/mate/mate-media/default.nix | 69 -----------------------
 3 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-media/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-media/default.nix

diff --git a/pkgs/by-name/ma/mate-media/package.nix b/pkgs/by-name/ma/mate-media/package.nix
new file mode 100644
index 000000000000..b3c785487a11
--- /dev/null
+++ b/pkgs/by-name/ma/mate-media/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  libtool,
+  gtk-layer-shell,
+  gtk3,
+  libcanberra-gtk3,
+  libmatemixer,
+  libxml2,
+  mate-desktop,
+  mate-panel,
+  wayland,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-media";
+  version = "1.28.1";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-media-${finalAttrs.version}.tar.xz";
+    sha256 = "vNwQLiL2P1XmMWbVxwjpHBE1cOajCodDRaiGCeg6mRI=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    libtool
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk-layer-shell
+    gtk3
+    libcanberra-gtk3
+    libmatemixer
+    libxml2
+    mate-desktop
+    mate-panel
+    wayland
+  ];
+
+  configureFlags = [ "--enable-in-process" ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-media";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Media tools for MATE";
+    homepage = "https://mate-desktop.org";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.unix;
+    maintainers = with lib.maintainers; [ chpatrick ];
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 496bb675195a..58517c71f45b 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      mate-media = callPackage ./mate-media { };
       mate-menus = callPackage ./mate-menus { };
       mate-netbook = callPackage ./mate-netbook { };
       mate-notification-daemon = callPackage ./mate-notification-daemon { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-icon-theme = lib.warnOnInstantiate "‘mate.mate-icon-theme’ was moved to top-level. Please use ‘pkgs.mate-icon-theme’ directly" pkgs.mate-icon-theme; # Added on 2026-02-08
   mate-icon-theme-faenza = lib.warnOnInstantiate "‘mate.mate-icon-theme-faenza’ was moved to top-level. Please use ‘pkgs.mate-icon-theme-faenza’ directly" pkgs.mate-icon-theme-faenza; # Added on 2026-02-08
   mate-indicator-applet = lib.warnOnInstantiate "‘mate.mate-indicator-applet’ was moved to top-level. Please use ‘pkgs.mate-indicator-applet’ directly" pkgs.mate-indicator-applet; # Added on 2026-02-08
+  mate-media = lib.warnOnInstantiate "‘mate.mate-media’ was moved to top-level. Please use ‘pkgs.mate-media’ directly" pkgs.mate-media; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-media/default.nix b/pkgs/desktops/mate/mate-media/default.nix
deleted file mode 100644
index b3c785487a11..000000000000
--- a/pkgs/desktops/mate/mate-media/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  libtool,
-  gtk-layer-shell,
-  gtk3,
-  libcanberra-gtk3,
-  libmatemixer,
-  libxml2,
-  mate-desktop,
-  mate-panel,
-  wayland,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-media";
-  version = "1.28.1";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-media-${finalAttrs.version}.tar.xz";
-    sha256 = "vNwQLiL2P1XmMWbVxwjpHBE1cOajCodDRaiGCeg6mRI=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    libtool
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk-layer-shell
-    gtk3
-    libcanberra-gtk3
-    libmatemixer
-    libxml2
-    mate-desktop
-    mate-panel
-    wayland
-  ];
-
-  configureFlags = [ "--enable-in-process" ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-media";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Media tools for MATE";
-    homepage = "https://mate-desktop.org";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.unix;
-    maintainers = with lib.maintainers; [ chpatrick ];
-    teams = [ lib.teams.mate ];
-  };
-})
