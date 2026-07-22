From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyglet: replace gtk2 usage with pillow
Date: Wed, 22 Jul 2026 14:58:15 +0000
Message-ID: <544589.patch.82d4f5b39f81@nixpkgs.nixlore.dev>
In-Reply-To: <544589@nixpkgs.nixlore.dev>
References: <544589@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544589/commits/82d4f5b39f810275d0758d6266fc9427d981e0cd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Pyglet uses GDK 2.x for loading images in a gdkpixbuf. It also supports
the same with Pillow, which is far more covenient and not dead.
---
 pkgs/development/python-modules/pyglet/default.nix | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/python-modules/pyglet/default.nix b/pkgs/development/python-modules/pyglet/default.nix
index 7780a6a634d2..645700a8a923 100644
--- a/pkgs/development/python-modules/pyglet/default.nix
+++ b/pkgs/development/python-modules/pyglet/default.nix
@@ -13,10 +13,9 @@
   libxinerama,
   libxext,
   libx11,
+  pillow,
   pytestCheckHook,
   glibc,
-  gtk2-x11,
-  gdk-pixbuf,
   fontconfig,
   freetype,
   ffmpeg-full,
@@ -62,10 +61,6 @@ buildPythonPackage rec {
                   path = '${glibc}/lib/libc${ext}.6'
               elif name == 'X11':
                   path = '${libx11}/lib/libX11${ext}'
-              elif name == 'gdk-x11-2.0':
-                  path = '${gtk2-x11}/lib/libgdk-x11-2.0${ext}'
-              elif name == 'gdk_pixbuf-2.0':
-                  path = '${gdk-pixbuf}/lib/libgdk_pixbuf-2.0${ext}'
               elif name == 'Xext':
                   path = '${libxext}/lib/libXext${ext}'
               elif name == 'fontconfig':
@@ -126,6 +121,8 @@ buildPythonPackage rec {
 
   build-system = [ flit-core ];
 
+  dependencies = [ pillow ];
+
   # needs GL set up which isn't really possible in a build environment even in headless mode.
   # tests do run and pass in nix-shell, however.
   doCheck = false;
