From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] setxkbmap: refactor & move to pkgs/by-name from xorg namespace
Date: Sat, 22 Nov 2025 23:53:15 +0000
Message-ID: <464137.patch.16b2c2383184@nixpkgs.nixlore.dev>
In-Reply-To: <464137@nixpkgs.nixlore.dev>
References: <464137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/464137/commits/16b2c23831849ad46c45a351980b4f86d88ca64f
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant changes:
- switch from release tarball to gitlab source
- use configureFlags to specify the xkeyboard location instead of linking
  them to the output manually
- don't link the manpage from xkeyboard-config
---
 pkgs/by-name/se/setxkbmap/package.nix         | 58 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 40 +------------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           | 11 ----
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 62 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/se/setxkbmap/package.nix

diff --git a/pkgs/by-name/se/setxkbmap/package.nix b/pkgs/by-name/se/setxkbmap/package.nix
new file mode 100644
index 000000000000..0b487e787508
--- /dev/null
+++ b/pkgs/by-name/se/setxkbmap/package.nix
@@ -0,0 +1,58 @@
+# TODO: replace build system with meson next update
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  pkg-config,
+  util-macros,
+  autoreconfHook,
+  libx11,
+  libxkbfile,
+  libxrandr,
+  xkeyboard-config,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "setxkbmap";
+  version = "1.3.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "setxkbmap";
+    tag = "setxkbmap-${finalAttrs.version}";
+    hash = "sha256-eEh1rifV+XY5RuKbA3Rgn9vmQPnyWvSae/m5lZA3FGE=";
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
+    libx11
+    libxkbfile
+    libxrandr
+  ];
+
+  configureFlags = [ "--with-xkb-config-root=${xkeyboard-config}/etc/X11/xkb" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=setxkbmap-(.*)" ]; };
+
+  meta = {
+    description = "Set keymaps, layouts, and options via the X Keyboard Extension (XKB)";
+    longDescription = ''
+      setxkbmap is an X11 client to change the keymaps in the X server for a specified keyboard to
+      use the layout determined by the options listed on the command line.
+    '';
+    homepage = "https://gitlab.freedesktop.org/xorg/app/setxkbmap";
+    license = lib.licenses.hpnd;
+    mainProgram = "setxkbmap";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index ffd415af4c72..a12975f71115 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -104,6 +104,7 @@
   oclock,
   pixman,
   sessreg,
+  setxkbmap,
   smproxy,
   tab-window-manager,
   transset,
@@ -182,6 +183,7 @@ self: with self; {
     oclock
     pixman
     sessreg
+    setxkbmap
     smproxy
     transset
     viewres
@@ -352,44 +354,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  setxkbmap = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      libX11,
-      libxkbfile,
-      libXrandr,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "setxkbmap";
-      version = "1.3.4";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/app/setxkbmap-1.3.4.tar.xz";
-        sha256 = "1pps0x66512y3f7v6xgnb6gjbllsgi4q5zxmjcdiv60fsia8b3dy";
-      };
-      hardeningDisable = [
-        "bindnow"
-        "relro"
-      ];
-      strictDeps = true;
-      nativeBuildInputs = [ pkg-config ];
-      buildInputs = [
-        libX11
-        libxkbfile
-        libXrandr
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
   xclock = callPackage (
     {
diff --git a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
index 9ea1cb5c3510..070ce5d76e3f 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -435,6 +435,7 @@ print OUT <<EOF;
   oclock,
   pixman,
   sessreg,
+  setxkbmap,
   smproxy,
   tab-window-manager,
   transset,
@@ -513,6 +514,7 @@ self: with self; {
     oclock
     pixman
     sessreg
+    setxkbmap
     smproxy
     transset
     viewres
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index 75bf3dd00ba1..1950039c10d5 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -147,17 +147,6 @@ self: super:
     };
   });
 
-  setxkbmap = super.setxkbmap.overrideAttrs (attrs: {
-    postInstall = ''
-      mkdir -p $out/share/man/man7
-      ln -sfn ${xorg.xkeyboardconfig}/etc/X11 $out/share/X11
-      ln -sfn ${xorg.xkeyboardconfig}/share/man/man7/xkeyboard-config.7.gz $out/share/man/man7
-    '';
-    meta = attrs.meta // {
-      mainProgram = "setxkbmap";
-    };
-  });
-
   xf86inputevdev = super.xf86inputevdev.overrideAttrs (attrs: {
     outputs = [
       "out"
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index d92905d4d8d3..a20e50ffdc12 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -1,4 +1,3 @@
-mirror://xorg/individual/app/setxkbmap-1.3.4.tar.xz
 mirror://xorg/individual/app/xclock-1.1.1.tar.xz
 mirror://xorg/individual/app/xdm-1.1.17.tar.xz
 mirror://xorg/individual/app/xdpyinfo-1.3.4.tar.xz
