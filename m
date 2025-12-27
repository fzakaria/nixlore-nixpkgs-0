From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/40] xfce.ristretto: move to top-level
Date: Sat, 27 Dec 2025 02:31:27 +0000
Message-ID: <474484.patch.3672a47c1274@nixpkgs.nixlore.dev>
In-Reply-To: <474484@nixpkgs.nixlore.dev>
References: <474484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474484/commits/3672a47c12744873949768aa67e22da6a9418515
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ri/ristretto/package.nix         | 83 +++++++++++++++++++
 .../xfce/applications/ristretto/default.nix   | 83 -------------------
 pkgs/desktops/xfce/default.nix                |  3 +-
 3 files changed, 84 insertions(+), 85 deletions(-)
 create mode 100644 pkgs/by-name/ri/ristretto/package.nix
 delete mode 100644 pkgs/desktops/xfce/applications/ristretto/default.nix

diff --git a/pkgs/by-name/ri/ristretto/package.nix b/pkgs/by-name/ri/ristretto/package.nix
new file mode 100644
index 000000000000..a31ad58933bd
--- /dev/null
+++ b/pkgs/by-name/ri/ristretto/package.nix
@@ -0,0 +1,83 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitLab,
+  glib,
+  meson,
+  ninja,
+  pkg-config,
+  wrapGAppsHook3,
+  cairo,
+  xfce4-exo,
+  gtk3,
+  libexif,
+  libxfce4ui,
+  libxfce4util,
+  xfconf,
+  gnome,
+  libheif,
+  libjxl,
+  librsvg,
+  webp-pixbuf-loader,
+  gitUpdater,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ristretto";
+  version = "0.13.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.xfce.org";
+    owner = "apps";
+    repo = "ristretto";
+    tag = "ristretto-${finalAttrs.version}";
+    hash = "sha256-X0liZddeEOxlo0tyn3Irvo0+MTnMFuvKY2m4h+/EI2E=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    glib # glib-compile-schemas
+    meson
+    ninja
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    cairo
+    xfce4-exo
+    glib
+    gtk3
+    libexif
+    libxfce4ui
+    libxfce4util
+    xfconf
+  ];
+
+  postInstall = ''
+    # Pull in HEIF, JXL and WebP support for ristretto.
+    # In postInstall to run before gappsWrapperArgsHook.
+    export GDK_PIXBUF_MODULE_FILE="${
+      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
+        extraLoaders = [
+          libheif.lib
+          libjxl
+          librsvg
+          webp-pixbuf-loader
+        ];
+      }
+    }"
+  '';
+
+  passthru.updateScript = gitUpdater { rev-prefix = "ristretto-"; };
+
+  meta = {
+    description = "Fast and lightweight picture-viewer for the Xfce desktop environment";
+    homepage = "https://gitlab.xfce.org/apps/ristretto";
+    license = lib.licenses.gpl2Plus;
+    mainProgram = "ristretto";
+    teams = [ lib.teams.xfce ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/desktops/xfce/applications/ristretto/default.nix b/pkgs/desktops/xfce/applications/ristretto/default.nix
deleted file mode 100644
index a31ad58933bd..000000000000
--- a/pkgs/desktops/xfce/applications/ristretto/default.nix
+++ /dev/null
@@ -1,83 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitLab,
-  glib,
-  meson,
-  ninja,
-  pkg-config,
-  wrapGAppsHook3,
-  cairo,
-  xfce4-exo,
-  gtk3,
-  libexif,
-  libxfce4ui,
-  libxfce4util,
-  xfconf,
-  gnome,
-  libheif,
-  libjxl,
-  librsvg,
-  webp-pixbuf-loader,
-  gitUpdater,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "ristretto";
-  version = "0.13.4";
-
-  src = fetchFromGitLab {
-    domain = "gitlab.xfce.org";
-    owner = "apps";
-    repo = "ristretto";
-    tag = "ristretto-${finalAttrs.version}";
-    hash = "sha256-X0liZddeEOxlo0tyn3Irvo0+MTnMFuvKY2m4h+/EI2E=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    glib # glib-compile-schemas
-    meson
-    ninja
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  buildInputs = [
-    cairo
-    xfce4-exo
-    glib
-    gtk3
-    libexif
-    libxfce4ui
-    libxfce4util
-    xfconf
-  ];
-
-  postInstall = ''
-    # Pull in HEIF, JXL and WebP support for ristretto.
-    # In postInstall to run before gappsWrapperArgsHook.
-    export GDK_PIXBUF_MODULE_FILE="${
-      gnome._gdkPixbufCacheBuilder_DO_NOT_USE {
-        extraLoaders = [
-          libheif.lib
-          libjxl
-          librsvg
-          webp-pixbuf-loader
-        ];
-      }
-    }"
-  '';
-
-  passthru.updateScript = gitUpdater { rev-prefix = "ristretto-"; };
-
-  meta = {
-    description = "Fast and lightweight picture-viewer for the Xfce desktop environment";
-    homepage = "https://gitlab.xfce.org/apps/ristretto";
-    license = lib.licenses.gpl2Plus;
-    mainProgram = "ristretto";
-    teams = [ lib.teams.xfce ];
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/desktops/xfce/default.nix b/pkgs/desktops/xfce/default.nix
index a69a70ded024..1697929ce34c 100644
--- a/pkgs/desktops/xfce/default.nix
+++ b/pkgs/desktops/xfce/default.nix
@@ -18,8 +18,6 @@ makeScopeWithSplicing' {
 
       #### APPLICATIONS
 
-      ristretto = callPackage ./applications/ristretto { };
-
       xfmpc = callPackage ./applications/xfmpc { };
 
       xfce4-taskmanager = callPackage ./applications/xfce4-taskmanager { };
@@ -92,6 +90,7 @@ makeScopeWithSplicing' {
   mousepad = lib.warnOnInstantiate "‘xfce.mousepad’ was moved to top-level. Please use ‘pkgs.mousepad’ directly" pkgs.mousepad; # Added on 2025-12-26
   orage = lib.warnOnInstantiate "‘xfce.orage’ was moved to top-level. Please use ‘pkgs.orage’ directly" pkgs.orage; # Added on 2025-12-26
   parole = lib.warnOnInstantiate "‘xfce.parole’ was moved to top-level. Please use ‘pkgs.parole’ directly" pkgs.parole; # Added on 2025-12-26
+  ristretto = lib.warnOnInstantiate "‘xfce.ristretto’ was moved to top-level. Please use ‘pkgs.ristretto’ directly" pkgs.ristretto; # Added on 2025-12-26
 
   thunar-archive-plugin = lib.warnOnInstantiate "‘xfce.thunar-archive-plugin’ was moved to top-level. Please use ‘pkgs.thunar-archive-plugin’ directly" pkgs.thunar-archive-plugin; # Added on 2025-12-26
   thunar-dropbox-plugin = lib.warnOnInstantiate "‘xfce.thunar-dropbox-plugin’ was moved to top-level. Please use ‘pkgs.thunar-dropbox-plugin’ directly" pkgs.thunar-dropbox-plugin; # Added on 2025-12-26
