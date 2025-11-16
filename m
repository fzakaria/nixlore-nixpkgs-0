From: "Martin Joerg" <martin.joerg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] librsvg: fix GDK-Pixbuf SVG loader on Darwin
Date: Sun, 16 Nov 2025 14:07:31 +0000
Message-ID: <462245.patch.b608c16eba4b@nixpkgs.nixlore.dev>
In-Reply-To: <462245@nixpkgs.nixlore.dev>
References: <462245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462245/commits/b608c16eba4b01e7e449f5d0a8fa4bb993990082
X-GitHub-Login: mjoerg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The switch to Meson causes an issue on Darwin, where the GDK-Pixbuf loader is installed with a .dylib extension instead
of a .so extension.  This fixes the file extension, the @rpath-reference and the install name of the loader library.

see https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1049
see https://gitlab.gnome.org/GNOME/glib/-/issues/1413
see also #41559
---
 pkgs/by-name/li/librsvg/package.nix | 32 +++++++++++++++++++++++++++--
 1 file changed, 30 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/librsvg/package.nix b/pkgs/by-name/li/librsvg/package.nix
index 4e4b9f000378..4b4d5498dcde 100644
--- a/pkgs/by-name/li/librsvg/package.nix
+++ b/pkgs/by-name/li/librsvg/package.nix
@@ -31,6 +31,7 @@
   buildPackages,
   gobject-introspection,
   mesonEmulatorHook,
+  fixDarwinDylibNames,
   _experimental-update-script-combinators,
   common-updater-scripts,
   jq,
@@ -95,7 +96,8 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals (withIntrospection && !stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
-  ];
+  ]
+  ++ lib.optionals (withPixbufLoader && stdenv.hostPlatform.isDarwin) [ fixDarwinDylibNames ];
 
   buildInputs = [
     libxml2
@@ -141,7 +143,18 @@ stdenv.mkDerivation (finalAttrs: {
     # Fix thumbnailer path
     substituteInPlace gdk-pixbuf-loader/librsvg.thumbnailer.in \
       --replace-fail '@bindir@/gdk-pixbuf-thumbnailer' '${gdk-pixbuf}/bin/gdk-pixbuf-thumbnailer'
-  '';
+  ''
+  +
+    lib.optionalString (withPixbufLoader && stdenv.hostPlatform.isDarwin)
+      # use .so as the loader library extension
+      # see https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1049
+      # see https://gitlab.gnome.org/GNOME/glib/-/issues/1413
+      ''
+        substituteInPlace gdk-pixbuf-loader/meson.build \
+          --replace-fail \
+            "(cargo_dylib_prefix, ext_dynamic)" \
+            "(cargo_dylib_prefix, 'so')"
+      '';
 
   preCheck = ''
     # Tests complain: Fontconfig error: No writable cache directories
@@ -151,6 +164,21 @@ stdenv.mkDerivation (finalAttrs: {
     export XDG_DATA_DIRS=${shared-mime-info}/share:$XDG_DATA_DIRS
   '';
 
+  preInstall =
+    if (withPixbufLoader && stdenv.hostPlatform.isDarwin) then
+      # fix the @rpath-reference, and use .so as the loader library extension
+      # see https://gitlab.gnome.org/GNOME/librsvg/-/merge_requests/1049
+      # see https://gitlab.gnome.org/GNOME/glib/-/issues/1413
+      # adapted from eed7db423e722bdb3542af56f96fd08583e80b3d
+      ''
+        for f in gdk-pixbuf-loader/*.dylib; do
+            install_name_tool -change {@rpath,$out/lib}/librsvg-2.2.dylib $f
+            mv $f ''${f%.dylib}.so
+        done
+      ''
+    else
+      null;
+
   postInstall =
     let
       emulator = stdenv.hostPlatform.emulator buildPackages;
