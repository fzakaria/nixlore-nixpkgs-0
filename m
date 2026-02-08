From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/52] mate.engrampa: move to top-level
Date: Sun, 08 Feb 2026 21:24:51 +0000
Message-ID: <488488.patch.63067859cc67@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/63067859cc67df31a65b584c9a0f4d07298fc0da
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/en/engrampa/package.nix    | 76 +++++++++++++++++++++++++
 pkgs/desktops/mate/default.nix          |  2 +-
 pkgs/desktops/mate/engrampa/default.nix | 76 -------------------------
 3 files changed, 77 insertions(+), 77 deletions(-)
 create mode 100644 pkgs/by-name/en/engrampa/package.nix
 delete mode 100644 pkgs/desktops/mate/engrampa/default.nix

diff --git a/pkgs/by-name/en/engrampa/package.nix b/pkgs/by-name/en/engrampa/package.nix
new file mode 100644
index 000000000000..ecb5a343fcd9
--- /dev/null
+++ b/pkgs/by-name/en/engrampa/package.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  itstool,
+  libxml2,
+  caja,
+  gtk3,
+  hicolor-icon-theme,
+  json-glib,
+  mate-desktop,
+  wrapGAppsHook3,
+  gitUpdater,
+  # can be defaulted to true once switch to meson
+  withMagic ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
+  file,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "engrampa";
+  version = "1.28.2";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/engrampa-${finalAttrs.version}.tar.xz";
+    hash = "sha256-Hpl3wjdFv4hDo38xUXHZr5eBSglxrqw9d08BdlCsCe8=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    itstool
+    libxml2 # for xmllint
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    caja
+    gtk3
+    hicolor-icon-theme
+    json-glib
+    mate-desktop
+  ]
+  ++ lib.optionals withMagic [
+    file
+  ];
+
+  configureFlags = [
+    "--with-cajadir=$$out/lib/caja/extensions-2.0"
+  ]
+  ++ lib.optionals withMagic [
+    "--enable-magic"
+  ];
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/engrampa";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Archive Manager for MATE";
+    mainProgram = "engrampa";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      gpl2Plus
+      lgpl2Plus
+      fdl11Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index f6e52fb4da8d..09fb152caf33 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -25,7 +25,6 @@ let
       caja-dropbox = callPackage ./caja-dropbox { };
       caja-extensions = callPackage ./caja-extensions { };
       caja-with-extensions = callPackage ./caja/with-extensions.nix { };
-      engrampa = callPackage ./engrampa { };
       eom = callPackage ./eom { };
       libmatekbd = callPackage ./libmatekbd { };
       libmatemixer = callPackage ./libmatemixer { };
@@ -127,4 +126,5 @@ in
 lib.makeScope pkgs.newScope packages
 // lib.optionalAttrs config.allowAliases {
   atril = lib.warnOnInstantiate "‘mate.atril’ was moved to top-level. Please use ‘pkgs.atril’ directly" pkgs.atril; # Added on 2026-02-08
+  engrampa = lib.warnOnInstantiate "‘mate.engrampa’ was moved to top-level. Please use ‘pkgs.engrampa’ directly" pkgs.engrampa; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/engrampa/default.nix b/pkgs/desktops/mate/engrampa/default.nix
deleted file mode 100644
index ecb5a343fcd9..000000000000
--- a/pkgs/desktops/mate/engrampa/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  itstool,
-  libxml2,
-  caja,
-  gtk3,
-  hicolor-icon-theme,
-  json-glib,
-  mate-desktop,
-  wrapGAppsHook3,
-  gitUpdater,
-  # can be defaulted to true once switch to meson
-  withMagic ? stdenv.buildPlatform.canExecute stdenv.hostPlatform,
-  file,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "engrampa";
-  version = "1.28.2";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/${lib.versions.majorMinor finalAttrs.version}/engrampa-${finalAttrs.version}.tar.xz";
-    hash = "sha256-Hpl3wjdFv4hDo38xUXHZr5eBSglxrqw9d08BdlCsCe8=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    itstool
-    libxml2 # for xmllint
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    caja
-    gtk3
-    hicolor-icon-theme
-    json-glib
-    mate-desktop
-  ]
-  ++ lib.optionals withMagic [
-    file
-  ];
-
-  configureFlags = [
-    "--with-cajadir=$$out/lib/caja/extensions-2.0"
-  ]
-  ++ lib.optionals withMagic [
-    "--enable-magic"
-  ];
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/engrampa";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Archive Manager for MATE";
-    mainProgram = "engrampa";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl2Plus
-      fdl11Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
