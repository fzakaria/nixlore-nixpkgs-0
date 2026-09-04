From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rox-filer: drop
Date: Fri, 04 Sep 2026 20:49:39 +0000
Message-ID: <560005.patch.5a177b3f0993@nixpkgs.nixlore.dev>
In-Reply-To: <560005@nixpkgs.nixlore.dev>
References: <560005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560005/commits/5a177b3f0993f80b23b4a9fad5fcfb3649eadcbc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rox-filer/package.nix         | 111 ------------------
 .../rox-filer-2.11-in-source-build.patch      |  16 ---
 pkgs/top-level/aliases.nix                    |   1 +
 3 files changed, 1 insertion(+), 127 deletions(-)
 delete mode 100644 pkgs/by-name/ro/rox-filer/package.nix
 delete mode 100644 pkgs/by-name/ro/rox-filer/rox-filer-2.11-in-source-build.patch

diff --git a/pkgs/by-name/ro/rox-filer/package.nix b/pkgs/by-name/ro/rox-filer/package.nix
deleted file mode 100644
index 38691d8cc796..000000000000
--- a/pkgs/by-name/ro/rox-filer/package.nix
+++ /dev/null
@@ -1,111 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  fetchpatch,
-  pkg-config,
-  wrapGAppsHook3,
-  libxml2,
-  gtk2,
-  libsm,
-  shared-mime-info,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "rox-filer";
-  version = "2.11";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/rox/rox-filer-${finalAttrs.version}.tar.bz2";
-    sha256 = "a929bd32ee18ef7a2ed48b971574574592c42e34ae09f36604bf663d7c101ba8";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-    wrapGAppsHook3
-  ];
-  buildInputs = [
-    libxml2
-    gtk2
-    shared-mime-info
-    libsm
-  ];
-
-  env = {
-    NIX_LDFLAGS = "-lm";
-    NIX_CFLAGS_COMPILE = "-fpermissive";
-  };
-
-  patches = [
-    ./rox-filer-2.11-in-source-build.patch
-    # Pull upstream fix for -fno-common toolchains like upstream gcc-10:
-    #   https://github.com/rox-desktop/rox-filer/pull/15
-    (fetchpatch {
-      name = "fno-common.patch";
-      url = "https://github.com/rox-desktop/rox-filer/commit/86b0bb9144186d51ea9b898905111bd8b143b552.patch";
-      sha256 = "1csyx229i09p00lbdlkdqdhn3x2lb5zby1h9rkjgzlr2qz74gc69";
-    })
-  ];
-
-  # go to the source directory after unpacking the sources
-  sourceRoot = "rox-filer-${finalAttrs.version}/ROX-Filer";
-
-  # account for 'setSourceRoot' offset
-  patchFlags = [ "-p2" ];
-
-  # patch the main.c to disable the lookup of the APP_DIR environment variable,
-  # which is used to lookup the location for certain images when rox-filer
-  # starts; rather override the location with an absolute path to the directory
-  # where images are stored to prevent having to use a wrapper, which sets the
-  # APP_DIR environment variable prior to starting rox-filer
-  preConfigure = ''
-    sed -i -e "s:g_strdup(getenv(\"APP_DIR\")):\"$out\":" src/main.c
-    mkdir build
-    cd build
-  '';
-
-  configureScript = "../src/configure";
-
-  installPhase = ''
-    mkdir -p "$out"
-    cd ..
-    cp -av Help Messages Options.xml ROX images style.css .DirIcon "$out"
-
-    # create the man/ directory, which will be moved from $out to share/ in the fixup phase
-    mkdir "$out/man/"
-    cp -av ../rox.1 "$out/man/"
-
-    # the main executable
-    mkdir "$out/bin/"
-    cp -v ROX-Filer "$out/bin/rox"
-
-    # mime types
-    mkdir -p "$out/ROX/MIME"
-    cd "$out/ROX/MIME"
-    ln -sv text-x-{diff,patch}.png
-    ln -sv application-x-font-{afm,type1}.png
-    ln -sv application-xml{,-dtd}.png
-    ln -sv application-xml{,-external-parsed-entity}.png
-    ln -sv application-{,rdf+}xml.png
-    ln -sv application-x{ml,-xbel}.png
-    ln -sv application-{x-shell,java}script.png
-    ln -sv application-x-{bzip,xz}-compressed-tar.png
-    ln -sv application-x-{bzip,lzma}-compressed-tar.png
-    ln -sv application-x-{bzip-compressed-tar,lzo}.png
-    ln -sv application-x-{bzip,xz}.png
-    ln -sv application-x-{gzip,lzma}.png
-    ln -sv application-{msword,rtf}.png
-  '';
-
-  meta = {
-    description = "Fast, lightweight, gtk2 file manager";
-    mainProgram = "rox";
-    homepage = "http://rox.sourceforge.net/desktop";
-    license = with lib.licenses; [
-      gpl2
-      lgpl2
-    ];
-    platforms = lib.platforms.linux;
-    maintainers = [ lib.maintainers.eleanor ];
-  };
-})
diff --git a/pkgs/by-name/ro/rox-filer/rox-filer-2.11-in-source-build.patch b/pkgs/by-name/ro/rox-filer/rox-filer-2.11-in-source-build.patch
deleted file mode 100644
index c68bba7ec6cf..000000000000
--- a/pkgs/by-name/ro/rox-filer/rox-filer-2.11-in-source-build.patch
+++ /dev/null
@@ -1,16 +0,0 @@
---- a/Rox-Filer/src/configure	2011-10-09 16:32:14.000000000 +0200
-+++ b/Rox-Filer/src/configure	2016-03-20 09:26:31.640891863 +0100
-@@ -2132,13 +2132,6 @@
- 
- 
- ac_config_headers="$ac_config_headers config.h"
--
--
-- if [ -f configure ]; then
--	as_fn_error $? "Please run configure from the build directory (try ../AppRun --compile)" "$LINENO" 5
--	exit 1
--fi
--
- ac_ext=c
- ac_cpp='$CPP $CPPFLAGS'
- ac_compile='$CC -c $CFLAGS $CPPFLAGS conftest.$ac_ext >&5'
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 44de38746b5b..d4faaef88beb 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -2213,6 +2213,7 @@ mapAliases {
   rote = throw "rote has been removed due to lack of upstream maintenance"; # Added 2025-09-10
   rott = throw "'rott' has been dropped in favor of its maintained fork 'taradino'"; # Added 2026-01-25
   rott-shareware = throw "'rott-shareware' has been dropped in favor of its maintained fork 'taradino-shareware'"; # Added 2026-01-25
+  rox-filer = throw "'rox-filer' has been dropped due to lack of upstream maintenance"; # Added 2026-09-04
   rpPPPoE = warnAlias "'rpPPPoE' has been renamed to 'rp-pppoe'" rp-pppoe; # Added 2026-02-12
   rquickshare-legacy = throw "The legacy version depends on insecure package libsoup2, please use the main version"; # Added 2025-10-09
   rr-unstable = throw "'rr-unstable' has been renamed to/replaced by 'rr'"; # Converted to throw 2025-10-27
