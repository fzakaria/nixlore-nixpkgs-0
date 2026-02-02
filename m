From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/17] lilypond{,-unstable,-with-fonts}: refactor and move to pkgs/by-name
Date: Mon, 02 Feb 2026 01:31:00 +0000
Message-ID: <486114.patch.311ab4c2263b@nixpkgs.nixlore.dev>
In-Reply-To: <486114@nixpkgs.nixlore.dev>
References: <486114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486114/commits/311ab4c2263b4727643cfa59fb836ca127308c1c
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

especially refactor updateScript

this shouldn't create any rebuilds
---
 pkgs/by-name/li/lilypond-unstable/package.nix |  25 +++
 .../li/lilypond-with-fonts/package.nix        |  32 ++++
 pkgs/by-name/li/lilypond/package.nix          | 153 ++++++++++++++++++
 pkgs/misc/lilypond/default.nix                | 150 -----------------
 pkgs/misc/lilypond/unstable.nix               |  21 ---
 pkgs/misc/lilypond/update.sh                  |  25 ---
 pkgs/misc/lilypond/with-fonts.nix             |  28 ----
 pkgs/top-level/all-packages.nix               |  11 +-
 8 files changed, 211 insertions(+), 234 deletions(-)
 create mode 100644 pkgs/by-name/li/lilypond-unstable/package.nix
 create mode 100644 pkgs/by-name/li/lilypond-with-fonts/package.nix
 create mode 100644 pkgs/by-name/li/lilypond/package.nix
 delete mode 100644 pkgs/misc/lilypond/default.nix
 delete mode 100644 pkgs/misc/lilypond/unstable.nix
 delete mode 100755 pkgs/misc/lilypond/update.sh
 delete mode 100644 pkgs/misc/lilypond/with-fonts.nix

