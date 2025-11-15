From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] pantheon.gala: 8.2.5 -> 8.3.0
Date: Sat, 15 Nov 2025 12:55:40 +0000
Message-ID: <461908.patch.8fb8721af359@nixpkgs.nixlore.dev>
In-Reply-To: <461908@nixpkgs.nixlore.dev>
References: <461908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461908/commits/8fb8721af3595e965798bcde24cd2ddece6b88f0
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/elementary/gala/compare/8.2.5...8.3.0
---
 .../pantheon/desktop/gala/default.nix         | 40 ++++++++-----------
 .../pantheon/desktop/gala/plugins-dir.patch   | 21 ----------
 2 files changed, 17 insertions(+), 44 deletions(-)
 delete mode 100644 pkgs/desktops/pantheon/desktop/gala/plugins-dir.patch

diff --git a/pkgs/desktops/pantheon/desktop/gala/default.nix b/pkgs/desktops/pantheon/desktop/gala/default.nix
index 33258d0a87f4..61d6d2775542 100644
--- a/pkgs/desktops/pantheon/desktop/gala/default.nix
+++ b/pkgs/desktops/pantheon/desktop/gala/default.nix
@@ -2,7 +2,6 @@
   stdenv,
   lib,
   fetchFromGitHub,
-  fetchpatch,
   desktop-file-utils,
   gettext,
   libxml2,
@@ -11,7 +10,7 @@
   pkg-config,
   vala,
   wayland-scanner,
-  wrapGAppsHook3,
+  wrapGAppsHook4,
   at-spi2-core,
   gnome-settings-daemon,
   gnome-desktop,
@@ -19,7 +18,6 @@
   granite7,
   gtk3,
   gtk4,
-  libcanberra,
   libgee,
   libhandy,
   mutter,
@@ -30,28 +28,15 @@
 
 stdenv.mkDerivation rec {
   pname = "gala";
-  version = "8.2.5";
+  version = "8.3.0";
 
   src = fetchFromGitHub {
     owner = "elementary";
     repo = "gala";
-    rev = version;
-    hash = "sha256-uupFeQ73hr6ziLEtzgVJWASUxhspXJX54/U+3PLSCFY=";
+    tag = version;
+    hash = "sha256-omsAOOZCQINLTZQg3Sew+p84jv8+R2cHSVtcHFIeUBI=";
   };
 
-  patches = [
-    # We look for plugins in `/run/current-system/sw/lib/` because
-    # there are multiple plugin providers (e.g. gala and wingpanel).
-    ./plugins-dir.patch
-
-    # Fix gtk3 daemon menu location with x2 scaling
-    # https://github.com/elementary/gala/pull/2493
-    (fetchpatch {
-      url = "https://github.com/elementary/gala/commit/33bc3ebe7f175c61845feaf2d06083f1e3b64ddc.patch";
-      hash = "sha256-hjjiKcO5o/OABKD8vUsVyqtNKN4ffEOGZntLceLr2+k=";
-    })
-  ];
-
   depsBuildBuild = [ pkg-config ];
 
   nativeBuildInputs = [
@@ -63,7 +48,7 @@ stdenv.mkDerivation rec {
     pkg-config
     vala
     wayland-scanner
-    wrapGAppsHook3
+    wrapGAppsHook4
   ];
 
   buildInputs = [
@@ -72,9 +57,8 @@ stdenv.mkDerivation rec {
     gnome-desktop
     granite
     granite7
-    gtk3
-    gtk4 # gala-daemon
-    libcanberra
+    gtk3 # daemon-gtk3
+    gtk4
     libgee
     libhandy
     mutter
@@ -82,6 +66,16 @@ stdenv.mkDerivation rec {
     systemd
   ];
 
+  postPatch = ''
+    substituteInPlace meson.build \
+      --replace-fail "conf.set('PLUGINDIR', plugins_dir)" "conf.set('PLUGINDIR','/run/current-system/sw/lib/gala/plugins')"
+  '';
+
+  mesonFlags = [
+    # https://github.com/elementary/gala/commit/1e75d2a4b42e0d853fd474e90f1a52b0bcd0f690
+    "-Dold-icon-groups=true"
+  ];
+
   passthru = {
     updateScript = nix-update-script { };
   };
diff --git a/pkgs/desktops/pantheon/desktop/gala/plugins-dir.patch b/pkgs/desktops/pantheon/desktop/gala/plugins-dir.patch
deleted file mode 100644
index b0e72bbe1ab7..000000000000
--- a/pkgs/desktops/pantheon/desktop/gala/plugins-dir.patch
+++ /dev/null
@@ -1,21 +0,0 @@
-diff --git a/meson.build b/meson.build
-index d0f00e5..977d2e2 100644
---- a/meson.build
-+++ b/meson.build
-@@ -25,6 +25,7 @@ vapi_dir = meson.current_source_dir() / 'vapi'
- locale_dir = join_paths(get_option('prefix'), get_option('localedir'))
- data_dir = join_paths(get_option('prefix'), get_option('datadir'))
- plugins_dir = join_paths(get_option('prefix'), get_option('libdir'), meson.project_name(), 'plugins')
-+plugins_dir_for_build = join_paths('/run/current-system/sw/lib/', meson.project_name(), 'plugins')
- pkgdata_dir = join_paths(get_option('prefix'), get_option('datadir'), meson.project_name())
- pkglib_dir = join_paths(get_option('prefix'), get_option('libdir'), meson.project_name())
- 
-@@ -33,7 +34,7 @@ conf.set_quoted('GETTEXT_PACKAGE', meson.project_name())
- conf.set_quoted('LOCALEDIR', locale_dir)
- conf.set_quoted('DATADIR', data_dir)
- conf.set_quoted('PKGDATADIR', pkgdata_dir)
--conf.set_quoted('PLUGINDIR', plugins_dir)
-+conf.set_quoted('PLUGINDIR', plugins_dir_for_build)
- conf.set_quoted('RESOURCEPATH', '/org/pantheon/desktop/gala')
- conf.set_quoted('VERSION', gala_version)
- conf.set_quoted('SCHEMA', 'org.pantheon.desktop.gala')
