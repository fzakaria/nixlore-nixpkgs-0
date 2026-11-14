From: "Vincent Laporte" <Vincent.Laporte@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocamlPackages.ocaml_cairo: remove broken
Date: Sat, 14 Nov 2026 15:25:34 +0000
Message-ID: <588233.patch.b79b66ce9407@nixpkgs.nixlore.dev>
In-Reply-To: <588233@nixpkgs.nixlore.dev>
References: <588233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588233/commits/b79b66ce9407f282cd012222a21febb29b0d536c
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ocaml-modules/ocaml-cairo/default.nix     | 76 -------------------
 pkgs/top-level/ocaml-packages.nix             |  2 -
 2 files changed, 78 deletions(-)
 delete mode 100644 pkgs/development/ocaml-modules/ocaml-cairo/default.nix

diff --git a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix b/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
deleted file mode 100644
index 82f3b50752be..000000000000
--- a/pkgs/development/ocaml-modules/ocaml-cairo/default.nix
+++ /dev/null
@@ -1,76 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchurl,
-  automake,
-  ocaml,
-  autoconf,
-  gnum4,
-  pkg-config,
-  freetype,
-  lablgtk,
-  unzip,
-  cairo,
-  findlib,
-  gdk-pixbuf,
-  gtk2,
-  pango,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  name = "ocaml${ocaml.version}-${finalAttrs.pname}-${finalAttrs.version}";
-  pname = "ocaml-cairo";
-  version = "1.2.0";
-
-  src = fetchurl {
-    url = "http://cgit.freedesktop.org/cairo-ocaml/snapshot/cairo-ocaml-${finalAttrs.version}.zip";
-    hash = "sha256-FEBaIXgHlEWyBwEiKbUrL+QVneJI1V7BKZmyae5Kl1A=";
-  };
-
-  patches = [ ./META.patch ];
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    pkg-config
-    unzip
-    ocaml
-    automake
-    gnum4
-    autoconf
-    findlib
-  ];
-  buildInputs = [
-    freetype
-    lablgtk
-    cairo
-    gdk-pixbuf
-    gtk2
-    pango
-  ];
-
-  createFindlibDestdir = true;
-
-  preConfigure = ''
-    aclocal -I support
-    autoconf
-    export NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE `pkg-config --cflags cairo gdk-pixbuf glib gtk+ pango`"
-    export LABLGTKDIR=${lablgtk}/lib/ocaml/${ocaml.version}/site-lib/lablgtk2
-    cp ${lablgtk}/lib/ocaml/${ocaml.version}/site-lib/lablgtk2/pango.ml ./src
-    cp ${lablgtk}/lib/ocaml/${ocaml.version}/site-lib/lablgtk2/gaux.ml ./src
-  '';
-
-  postInstall = ''
-    cp META $out/lib/ocaml/${ocaml.version}/site-lib/cairo/
-  '';
-
-  makeFlags = [ "INSTALLDIR=$(out)/lib/ocaml/${ocaml.version}/site-lib/cairo" ];
-
-  meta = {
-    homepage = "http://cairographics.org/cairo-ocaml";
-    description = "Ocaml bindings for cairo library";
-    license = lib.licenses.gpl2;
-    broken = lib.versionAtLeast ocaml.version "4.06";
-    inherit (ocaml.meta) platforms;
-  };
-})
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index d5248e4d1b64..7f1257e333fe 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -1487,8 +1487,6 @@ let
 
         ### O ###
 
-        ocaml_cairo = callPackage ../development/ocaml-modules/ocaml-cairo { };
-
         ocaml_expat = callPackage ../development/ocaml-modules/expat { };
 
         ocaml_gettext = callPackage ../development/ocaml-modules/ocaml-gettext { };
