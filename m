From: =?utf-8?b?TWFyY28gIkNhcHlwYXJhIiBLw7ZwY2tl?= <hello@capypara.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] rygel: 45.2 -> 46.rc.0
Date: Thu, 03 Sep 2026 11:49:35 +0000
Message-ID: <559510.patch.ca03a1811c84@nixpkgs.nixlore.dev>
In-Reply-To: <559510@nixpkgs.nixlore.dev>
References: <559510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559510/commits/ca03a1811c84c140ebdd4a9d2b3b29c70f24f05d
X-GitHub-Login: theCapypara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/rygel/-/compare/45.2...46.rc.0
---
 .../rygel/add-option-for-installation-sysconfdir.patch | 10 +++++-----
 pkgs/by-name/ry/rygel/package.nix                      | 10 +++++++---
 2 files changed, 12 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ry/rygel/add-option-for-installation-sysconfdir.patch b/pkgs/by-name/ry/rygel/add-option-for-installation-sysconfdir.patch
index 5204e3518aba..f9ed49e134c1 100644
--- a/pkgs/by-name/ry/rygel/add-option-for-installation-sysconfdir.patch
+++ b/pkgs/by-name/ry/rygel/add-option-for-installation-sysconfdir.patch
@@ -2,7 +2,7 @@ diff --git a/meson.build b/meson.build
 index 27bde61f..3d434de9 100644
 --- a/meson.build
 +++ b/meson.build
-@@ -22,7 +22,11 @@ if not get_option('uninstalled')
+@@ -38,7 +38,11 @@
      rygel_datadir = join_paths(get_option('prefix'), get_option('datadir'), 'rygel')
      rygel_libexecdir = join_paths(get_option('prefix'), get_option('libexecdir'),
      'rygel')
@@ -15,7 +15,7 @@ index 27bde61f..3d434de9 100644
      rygel_plugindir = join_paths(rygel_libdir, 'rygel-2.8', 'plugins')
      rygel_enginedir = join_paths(rygel_libdir, 'rygel-2.8', 'engines')
      rygel_presetdir = join_paths(rygel_datadir, 'presets')
-@@ -57,7 +61,7 @@ conf.set_quoted('DATA_DIR', rygel_datadir)
+@@ -73,7 +77,7 @@
  conf.set_quoted('PLUGIN_DIR', rygel_plugindir)
  conf.set_quoted('BIG_ICON_DIR', rygel_bigicondir)
  conf.set_quoted('SMALL_ICON_DIR', rygel_smallicondir)
@@ -30,6 +30,6 @@ index fd04776a..3dee43ba 100644
 +++ b/meson_options.txt
 @@ -1,3 +1,4 @@
 +option('sysconfdir_install', type: 'string', value: '', description: 'sysconfdir to use during installation')
- option('uninstalled', type: 'boolean', value: 'false', description: 'Run Rygel from build directory only')
- option('api-docs', type: 'boolean', value: 'false', description: 'Build the API documentation')
- option('man_pages', type: 'boolean', value: 'true', description: 'Build the man pages')
+ option('uninstalled', type: 'boolean', value: false, description: 'Run Rygel from build directory only')
+ option('api-docs', type: 'boolean', value: false, description: 'Build the API documentation')
+ option('man-pages', type: 'boolean', value: true, description: 'Build the man pages')
diff --git a/pkgs/by-name/ry/rygel/package.nix b/pkgs/by-name/ry/rygel/package.nix
index a22928d51c55..e24ccb2c4eb5 100644
--- a/pkgs/by-name/ry/rygel/package.nix
+++ b/pkgs/by-name/ry/rygel/package.nix
@@ -10,6 +10,7 @@
   gettext,
   libxml2,
   libxslt,
+  docutils,
   gobject-introspection,
   wrapGAppsHook4,
   wrapGAppsNoGuiHook,
@@ -38,7 +39,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "rygel";
-  version = "45.2";
+  version = "46.rc.0";
 
   # TODO: split out lib
   outputs = [
@@ -48,7 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "mirror://gnome/sources/rygel/${lib.versions.major finalAttrs.version}/rygel-${finalAttrs.version}.tar.xz";
-    hash = "sha256-IOV7cLFahl133Dj594arxSxksRH+X5OKYsKNcS3xMx0=";
+    hash = "sha256-r6YZ8hdtuNIlLM+7/xOv14Ir9+qorBwJ6I4j+Ns0lOQ=";
   };
 
   patches = [
@@ -64,9 +65,12 @@ stdenv.mkDerivation (finalAttrs: {
     gettext
     libxml2
     libxslt # for xsltproc
+    docutils # for rst2man
     gobject-introspection
     (if withGtk then wrapGAppsHook4 else wrapGAppsNoGuiHook)
-    python3
+    (python3.withPackages (ps: [
+      ps.pyyaml
+    ]))
   ];
 
   buildInputs = [
