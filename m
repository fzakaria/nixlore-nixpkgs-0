From: "Florian Franzen" <Florian.Franzen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/8] yaru-remix-theme: stop shipping the GTK2 theme
Date: Wed, 30 Sep 2026 03:20:36 +0000
Message-ID: <568480.patch.36bc6abeae79@nixpkgs.nixlore.dev>
In-Reply-To: <568480@nixpkgs.nixlore.dev>
References: <568480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568480/commits/36bc6abeae796b71c6cdc8ba0cbd6d4d882ffc67
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5)
---
 pkgs/by-name/ya/yaru-remix-theme/package.nix  | 28 +++++++++++--------
 .../ya/yaru-remix-theme/remove-gtk2.patch     | 26 +++++++++++++++++
 2 files changed, 43 insertions(+), 11 deletions(-)
 create mode 100644 pkgs/by-name/ya/yaru-remix-theme/remove-gtk2.patch

diff --git a/pkgs/by-name/ya/yaru-remix-theme/package.nix b/pkgs/by-name/ya/yaru-remix-theme/package.nix
index c72095b6820f..e12d7867b345 100644
--- a/pkgs/by-name/ya/yaru-remix-theme/package.nix
+++ b/pkgs/by-name/ya/yaru-remix-theme/package.nix
@@ -1,6 +1,6 @@
 {
   lib,
-  stdenv,
+  stdenvNoCC,
   fetchFromGitHub,
   meson,
   sassc,
@@ -9,21 +9,24 @@
   ninja,
   python3,
   gtk3,
+  nix-update-script,
   gnome,
-  gnome-themes-extra,
 }:
 
-stdenv.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "yaru-remix";
   version = "40";
 
   src = fetchFromGitHub {
     owner = "Muqtxdir";
     repo = "yaru-remix";
-    rev = "v${version}";
-    sha256 = "0xilhw5gbxsyy80ixxgj0nw6w782lz9dsinhi24026li1xny804c";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jADkbQ+RGgGIiNBG3dKnAh1uuAXy9R4B8l739QqHNHY=";
   };
 
+  __structuredAttrs = true;
+  strictDeps = true;
+
   nativeBuildInputs = [
     meson
     sassc
@@ -31,16 +34,19 @@ stdenv.mkDerivation rec {
     glib
     ninja
     python3
-  ];
-  buildInputs = [
-    gtk3
-    gnome-themes-extra
+    gtk3 # for gtk-update-icon-cache
   ];
 
   dontDropIconThemeCache = true;
 
   postPatch = "patchShebangs .";
 
+  # The GTK2 themes need an engine that is no longer packaged.
+  # Remove once this tracks a yaru revision that dropped GTK2.
+  patches = [ ./remove-gtk2.patch ];
+
+  passthru.updateScript = nix-update-script { };
+
   meta = {
     description = "Fork of the Yaru GTK theme";
     homepage = "https://github.com/Muqtxdir/yaru-remix";
@@ -50,7 +56,7 @@ stdenv.mkDerivation rec {
       lgpl21Only
       lgpl3Only
     ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ hoppla20 ];
   };
-}
+})
diff --git a/pkgs/by-name/ya/yaru-remix-theme/remove-gtk2.patch b/pkgs/by-name/ya/yaru-remix-theme/remove-gtk2.patch
new file mode 100644
index 000000000000..38791cb8d36d
--- /dev/null
+++ b/pkgs/by-name/ya/yaru-remix-theme/remove-gtk2.patch
@@ -0,0 +1,26 @@
+--- a/gtk/src/meson.build
++++ b/gtk/src/meson.build
+@@ -36,23 +36,6 @@
+     install_data(unity_asset_data, install_dir: unity_assets_dest)
+   endif
+ 
+-  # install gtk2 data
+-  gtk2_sources_dir = join_paths(flavour, 'gtk-2.0')
+-  gtk2_sources_data = run_command(
+-    'find', gtk2_sources_dir, '-name', '*rc'
+-    ).stdout().strip().split('\n')
+-
+-  gtk2_sources_dest = join_paths(theme_dir, 'gtk-2.0')
+-  install_data(gtk2_sources_data, install_dir: gtk2_sources_dest)
+-
+-  gtk2_asset_dir = join_paths(gtk2_sources_dir, 'assets')
+-  gtk2_asset_data = run_command(
+-    'find', gtk2_asset_dir, '-name', '*.png'
+-    ).stdout().strip().split('\n')
+-
+-  gtk2_assets_dest = join_paths(gtk2_sources_dest, 'assets')
+-  install_data(gtk2_asset_data, install_dir: gtk2_assets_dest)
+-
+   # build and install gtk3 data
+   foreach gtk_ver: gtk_versions
+     gtk_dir = 'gtk-@0@'.format(gtk_ver)
