From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] xfontsel: 1.0.6 -> 1.1.1 & refactor; xorg.xfontsel: drop and alias to top-level xfontsel
Date: Fri, 22 Aug 2025 23:44:52 +0000
Message-ID: <436017.patch.9dcebc5e97ec@nixpkgs.nixlore.dev>
In-Reply-To: <436017@nixpkgs.nixlore.dev>
References: <436017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436017/commits/9dcebc5e97ecd575208620a3cc40a0c3c02207af
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the license change from smlnj to hpnd is because of
https://github.com/spdx/license-list-XML/issues/2758
the spdx license checker tool wrongly recognizes hpnd licenses as smlnj
---
 pkgs/by-name/xf/xfontsel/package.nix          | 73 +++++++++++--------
 pkgs/servers/x11/xorg/default.nix             | 50 +------------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           |  1 -
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 46 insertions(+), 81 deletions(-)

diff --git a/pkgs/by-name/xf/xfontsel/package.nix b/pkgs/by-name/xf/xfontsel/package.nix
index 0b01c7f0cfc6..40197dd67eaf 100644
--- a/pkgs/by-name/xf/xfontsel/package.nix
+++ b/pkgs/by-name/xf/xfontsel/package.nix
@@ -1,57 +1,68 @@
-# This program used to come with xorg releases, but now I could only find it
-# at https://www.x.org/releases/individual/.
-# That is why this expression is not inside pkgs.xorg
-
 {
   lib,
   stdenv,
   fetchurl,
-  makeWrapper,
-  xorg,
   pkg-config,
+  gettext,
+  wrapWithXFileSearchPathHook,
+  xorgproto,
+  libx11,
+  libxaw,
+  libxmu,
+  libxt,
+  writeScript,
 }:
-
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xfontsel";
-  version = "1.0.6";
+  version = "1.1.1";
 
   src = fetchurl {
-    url = "mirror://xorg/individual/app/xfontsel-${version}.tar.bz2";
-    sha256 = "0700lf6hx7dg88wq1yll7zjvf9gbwh06xff20yffkxb289y0pai5";
+    url = "mirror://xorg/individual/app/xfontsel-${finalAttrs.version}.tar.xz";
+    hash = "sha256-ekuGZYp3ASU+0P6KZkceVOTKy7pm1yePF1nTs6M6Ask=";
   };
 
   nativeBuildInputs = [
     pkg-config
-    makeWrapper
+    gettext
+    wrapWithXFileSearchPathHook
   ];
 
   buildInputs = [
-    xorg.libX11
-    xorg.libXaw
+    xorgproto
+    libx11
+    libxaw
+    libxmu
+    libxt
   ];
 
-  # Without this, it gets Xmu as a dependency, but without rpath entry
-  NIX_LDFLAGS = "-lXmu";
+  installFlags = [ "appdefaultdir=$(out)/share/X11/app-defaults" ];
 
-  # This will not make xfontsel find its app-defaults, but at least the $out
-  # directory will contain them.
-  # hack: Copying the XFontSel app-defaults file to $HOME makes xfontsel work.
-  installPhase = ''
-    make install appdefaultdir=$out/share/X11/app-defaults
-    wrapProgram $out/bin/xfontsel \
-      --set XAPPLRESDIR $out/share/X11/app-defaults
-  '';
+  passthru = {
+    updateScript = writeScript "update-${finalAttrs.pname}" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p common-updater-scripts
+      version="$(list-directory-versions --pname ${finalAttrs.pname} \
+        --url https://xorg.freedesktop.org/releases/individual/app/ \
+        | sort -V | tail -n1)"
+      update-source-version ${finalAttrs.pname} "$version"
+    '';
+  };
 
-  meta = with lib; {
-    homepage = "https://www.x.org/";
+  meta = {
     description = "Allows testing the fonts available in an X server";
-    mainProgram = "xfontsel";
-    license = with licenses; [
+    longDescription = ''
+      xfontsel provides a simple way to display the X11 core protocol fonts known to your X server,
+      examine samples of each, and retrieve the X Logical Font Description ("XLFD") full name for a
+      font.
+    '';
+    homepage = "https://gitlab.freedesktop.org/xorg/app/xfontsel";
+    license = with lib.licenses; [
       x11
-      smlnj
+      hpnd
       mit
     ];
+    mainProgram = "xfontsel";
     maintainers = [ ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index ca8e9aeada03..b408999ec322 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -61,6 +61,7 @@
   xcursor-themes,
   xdriinfo,
   xev,
+  xfontsel,
   xfsinfo,
   xkeyboard-config,
   xlsatoms,
@@ -105,6 +106,7 @@ self: with self; {
     xcursorgen
     xdriinfo
     xev
+    xfontsel
     xfsinfo
     xlsatoms
     xlsclients
@@ -4938,54 +4940,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  xfontsel = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      libX11,
-      libXaw,
-      libXmu,
-      xorgproto,
-      libXt,
-      gettext,
-      wrapWithXFileSearchPathHook,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "xfontsel";
-      version = "1.1.1";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/app/xfontsel-1.1.1.tar.xz";
-        sha256 = "1j827aiv7lsr2y7jgmv6pb5wmr2l3r3nd2pys0z2a0bpi9jqcjvs";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [
-        pkg-config
-        gettext
-        wrapWithXFileSearchPathHook
-      ];
-      buildInputs = [
-        libX11
-        libXaw
-        libXmu
-        xorgproto
-        libXt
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
   xfs = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index b964a96ac9a1..ae8fcc25b728 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -378,6 +378,7 @@ print OUT <<EOF;
   xcursor-themes,
   xdriinfo,
   xev,
+  xfontsel,
   xfsinfo,
   xkeyboard-config,
   xlsatoms,
@@ -422,6 +423,7 @@ self: with self; {
     xcursorgen
     xdriinfo
     xev
+    xfontsel
     xfsinfo
     xlsatoms
     xlsclients
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index d39e79fb3c75..76259606256e 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -952,7 +952,6 @@ self: super:
   });
 
   xfd = addMainProgram super.xfd { };
-  xfontsel = addMainProgram super.xfontsel { };
   xfs = addMainProgram super.xfs { };
   xgamma = addMainProgram super.xgamma { };
   xgc = addMainProgram super.xgc { };
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index 1dbc9fcd0c52..6f9f97f912dc 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -19,7 +19,6 @@ mirror://xorg/individual/app/xdm-1.1.17.tar.xz
 mirror://xorg/individual/app/xdpyinfo-1.3.4.tar.xz
 mirror://xorg/individual/app/xeyes-1.3.0.tar.xz
 mirror://xorg/individual/app/xfd-1.1.4.tar.xz
-mirror://xorg/individual/app/xfontsel-1.1.1.tar.xz
 mirror://xorg/individual/app/xfs-1.2.2.tar.xz
 mirror://xorg/individual/app/xgamma-1.0.7.tar.xz
 mirror://xorg/individual/app/xgc-1.0.6.tar.xz
