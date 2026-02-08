From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/52] mate.mate-utils: move to top-level
Date: Sun, 08 Feb 2026 21:25:22 +0000
Message-ID: <488488.patch.d02749fd0fb4@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/d02749fd0fb4b0d41fdcba48ab56b065b177f6e3
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-utils/package.nix    | 88 +++++++++++++++++++++++
 pkgs/desktops/mate/default.nix            |  2 +-
 pkgs/desktops/mate/mate-utils/default.nix | 88 -----------------------
 3 files changed, 89 insertions(+), 89 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-utils/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-utils/default.nix

diff --git a/pkgs/by-name/ma/mate-utils/package.nix b/pkgs/by-name/ma/mate-utils/package.nix
new file mode 100644
index 000000000000..1dd76a649967
--- /dev/null
+++ b/pkgs/by-name/ma/mate-utils/package.nix
@@ -0,0 +1,88 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  glib,
+  gtk-layer-shell,
+  gtk3,
+  libxml2,
+  libgtop,
+  libcanberra-gtk3,
+  inkscape,
+  udisks,
+  mate-desktop,
+  mate-panel,
+  hicolor-icon-theme,
+  wayland,
+  wrapGAppsHook3,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-utils";
+  version = "1.28.0";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-utils-${finalAttrs.version}.tar.xz";
+    sha256 = "WESdeg0dkA/wO3jKn36Ywh6X9H/Ca+5/8cYYNPIviNM=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+    inkscape
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    gtk-layer-shell
+    gtk3
+    libgtop
+    libcanberra-gtk3
+    libxml2
+    udisks
+    mate-desktop
+    mate-panel
+    hicolor-icon-theme
+    wayland
+  ];
+
+  postPatch = ''
+    # Workaround undefined version requirements
+    # https://github.com/mate-desktop/mate-utils/issues/361
+    substituteInPlace configure \
+      --replace-fail '>= $GTK_LAYER_SHELL_REQUIRED_VERSION' "" \
+      --replace-fail '>= $GDK_WAYLAND_REQUIRED_VERSION' ""
+  '';
+
+  configureFlags = [ "--enable-wayland" ];
+
+  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-utils";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Utilities for the MATE desktop";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index aaaa5a2cca25..f91feb7cf5bc 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-utils = callPackage ./mate-utils { };
       mate-wayland-session = callPackage ./mate-wayland-session { };
       mozo = callPackage ./mozo { };
       pluma = callPackage ./pluma { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-tweak = lib.warnOnInstantiate "‘mate.mate-tweak’ was moved to top-level. Please use ‘pkgs.mate-tweak’ directly" pkgs.mate-tweak; # Added on 2026-02-08
   mate-user-guide = lib.warnOnInstantiate "‘mate.mate-user-guide’ was moved to top-level. Please use ‘pkgs.mate-user-guide’ directly" pkgs.mate-user-guide; # Added on 2026-02-08
   mate-user-share = lib.warnOnInstantiate "‘mate.mate-user-share’ was moved to top-level. Please use ‘pkgs.mate-user-share’ directly" pkgs.mate-user-share; # Added on 2026-02-08
+  mate-utils = lib.warnOnInstantiate "‘mate.mate-utils’ was moved to top-level. Please use ‘pkgs.mate-utils’ directly" pkgs.mate-utils; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-utils/default.nix b/pkgs/desktops/mate/mate-utils/default.nix
deleted file mode 100644
index 1dd76a649967..000000000000
--- a/pkgs/desktops/mate/mate-utils/default.nix
+++ /dev/null
@@ -1,88 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  glib,
-  gtk-layer-shell,
-  gtk3,
-  libxml2,
-  libgtop,
-  libcanberra-gtk3,
-  inkscape,
-  udisks,
-  mate-desktop,
-  mate-panel,
-  hicolor-icon-theme,
-  wayland,
-  wrapGAppsHook3,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-utils";
-  version = "1.28.0";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/mate-utils-${finalAttrs.version}.tar.xz";
-    sha256 = "WESdeg0dkA/wO3jKn36Ywh6X9H/Ca+5/8cYYNPIviNM=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-    inkscape
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    gtk-layer-shell
-    gtk3
-    libgtop
-    libcanberra-gtk3
-    libxml2
-    udisks
-    mate-desktop
-    mate-panel
-    hicolor-icon-theme
-    wayland
-  ];
-
-  postPatch = ''
-    # Workaround undefined version requirements
-    # https://github.com/mate-desktop/mate-utils/issues/361
-    substituteInPlace configure \
-      --replace-fail '>= $GTK_LAYER_SHELL_REQUIRED_VERSION' "" \
-      --replace-fail '>= $GDK_WAYLAND_REQUIRED_VERSION' ""
-  '';
-
-  configureFlags = [ "--enable-wayland" ];
-
-  env.NIX_CFLAGS_COMPILE = "-I${glib.dev}/include/gio-unix-2.0";
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-utils";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Utilities for the MATE desktop";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
