From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] fonttosfnt: refactor & move to pkgs/by-name from xorg namespace
Date: Sat, 22 Nov 2025 23:53:12 +0000
Message-ID: <464137.patch.adc7003bc989@nixpkgs.nixlore.dev>
In-Reply-To: <464137@nixpkgs.nixlore.dev>
References: <464137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464137/commits/adc7003bc9893e2d9b90233846685c944ea21914
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant changes:
- switch to gitlab source
---
 pkgs/by-name/fo/fonttosfnt/package.nix        | 53 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 40 +-------------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           |  7 ---
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 57 insertions(+), 46 deletions(-)
 create mode 100644 pkgs/by-name/fo/fonttosfnt/package.nix

diff --git a/pkgs/by-name/fo/fonttosfnt/package.nix b/pkgs/by-name/fo/fonttosfnt/package.nix
new file mode 100644
index 000000000000..f7228391f4f9
--- /dev/null
+++ b/pkgs/by-name/fo/fonttosfnt/package.nix
@@ -0,0 +1,53 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  util-macros,
+  autoreconfHook,
+  libfontenc,
+  freetype,
+  xorgproto,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "fonttosfnt";
+  version = "1.2.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "fonttosfnt";
+    tag = "fonttosfnt-${finalAttrs.version}";
+    hash = "sha256-DPPouSLsPurJ7fscxraF9HEYENbuCvZcxZ44bBY7ytU=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    util-macros
+    autoreconfHook
+  ];
+
+  buildInputs = [
+    libfontenc
+    freetype
+    xorgproto
+  ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=fonttosfnt-(.*)" ]; };
+
+  meta = {
+    description = "Wraps a set of bdf or pcf bitmap fonts in a sfnt (TrueType or OpenType) wrapper";
+    homepage = "https://gitlab.freedesktop.org/xorg/app/fonttosfnt";
+    license = lib.licenses.mit;
+    mainProgram = "fonttosfnt";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+    # something about missing `gzgetc` `gzopen` and `gzclose`
+    # works on pkgsMusl so definitely a static problem
+    broken = stdenv.hostPlatform.isStatic;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index e9259ed1f794..9d128c48f9b8 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -39,6 +39,7 @@
   font-screen-cyrillic,
   font-sony-misc,
   font-sun-misc,
+  fonttosfnt,
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
@@ -159,6 +160,7 @@ self: with self; {
     bdftopcf
     bitmap
     editres
+    fonttosfnt
     gccmakedep
     ico
     imake
@@ -306,44 +308,6 @@ self: with self; {
   xorgdocs = xorg-docs;
   xorgsgmldoctools = xorg-sgml-doctools;
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  fonttosfnt = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      libfontenc,
-      freetype,
-      xorgproto,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "fonttosfnt";
-      version = "1.2.4";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/app/fonttosfnt-1.2.4.tar.xz";
-        sha256 = "0wk3fs038sh2sl1sqayzfjvygmcdp903qa1pd3aankxrgzv3b5i4";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [
-        libfontenc
-        freetype
-        xorgproto
-      ];
-      passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-      meta = {
-        pkgConfigModules = [ ];
-        platforms = lib.platforms.unix;
-      };
-    })
-  ) { };
-
   # THIS IS A GENERATED FILE.  DO NOT EDIT!
   iceauth = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 4989131c3bdb..0a09027cd14f 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -370,6 +370,7 @@ print OUT <<EOF;
   font-screen-cyrillic,
   font-sony-misc,
   font-sun-misc,
+  fonttosfnt,
   font-util,
   font-winitzki-cyrillic,
   font-xfree86-type1,
@@ -490,6 +491,7 @@ self: with self; {
     bdftopcf
     bitmap
     editres
+    fonttosfnt
     gccmakedep
     ico
     imake
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 951cadb061b9..1e54c1425530 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -113,13 +113,6 @@ self: super:
       )
   ) { };
 
-  fonttosfnt = super.fonttosfnt.overrideAttrs (attrs: {
-    meta = attrs.meta // {
-      license = lib.licenses.mit;
-      mainProgram = "fonttosfnt";
-    };
-  });
-
   iceauth = addMainProgram super.iceauth { };
 
   mkfontdir = xorg.mkfontscale;
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index 3e9d7dc90aaa..dd2a887a7504 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -1,4 +1,3 @@
-mirror://xorg/individual/app/fonttosfnt-1.2.4.tar.xz
 mirror://xorg/individual/app/iceauth-1.0.10.tar.xz
 mirror://xorg/individual/app/oclock-1.0.6.tar.xz
 mirror://xorg/individual/app/setxkbmap-1.3.4.tar.xz
