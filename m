From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gdk-pixbuf: fix MinGW cross build
Date: Fri, 02 Jan 2026 19:19:15 +0000
Message-ID: <476344.patch.7839f3abcd9f@nixpkgs.nixlore.dev>
In-Reply-To: <476344@nixpkgs.nixlore.dev>
References: <476344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476344/commits/7839f3abcd9fd1e0d331e44f6bc6ec3c8e82999d
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

gdk-pixbuf needs GLib utilities at build time (glib-mkenums, glib-genmarshal,

glib-compile-resources, ...).

Adding build-machine glib.dev directly can leak headers/.pc files into Meson's

target dependency resolution and break MinGW cross builds.

Provide a small bin-only wrapper exposing only the required GLib tools, and allow

Windows in meta.platforms.
---
 .../libraries/gdk-pixbuf/default.nix          | 28 ++++++++++++++++---
 1 file changed, 24 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/libraries/gdk-pixbuf/default.nix b/pkgs/development/libraries/gdk-pixbuf/default.nix
index d91e3971a6f6..95e2b177431a 100644
--- a/pkgs/development/libraries/gdk-pixbuf/default.nix
+++ b/pkgs/development/libraries/gdk-pixbuf/default.nix
@@ -16,7 +16,6 @@
   libpng,
   gnome,
   doCheck ? false,
-  makeWrapper,
   lib,
   testers,
   buildPackages,
@@ -26,6 +25,28 @@
   gobject-introspection,
 }:
 
+let
+  # gdk-pixbuf needs several GLib utilities at build time. On nixpkgs these
+  # reside in GLib's `dev` output, but adding build-machine glib.dev directly to
+  # nativeBuildInputs can leak its headers/.pc files into Meson's dependency
+  # resolution for the *target* (MinGW) build.
+  #
+  # Provide only the required executables to the PATH.
+  glibBuildTools = buildPackages.runCommand "glib-build-tools" { } ''
+    mkdir -p "$out/bin"
+    for p in \
+      gdbus-codegen \
+      gio-querymodules \
+      glib-compile-resources \
+      glib-compile-schemas \
+      glib-genmarshal \
+      glib-mkenums \
+      gtester-report \
+      ; do
+      ln -s ${buildPackages.glib.dev}/bin/$p "$out/bin/$p"
+    done
+  '';
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "gdk-pixbuf";
   version = "2.44.4";
@@ -65,8 +86,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     gettext
     python3
-    makeWrapper
-    glib
+    glibBuildTools
 
     # for man pages
     docutils
@@ -176,6 +196,6 @@ stdenv.mkDerivation (finalAttrs: {
     teams = [ lib.teams.gnome ];
     mainProgram = "gdk-pixbuf-thumbnailer";
     pkgConfigModules = [ "gdk-pixbuf-2.0" ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.unix ++ lib.platforms.windows;
   };
 })
