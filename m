From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] xfd: refactor & move to pkgs/by-name from xorg namespace
Date: Sat, 13 Dec 2025 14:43:03 +0000
Message-ID: <470447.patch.6ffaf747f7e9@nixpkgs.nixlore.dev>
In-Reply-To: <470447@nixpkgs.nixlore.dev>
References: <470447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/470447/commits/6ffaf747f7e9ec31676dba502b8e63cae0de6bd5
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

relevant changes:
- switch to gitlab source instead of release tarball
---
 pkgs/by-name/xf/xfd/package.nix               | 64 +++++++++++++++++++
 pkgs/servers/x11/xorg/default.nix             | 56 +---------------
 .../x11/xorg/generate-expr-from-tarballs.pl   |  2 +
 pkgs/servers/x11/xorg/overrides.nix           |  1 -
 pkgs/servers/x11/xorg/tarballs.list           |  1 -
 5 files changed, 68 insertions(+), 56 deletions(-)
 create mode 100644 pkgs/by-name/xf/xfd/package.nix

diff --git a/pkgs/by-name/xf/xfd/package.nix b/pkgs/by-name/xf/xfd/package.nix
new file mode 100644
index 000000000000..8c570195f841
--- /dev/null
+++ b/pkgs/by-name/xf/xfd/package.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitLab,
+  autoreconfHook,
+  pkg-config,
+  util-macros,
+  wrapWithXFileSearchPathHook,
+  fontconfig,
+  libxaw,
+  libxft,
+  libxkbfile,
+  libxmu,
+  libxrender,
+  libxt,
+  xorgproto,
+  nix-update-script,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xfd";
+  version = "1.1.4";
+
+  src = fetchFromGitLab {
+    domain = "gitlab.freedesktop.org";
+    group = "xorg";
+    owner = "app";
+    repo = "xfd";
+    tag = "xfd-${finalAttrs.version}";
+    hash = "sha256-8kkoJILNlVgDIV029mF3err6es5V001FQqUnTtD9/LQ=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    autoreconfHook
+    pkg-config
+    util-macros
+    wrapWithXFileSearchPathHook
+  ];
+
+  buildInputs = [
+    fontconfig
+    libxaw
+    libxft
+    libxkbfile
+    libxmu
+    libxrender
+    libxt
+    xorgproto
+  ];
+
+  installFlags = [ "appdefaultdir=$out/share/X11/app-defaults" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version-regex=xfd-(.*)" ]; };
+
+  meta = {
+    description = "X font display utility, using either the X11 core protocol or libXft2.";
+    homepage = "https://gitlab.freedesktop.org/xorg/app/xfd";
+    license = lib.licenses.mitOpenGroup;
+    mainProgram = "xfd";
+    maintainers = [ ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/servers/x11/xorg/default.nix b/pkgs/servers/x11/xorg/default.nix
index ef688de14a5c..7216a958aa27 100644
--- a/pkgs/servers/x11/xorg/default.nix
+++ b/pkgs/servers/x11/xorg/default.nix
@@ -127,6 +127,7 @@
   xdriinfo,
   xev,
   xeyes,
+  xfd,
   xfontsel,
   xfsinfo,
   xgamma,
@@ -208,6 +209,7 @@ self: with self; {
     xdriinfo
     xev
     xeyes
+    xfd
     xfontsel
     xfsinfo
     xgamma
@@ -2112,60 +2114,6 @@ self: with self; {
     })
   ) { };
 
-  # THIS IS A GENERATED FILE.  DO NOT EDIT!
-  xfd = callPackage (
-    {
-      stdenv,
-      pkg-config,
-      fetchurl,
-      libxkbfile,
-      fontconfig,
-      libXaw,
-      libXft,
-      libXmu,
-      xorgproto,
-      libXrender,
-      libXt,
-      gettext,
-      wrapWithXFileSearchPathHook,
-      testers,
-    }:
-    stdenv.mkDerivation (finalAttrs: {
-      pname = "xfd";
-      version = "1.1.4";
-      builder = ./builder.sh;
-      src = fetchurl {
-        url = "mirror://xorg/individual/app/xfd-1.1.4.tar.xz";
-        sha256 = "1zbnj0z28dx2rm2h7pjwcz7z1jnl28gz0v9xn3hs2igxcvxhyiym";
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
-        libxkbfile
-        fontconfig
-        libXaw
-        libXft
-        libXmu
-        xorgproto
-        libXrender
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
index 9e728e367ba2..dad0c4c05a84 100755
--- a/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
+++ b/pkgs/servers/x11/xorg/generate-expr-from-tarballs.pl
@@ -459,6 +459,7 @@ print OUT <<EOF;
   xdriinfo,
   xev,
   xeyes,
+  xfd,
   xfontsel,
   xfsinfo,
   xgamma,
@@ -540,6 +541,7 @@ self: with self; {
     xdriinfo
     xev
     xeyes
+    xfd
     xfontsel
     xfsinfo
     xgamma
diff --git a/pkgs/servers/x11/xorg/overrides.nix b/pkgs/servers/x11/xorg/overrides.nix
index b2e12c892a50..cf07fa30ca15 100644
--- a/pkgs/servers/x11/xorg/overrides.nix
+++ b/pkgs/servers/x11/xorg/overrides.nix
@@ -421,7 +421,6 @@ self: super:
     ];
   });
 
-  xfd = addMainProgram super.xfd { };
   xfs = addMainProgram super.xfs { };
   xinput = addMainProgram super.xinput { };
   xkbevd = addMainProgram super.xkbevd { };
diff --git a/pkgs/servers/x11/xorg/tarballs.list b/pkgs/servers/x11/xorg/tarballs.list
index b302284dabdc..b17dcf967987 100644
--- a/pkgs/servers/x11/xorg/tarballs.list
+++ b/pkgs/servers/x11/xorg/tarballs.list
@@ -1,4 +1,3 @@
-mirror://xorg/individual/app/xfd-1.1.4.tar.xz
 mirror://xorg/individual/app/xfs-1.2.2.tar.xz
 mirror://xorg/individual/app/xinit-1.4.4.tar.xz
 mirror://xorg/individual/app/xinput-1.6.4.tar.xz
