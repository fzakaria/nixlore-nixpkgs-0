From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/52] mate.mate-themes: move to top-level
Date: Sun, 08 Feb 2026 21:25:18 +0000
Message-ID: <488488.patch.c1714be4674f@nixpkgs.nixlore.dev>
In-Reply-To: <488488@nixpkgs.nixlore.dev>
References: <488488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488488/commits/c1714be4674f80d60235c7dc8e2cafa241ab957f
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ma/mate-themes/package.nix    | 69 ++++++++++++++++++++++
 pkgs/desktops/mate/default.nix             |  2 +-
 pkgs/desktops/mate/mate-themes/default.nix | 69 ----------------------
 3 files changed, 70 insertions(+), 70 deletions(-)
 create mode 100644 pkgs/by-name/ma/mate-themes/package.nix
 delete mode 100644 pkgs/desktops/mate/mate-themes/default.nix

diff --git a/pkgs/by-name/ma/mate-themes/package.nix b/pkgs/by-name/ma/mate-themes/package.nix
new file mode 100644
index 000000000000..f5b5faa2010a
--- /dev/null
+++ b/pkgs/by-name/ma/mate-themes/package.nix
@@ -0,0 +1,69 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  pkg-config,
+  gettext,
+  mate-icon-theme,
+  gtk2,
+  gtk3,
+  gtk_engines,
+  gtk-engine-murrine,
+  gdk-pixbuf,
+  librsvg,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mate-themes";
+  version = "3.22.26";
+
+  src = fetchurl {
+    url = "https://pub.mate-desktop.org/releases/themes/${lib.versions.majorMinor finalAttrs.version}/mate-themes-${finalAttrs.version}.tar.xz";
+    sha256 = "Ik6J02TrO3Pxz3VtBUlKmEIak8v1Q0miyF/GB+t1Xtc=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+    gettext
+    gtk3
+  ];
+
+  buildInputs = [
+    mate-icon-theme
+    gtk2
+    gtk_engines
+    gdk-pixbuf
+    librsvg
+  ];
+
+  propagatedUserEnvPkgs = [
+    gtk-engine-murrine
+  ];
+
+  dontDropIconThemeCache = true;
+
+  postInstall = ''
+    gtk-update-icon-cache "$out"/share/icons/ContrastHigh
+  '';
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = gitUpdater {
+    url = "https://git.mate-desktop.org/mate-themes";
+    odd-unstable = true;
+    rev-prefix = "v";
+  };
+
+  meta = {
+    description = "Set of themes from MATE";
+    homepage = "https://mate-desktop.org";
+    license = with lib.licenses; [
+      lgpl21Plus
+      lgpl3Only
+      gpl3Plus
+    ];
+    platforms = lib.platforms.unix;
+    teams = [ lib.teams.mate ];
+  };
+})
diff --git a/pkgs/desktops/mate/default.nix b/pkgs/desktops/mate/default.nix
index 156ab7ca2cf4..6c42706b5c28 100644
--- a/pkgs/desktops/mate/default.nix
+++ b/pkgs/desktops/mate/default.nix
@@ -30,7 +30,6 @@ let
       mate-settings-daemon = callPackage ./mate-settings-daemon { };
       mate-settings-daemon-wrapped = callPackage ./mate-settings-daemon/wrapped.nix { };
 
-      mate-themes = callPackage ./mate-themes { };
       mate-tweak = callPackage ./mate-tweak { };
       mate-user-guide = callPackage ./mate-user-guide { };
       mate-user-share = callPackage ./mate-user-share { };
@@ -128,4 +127,5 @@ lib.makeScope pkgs.newScope packages
   mate-session-manager = lib.warnOnInstantiate "‘mate.mate-session-manager’ was moved to top-level. Please use ‘pkgs.mate-session-manager’ directly" pkgs.mate-session-manager; # Added on 2026-02-08
   mate-system-monitor = lib.warnOnInstantiate "‘mate.mate-system-monitor’ was moved to top-level. Please use ‘pkgs.mate-system-monitor’ directly" pkgs.mate-system-monitor; # Added on 2026-02-08
   mate-terminal = lib.warnOnInstantiate "‘mate.mate-terminal’ was moved to top-level. Please use ‘pkgs.mate-terminal’ directly" pkgs.mate-terminal; # Added on 2026-02-08
+  mate-themes = lib.warnOnInstantiate "‘mate.mate-themes’ was moved to top-level. Please use ‘pkgs.mate-themes’ directly" pkgs.mate-themes; # Added on 2026-02-08
 }
diff --git a/pkgs/desktops/mate/mate-themes/default.nix b/pkgs/desktops/mate/mate-themes/default.nix
deleted file mode 100644
index f5b5faa2010a..000000000000
--- a/pkgs/desktops/mate/mate-themes/default.nix
+++ /dev/null
@@ -1,69 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  pkg-config,
-  gettext,
-  mate-icon-theme,
-  gtk2,
-  gtk3,
-  gtk_engines,
-  gtk-engine-murrine,
-  gdk-pixbuf,
-  librsvg,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mate-themes";
-  version = "3.22.26";
-
-  src = fetchurl {
-    url = "https://pub.mate-desktop.org/releases/themes/${lib.versions.majorMinor finalAttrs.version}/mate-themes-${finalAttrs.version}.tar.xz";
-    sha256 = "Ik6J02TrO3Pxz3VtBUlKmEIak8v1Q0miyF/GB+t1Xtc=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    gettext
-    gtk3
-  ];
-
-  buildInputs = [
-    mate-icon-theme
-    gtk2
-    gtk_engines
-    gdk-pixbuf
-    librsvg
-  ];
-
-  propagatedUserEnvPkgs = [
-    gtk-engine-murrine
-  ];
-
-  dontDropIconThemeCache = true;
-
-  postInstall = ''
-    gtk-update-icon-cache "$out"/share/icons/ContrastHigh
-  '';
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = gitUpdater {
-    url = "https://git.mate-desktop.org/mate-themes";
-    odd-unstable = true;
-    rev-prefix = "v";
-  };
-
-  meta = {
-    description = "Set of themes from MATE";
-    homepage = "https://mate-desktop.org";
-    license = with lib.licenses; [
-      lgpl21Plus
-      lgpl3Only
-      gpl3Plus
-    ];
-    platforms = lib.platforms.unix;
-    teams = [ lib.teams.mate ];
-  };
-})