diff --git a/pkgs/by-name/li/lilypond-unstable/package.nix b/pkgs/by-name/li/lilypond-unstable/package.nix
new file mode 100644
index 000000000000..1fe01def478a
--- /dev/null
+++ b/pkgs/by-name/li/lilypond-unstable/package.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchzip,
+  lilypond,
+  writeScript,
+}:
+
+lilypond.overrideAttrs (
+  finalAttrs: prevAttrs: {
+    version = "2.25.32";
+
+    src = fetchzip {
+      url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor finalAttrs.version}/lilypond-${finalAttrs.version}.tar.gz";
+      hash = "sha256-j7Avb9WSy27yQCak3KV7OB24M+T76b/tLcLoINLSEbo=";
+    };
+
+    passthru.updateScript = writeScript "update-lilypond-unstable" ''
+      #!/usr/bin/env nix-shell
+      #!nix-shell -i bash -p common-updater-scripts curl
+      version="$(curl -s 'https://gitlab.com/lilypond/lilypond/-/raw/master/VERSION' | grep 'VERSION_DEVEL=' | cut -d= -f2)"
+      update-source-version lilypond-unstable "$version" \
+         --file=pkgs/by-name/li/lilypond-unstable/package.nix
+    '';
+  }
+)
diff --git a/pkgs/by-name/li/lilypond-with-fonts/package.nix b/pkgs/by-name/li/lilypond-with-fonts/package.nix
new file mode 100644
index 000000000000..8c4f2c902a89
--- /dev/null
+++ b/pkgs/by-name/li/lilypond-with-fonts/package.nix
@@ -0,0 +1,32 @@
+{
+  lib,
+  symlinkJoin,
+  makeWrapper,
+  lilypond,
+  openlilylib-fonts,
+}:
+
+lib.appendToName "with-fonts" (symlinkJoin {
+  inherit (lilypond)
+    pname
+    outputs
+    version
+    meta
+    ;
+
+  paths = [
+    lilypond
+  ]
+  # relevant for lilypond-unstable-with-fonts
+  ++ (openlilylib-fonts.override { inherit lilypond; }).all;
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postBuild = ''
+    for p in $out/bin/*; do
+      wrapProgram "$p" --set LILYPOND_DATADIR "$out/share/lilypond/${lilypond.version}"
+    done
+
+    ln -s ${lilypond.man} $man
+  '';
+})
diff --git a/pkgs/by-name/li/lilypond/package.nix b/pkgs/by-name/li/lilypond/package.nix
new file mode 100644
index 000000000000..c81b8a6df53d
--- /dev/null
+++ b/pkgs/by-name/li/lilypond/package.nix
@@ -0,0 +1,153 @@
+{
+  stdenv,
+  lib,
+  fetchzip,
+  ghostscript,
+  texinfo,
+  imagemagick,
+  texi2html,
+  extractpdfmark,
+  guile,
+  python3,
+  gettext,
+  glib,
+  gmp,
+  flex,
+  perl,
+  bison,
+  pkg-config,
+  autoreconfHook,
+  dblatex,
+  fontconfig,
+  freetype,
+  pango,
+  fontforge,
+  help2man,
+  freefont_ttf,
+  makeFontsConf,
+  makeWrapper,
+  t1utils,
+  boehmgc,
+  rsync,
+  coreutils,
+  texliveSmall,
+  tex ? texliveSmall.withPackages (
+    ps: with ps; [
+      epsf
+      fontinst
+      fontware
+      lh
+      metafont
+    ]
+  ),
+  writeScript,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "lilypond";
+  version = "2.24.4";
+  outputs = [
+    "out"
+    "man"
+  ];
+
+  src = fetchzip {
+    url = "http://lilypond.org/download/sources/v${lib.versions.majorMinor finalAttrs.version}/lilypond-${finalAttrs.version}.tar.gz";
+    hash = "sha256-UYdORvodrVchxslOxpMiXrAh7DtB9sWp9yqZU/jeB9Y=";
+  };
+
+  postInstall = ''
+    for f in "$out/bin/"*; do
+        # Override default argv[0] setting so LilyPond can find
+        # its Scheme libraries.
+        wrapProgram "$f" \
+          --set GUILE_AUTO_COMPILE 0 \
+          --prefix PATH : "${
+            lib.makeBinPath [
+              ghostscript
+              coreutils
+              (placeholder "out")
+            ]
+          }" \
+          --argv0 "$f"
+    done
+  '';
+
+  preConfigure = ''
+    substituteInPlace scripts/build/mf2pt1.pl \
+      --replace-fail "mem=mf2pt1" "mem=$PWD/mf/mf2pt1"
+  '';
+
+  strictDeps = true;
+
+  depsBuildBuild = [
+    pkg-config
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    bison
+    dblatex
+    extractpdfmark
+    flex # for flex binary
+    fontconfig
+    fontforge
+    gettext
+    ghostscript
+    guile
+    help2man
+    imagemagick
+    makeWrapper
+    perl
+    pkg-config
+    python3
+    rsync
+    t1utils
+    tex
+    texi2html
+    texinfo
+  ];
+
+  buildInputs = [
+    boehmgc
+    flex # FlexLexer.h
+    freetype
+    glib
+    gmp
+    pango
+  ];
+
+  autoreconfPhase = "NOCONFIGURE=1 sh autogen.sh";
+
+  enableParallelBuilding = true;
+
+  passthru.updateScript = writeScript "update-lilypond" ''
+    #!/usr/bin/env nix-shell
+    #!nix-shell -i bash -p common-updater-scripts curl
+    version="$(curl -s 'https://gitlab.com/lilypond/lilypond/-/raw/master/VERSION' | grep 'VERSION_STABLE=' | cut -d= -f2)"
+    update-source-version lilypond "$version"
+  '';
+
+  # documentation makefile uses "out" for different purposes, hence we explicitly set it to an empty string
+  makeFlags = [ "out=" ];
+
+  meta = {
+    description = "Music typesetting system";
+    homepage = "https://lilypond.org/";
+    license = with lib.licenses; [
+      gpl3Plus # most code
+      gpl3Only # ly/articulate.ly
+      fdl13Plus # docs
+      ofl # mf/
+    ];
+    maintainers = with lib.maintainers; [
+      marcweber
+      yurrriq
+    ];
+    platforms = lib.platforms.all;
+  };
+
+  FONTCONFIG_FILE = lib.optional stdenv.hostPlatform.isDarwin (makeFontsConf {
+    fontDirectories = [ freefont_ttf ];
+  });
+})
diff --git a/pkgs/misc/lilypond/default.nix b/pkgs/misc/lilypond/default.nix
deleted file mode 100644
index 9bd6351bd2b1..000000000000
--- a/pkgs/misc/lilypond/default.nix
+++ /dev/null
@@ -1,150 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchzip,
-  ghostscript,
-  texinfo,
-  imagemagick,
-  texi2html,
-  extractpdfmark,
-  guile,
-  python3,
-  gettext,
-  glib,
-  gmp,
-  flex,
-  perl,
-  bison,
-  pkg-config,
-  autoreconfHook,
-  dblatex,
-  fontconfig,
-  freetype,
-  pango,
-  fontforge,
-  help2man,
-  freefont_ttf,
-  makeFontsConf,
-  makeWrapper,
-  t1utils,
-  boehmgc,
-  rsync,
-  coreutils,
-  texliveSmall,
-  tex ? texliveSmall.withPackages (
-    ps: with ps; [
-      epsf
-      fontinst
-      fontware
-      lh
-      metafont
-    ]
-  ),
-}:
-
-stdenv.mkDerivation rec {
-  pname = "lilypond";
-  version = "2.24.4";
-  outputs = [
-    "out"
-    "man"
-  ];
-
-  src = fetchzip {
-    url = "http://lilypond.org/download/sources/v${lib.versions.majorMinor version}/lilypond-${version}.tar.gz";
-    hash = "sha256-UYdORvodrVchxslOxpMiXrAh7DtB9sWp9yqZU/jeB9Y=";
-  };
-
-  postInstall = ''
-    for f in "$out/bin/"*; do
-        # Override default argv[0] setting so LilyPond can find
-        # its Scheme libraries.
-        wrapProgram "$f" \
-          --set GUILE_AUTO_COMPILE 0 \
-          --prefix PATH : "${
-            lib.makeBinPath [
-              ghostscript
-              coreutils
-              (placeholder "out")
-            ]
-          }" \
-          --argv0 "$f"
-    done
-  '';
-
-  preConfigure = ''
-    substituteInPlace scripts/build/mf2pt1.pl \
-      --replace-fail "mem=mf2pt1" "mem=$PWD/mf/mf2pt1"
-  '';
-
-  strictDeps = true;
-
-  depsBuildBuild = [
-    pkg-config
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    bison
-    dblatex
-    extractpdfmark
-    flex # for flex binary
-    fontconfig
-    fontforge
-    gettext
-    ghostscript
-    guile
-    help2man
-    imagemagick
-    makeWrapper
-    perl
-    pkg-config
-    python3
-    rsync
-    t1utils
-    tex
-    texi2html
-    texinfo
-  ];
-
-  buildInputs = [
-    boehmgc
-    flex # FlexLexer.h
-    freetype
-    glib
-    gmp
-    pango
-  ];
-
-  autoreconfPhase = "NOCONFIGURE=1 sh autogen.sh";
-
-  enableParallelBuilding = true;
-
-  passthru.updateScript = {
-    command = [ ./update.sh ];
-    supportedFeatures = [ "commit" ];
-  };
-
-  # documentation makefile uses "out" for different purposes, hence we explicitly set it to an empty string
-  makeFlags = [ "out=" ];
-
-  meta = {
-    description = "Music typesetting system";
-    homepage = "https://lilypond.org/";
-    license = with lib.licenses; [
-      gpl3Plus # most code
-      gpl3Only # ly/articulate.ly
-      fdl13Plus # docs
-      ofl # mf/
-    ];
-    maintainers = with lib.maintainers; [
-      marcweber
-      yurrriq
-    ];
-    platforms = lib.platforms.all;
-  };
-
-  FONTCONFIG_FILE = lib.optional stdenv.hostPlatform.isDarwin (makeFontsConf {
-    fontDirectories = [ freefont_ttf ];
-  });
-}
diff --git a/pkgs/misc/lilypond/unstable.nix b/pkgs/misc/lilypond/unstable.nix
deleted file mode 100644
index 2e81140eb681..000000000000
--- a/pkgs/misc/lilypond/unstable.nix
+++ /dev/null
@@ -1,21 +0,0 @@
-{
-  lib,
-  fetchzip,
-  lilypond,
-}:
-
-lilypond.overrideAttrs (oldAttrs: rec {
-  version = "2.25.32";
-  src = fetchzip {
-    url = "https://lilypond.org/download/sources/v${lib.versions.majorMinor version}/lilypond-${version}.tar.gz";
-    hash = "sha256-j7Avb9WSy27yQCak3KV7OB24M+T76b/tLcLoINLSEbo=";
-  };
-
-  passthru.updateScript = {
-    command = [
-      ./update.sh
-      "unstable"
-    ];
-    supportedFeatures = [ "commit" ];
-  };
-})
diff --git a/pkgs/misc/lilypond/update.sh b/pkgs/misc/lilypond/update.sh
deleted file mode 100755
index 5d5f855dbd7c..000000000000
--- a/pkgs/misc/lilypond/update.sh
+++ /dev/null
@@ -1,25 +0,0 @@
-#!/usr/bin/env nix-shell
-#!nix-shell -I nixpkgs=./. -i bash -p curl gnused nix
-
-set -euo pipefail
-
-if [ $# -gt 0 ] && [ "$1" = "unstable" ]; then
-    ATTR="lilypond-unstable"
-    FILE="$(dirname "${BASH_SOURCE[@]}")/unstable.nix"
-    QUERY="VERSION_DEVEL="
-else
-    ATTR="lilypond"
-    FILE="$(dirname "${BASH_SOURCE[@]}")/default.nix"
-    QUERY="VERSION_STABLE="
-fi
-
-# update version
-PREV=$(nix eval --raw -f default.nix $ATTR.version)
-NEXT=$(curl -s 'https://gitlab.com/lilypond/lilypond/-/raw/master/VERSION' | grep "$QUERY" | cut -d= -f2)
-sed -i "s|$PREV|$NEXT|" "$FILE"
-echo "[{\"commitMessage\":\"$ATTR: $PREV -> $NEXT\"}]"
-
-# update hash
-PREV=$(nix eval --raw -f default.nix $ATTR.src.outputHash)
-NEXT=$(nix --extra-experimental-features nix-command hash to-sri --type sha256 $(nix-prefetch-url --type sha256 --unpack $(nix eval --raw -f default.nix $ATTR.src.url)))
-sed -i "s|$PREV|$NEXT|" "$FILE"
diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
deleted file mode 100644
index 95bb75318e05..000000000000
--- a/pkgs/misc/lilypond/with-fonts.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  lib,
-  symlinkJoin,
-  makeWrapper,
-  lilypond,
-  openlilylib-fonts,
-}:
-
-lib.appendToName "with-fonts" (symlinkJoin {
-  inherit (lilypond)
-    pname
-    outputs
-    version
-    meta
-    ;
-
-  paths = [ lilypond ] ++ openlilylib-fonts.all;
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postBuild = ''
-    for p in $out/bin/*; do
-      wrapProgram "$p" --set LILYPOND_DATADIR "$out/share/lilypond/${lilypond.version}"
-    done
-
-    ln -s ${lilypond.man} $man
-  '';
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index fbc504abb334..da5e22a493d4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12416,19 +12416,10 @@ with pkgs;
     ;
   kops = kops_1_33;
 
-  lilypond = callPackage ../misc/lilypond { };
-
-  lilypond-unstable = callPackage ../misc/lilypond/unstable.nix { };
-
-  lilypond-unstable-with-fonts = callPackage ../misc/lilypond/with-fonts.nix {
+  lilypond-unstable-with-fonts = lilypond-with-fonts.override {
     lilypond = lilypond-unstable;
-    openlilylib-fonts = openlilylib-fonts.override {
-      lilypond = lilypond-unstable;
-    };
   };
 
-  lilypond-with-fonts = callPackage ../misc/lilypond/with-fonts.nix { };
-
   openlilylib-fonts = recurseIntoAttrs (callPackage ../misc/lilypond/fonts.nix { });
 
   nixDependencies = recurseIntoAttrs (
