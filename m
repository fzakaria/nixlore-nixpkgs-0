From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxfce4windowing: Build VAPI
Date: Sun, 11 Jan 2026 04:35:55 +0000
Message-ID: <478925.patch.7cb8a3458307@nixpkgs.nixlore.dev>
In-Reply-To: <478925@nixpkgs.nixlore.dev>
References: <478925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478925/commits/7cb8a345830777abfecbe166c8193a6b94250376
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

budgie-desktop no longer ship this in-tree in 10.10.
VAPI support is only available in meson build.
---
 pkgs/by-name/li/libxfce4windowing/package.nix | 30 +++++++++++++++----
 .../pkg-config-requires.patch                 | 24 +++++++++++++++
 2 files changed, 49 insertions(+), 5 deletions(-)
 create mode 100644 pkgs/by-name/li/libxfce4windowing/pkg-config-requires.patch

diff --git a/pkgs/by-name/li/libxfce4windowing/package.nix b/pkgs/by-name/li/libxfce4windowing/package.nix
index 6fe9f0e87a82..34a5b7a020d7 100644
--- a/pkgs/by-name/li/libxfce4windowing/package.nix
+++ b/pkgs/by-name/li/libxfce4windowing/package.nix
@@ -3,10 +3,12 @@
   lib,
   fetchFromGitLab,
   gettext,
+  meson,
+  ninja,
   pkg-config,
   python3,
+  vala,
   wayland-scanner,
-  xfce4-dev-tools,
   glib,
   gtk3,
   libdisplay-info,
@@ -41,20 +43,32 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-TVu6S/Cip9IqniAvrTU5uSs7Dgm0WZNxjgB4vjHvBNU=";
   };
 
+  patches = [
+    # Headers depend on gtk3 but it is only listed in Requires.private,
+    # which does not influence Cflags on non-static builds in nixpkgs’s
+    # pkg-config. Let’s add it to Requires to ensure Cflags are set correctly.
+    ./pkg-config-requires.patch
+  ];
+
+  strictDeps = true;
+
+  depsBuildBuild = [ pkg-config ];
+
   nativeBuildInputs = [
     gettext
+    meson
+    ninja
     pkg-config
     python3
     wayland-scanner
-    xfce4-dev-tools
   ]
   ++ lib.optionals withIntrospection [
     gobject-introspection
+    vala # vala bindings require GObject introspection
   ];
 
   buildInputs = [
     glib
-    gtk3
     libdisplay-info
     libwnck
     libX11
@@ -64,12 +78,18 @@ stdenv.mkDerivation (finalAttrs: {
     wlr-protocols
   ];
 
+  propagatedBuildInputs = [
+    gtk3
+  ];
+
   postPatch = ''
     patchShebangs xdt-gen-visibility
   '';
 
-  configureFlags = [ "--enable-maintainer-mode" ];
-  enableParallelBuilding = true;
+  mesonFlags = [
+    (lib.mesonBool "introspection" withIntrospection)
+    (lib.mesonEnable "vala" withIntrospection)
+  ];
 
   passthru.updateScript = gitUpdater {
     rev-prefix = "libxfce4windowing-";
diff --git a/pkgs/by-name/li/libxfce4windowing/pkg-config-requires.patch b/pkgs/by-name/li/libxfce4windowing/pkg-config-requires.patch
new file mode 100644
index 000000000000..788ffd379280
--- /dev/null
+++ b/pkgs/by-name/li/libxfce4windowing/pkg-config-requires.patch
@@ -0,0 +1,24 @@
+diff --git a/libxfce4windowing/meson.build b/libxfce4windowing/meson.build
+index b1a020b..fcb1b12 100644
+--- a/libxfce4windowing/meson.build
++++ b/libxfce4windowing/meson.build
+@@ -144,6 +144,7 @@ pkgconfig.generate(
+   name: libxfce4windowing_pkgname,
+   filebase: libxfce4windowing_pkgname,
+   description: 'X11/Wayland windowing utility library for Xfce',
++  requires: ['gtk+-3.0'],
+   subdirs: ['xfce4' / libxfce4windowing_pkgname],
+   install_dir: get_option('prefix') / get_option('libdir') / 'pkgconfig',
+ )
+diff --git a/libxfce4windowingui/meson.build b/libxfce4windowingui/meson.build
+index 68aa909..f56c3c1 100644
+--- a/libxfce4windowingui/meson.build
++++ b/libxfce4windowingui/meson.build
+@@ -76,6 +76,7 @@ pkgconfig.generate(
+   name: libxfce4windowingui_pkgname,
+   filebase: libxfce4windowingui_pkgname,
+   description: 'X11/Wayland windowing utility library for Xfce - extra widgets',
++  requires: ['gtk+-3.0'],
+   subdirs: ['xfce4' / libxfce4windowing_pkgname],
+   install_dir: get_option('prefix') / get_option('libdir') / 'pkgconfig',
+ )
