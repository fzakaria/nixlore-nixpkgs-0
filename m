From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] glibcLocales{,Utf8}: signal availability via `meta.platforms`, not `null`
Date: Tue, 20 Jan 2026 03:45:55 +0000
Message-ID: <481844.patch.9ef160dfcffa@nixpkgs.nixlore.dev>
In-Reply-To: <481844@nixpkgs.nixlore.dev>
References: <481844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481844/commits/9ef160dfcffaf7f0d473f1387730063f7bb446e3
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

several packages _happened_ to eval for musl, as a result of
stdenv.mkDerivation gracefully handling `null` in `buildInputs` et al.
it's not always clear whether that was desired, or incidental, but
i've made a best effort with this change to preserve that behavior by
moving `glibcLocales` into a conditional in these cases.
---
 .../installation-cd-graphical-calamares.nix   | 20 +++++----
 pkgs/applications/audio/mopidy/moped.nix      |  5 ++-
 pkgs/applications/audio/quodlibet/default.nix |  5 ++-
 .../instant-messengers/profanity/default.nix  |  4 +-
 .../build-fhsenv-bubblewrap/buildFHSEnv.nix   | 42 ++++++++++---------
 .../build-support/build-fhsenv-chroot/env.nix | 42 ++++++++++---------
 .../build-graalvm-native-image/default.nix    | 14 ++++---
 pkgs/build-support/fetchsvn/default.nix       |  2 +-
 pkgs/build-support/fetchzip/default.nix       | 15 ++++---
 pkgs/by-name/ar/argc/package.nix              |  2 +-
 pkgs/by-name/bl/blesh/package.nix             |  2 +
 pkgs/by-name/ca/castget/package.nix           |  4 +-
 pkgs/by-name/ca/casync/package.nix            |  4 +-
 pkgs/by-name/de/devenv/package.nix            |  3 +-
 pkgs/by-name/de/devpi-client/package.nix      |  5 ++-
 pkgs/by-name/dt/dtee/package.nix              |  2 +
 pkgs/by-name/ev/eventstore/package.nix        |  4 +-
 pkgs/by-name/fh/fheroes2/package.nix          |  4 +-
 pkgs/by-name/fi/file-roller/package.nix       |  4 +-
 pkgs/by-name/fi/fish/package.nix              |  4 +-
 pkgs/by-name/ge/geary/package.nix             |  2 +
 pkgs/by-name/gi/github-runner/package.nix     |  2 +-
 pkgs/by-name/gn/gnucash/package.nix           |  3 ++
 pkgs/by-name/gr/gramps/package.nix            |  4 +-
 pkgs/by-name/gs/gspeech/package.nix           |  5 ++-
 pkgs/by-name/gt/gtimelog/package.nix          |  5 ++-
 pkgs/by-name/gu/guix/package.nix              |  4 +-
 pkgs/by-name/ha/harlequin/package.nix         |  4 +-
 pkgs/by-name/ht/httpstat/package.nix          |  5 ++-
 pkgs/by-name/hy/hydra/package.nix             |  4 +-
 pkgs/by-name/i3/i3minator/package.nix         |  5 ++-
 pkgs/by-name/kh/khal/package.nix              |  4 +-
 pkgs/by-name/li/libaccounts-glib/package.nix  |  4 +-
 pkgs/by-name/li/libarchive/package.nix        |  6 ++-
 pkgs/by-name/li/libgudev/package.nix          |  4 +-
 pkgs/by-name/mi/minigalaxy/package.nix        | 14 ++++---
 pkgs/by-name/ms/msbuild/package.nix           |  2 +-
 pkgs/by-name/mu/mu/package.nix                |  2 +
 pkgs/by-name/ne/neovim-unwrapped/package.nix  |  4 +-
 pkgs/by-name/oc/ocrodjvu/package.nix          |  5 ++-
 pkgs/by-name/on/onnxruntime/package.nix       |  4 +-
 pkgs/by-name/op/opustags/package.nix          |  4 +-
 pkgs/by-name/py/pytrainer/package.nix         |  5 ++-
 pkgs/by-name/ra/rabbitmq-server/package.nix   |  2 +
 pkgs/by-name/te/telepathy-glib/package.nix    |  2 +-
 pkgs/by-name/to/tomlplusplus/package.nix      |  2 +-
 pkgs/by-name/to/topydo/package.nix            | 21 ++++++----
 pkgs/by-name/ts/tsduck/package.nix            |  4 +-
 pkgs/by-name/vi/vit/package.nix               |  5 ++-
 pkgs/by-name/xo/xonsh/unwrapped.nix           |  5 ++-
 pkgs/by-name/zu/zulip-term/package.nix        | 18 ++++----
 .../lomiri/development/geonames/default.nix   |  2 +-
 .../development/libusermetrics/default.nix    |  2 +
 pkgs/development/compilers/dotnet/vmr.nix     |  2 +-
 .../interpreters/octave/build-env.nix         |  3 +-
 pkgs/development/libraries/glibc/locales.nix  |  5 ++-
 .../development/perl-modules/Po4a/default.nix |  2 +
 .../python-modules/agate/default.nix          |  4 +-
 .../python-modules/ansible-runner/default.nix |  4 +-
 .../python-modules/autopep8/default.nix       |  5 ++-
 .../python-modules/babel/default.nix          |  5 ++-
 .../python-modules/beaker/default.nix         |  5 ++-
 .../python-modules/blessed/default.nix        |  2 +
 .../python-modules/cmd2/default.nix           |  4 +-
 .../python-modules/djmail/default.nix         |  5 ++-
 .../python-modules/dulwich/default.nix        |  5 ++-
 .../development/python-modules/fs/default.nix |  2 +-
 .../python-modules/junitparser/default.nix    |  3 ++
 .../python-modules/libarchive-c/default.nix   |  4 +-
 .../python-modules/mail-parser/default.nix    |  5 ++-
 .../python-modules/musicbrainzngs/default.nix |  5 ++-
 .../python-modules/natsort/default.nix        |  5 ++-
 .../python-modules/nbval/default.nix          |  5 ++-
 .../python-modules/nipype/default.nix         |  4 +-
 .../python-modules/pelican/default.nix        |  5 ++-
 .../python-modules/pweave/default.nix         |  3 ++
 .../python-modules/pyfaidx/default.nix        |  3 ++
 .../python-modules/pymatgen/default.nix       |  2 +
 .../python-modules/pypdf3/default.nix         |  5 ++-
 .../python-modules/pyspnego/default.nix       |  5 ++-
 .../python-bugzilla/default.nix               |  5 ++-
 .../python-modules/rainbowstream/default.nix  |  5 ++-
 .../python-modules/rpmfluff/default.nix       |  5 ++-
 .../python-modules/scikit-learn/default.nix   |  2 +
 .../python-modules/scrapy/default.nix         |  4 +-
 .../python-modules/seekpath/default.nix       |  5 ++-
 .../python-modules/sniffio/default.nix        |  5 ++-
 .../python-modules/sympy/default.nix          |  5 ++-
 .../python-modules/tensorflow/default.nix     |  4 +-
 .../python-modules/twisted/default.nix        |  2 +
 .../python-modules/typeguard/default.nix      |  5 ++-
 .../u-msgpack-python/default.nix              |  5 ++-
 .../python-modules/urwid/default.nix          |  5 ++-
 .../python-modules/whichcraft/default.nix     |  5 ++-
 .../development/tools/misc/texinfo/common.nix |  4 +-
 pkgs/os-specific/linux/systemd/default.nix    |  4 +-
 pkgs/servers/dict/wiktionary/default.nix      |  4 +-
 pkgs/shells/bash/5.nix                        | 16 ++++---
 pkgs/tools/text/gawk/gawkextlib.nix           |  4 +-
 pkgs/tools/text/gnugrep/default.nix           |  6 ++-
 pkgs/top-level/all-packages.nix               | 27 ++++--------
 101 files changed, 405 insertions(+), 180 deletions(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
index 097a4eca51d5..ddeb9b7588b2 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-calamares.nix
@@ -14,14 +14,18 @@ in
   # required for kpmcore to work correctly
   programs.partition-manager.enable = true;
 
-  environment.systemPackages = with pkgs; [
-    # Calamares for graphical installation
-    calamares-nixos
-    calamares-nixos-autostart
-    calamares-nixos-extensions
-    # Get list of locales
-    glibcLocales
-  ];
+  environment.systemPackages =
+    with pkgs;
+    [
+      # Calamares for graphical installation
+      calamares-nixos
+      calamares-nixos-autostart
+      calamares-nixos-extensions
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+      # Get list of locales
+      glibcLocales
+    ];
 
   # Support choosing from any locale
   i18n.supportedLocales = [ "all" ];
diff --git a/pkgs/applications/audio/mopidy/moped.nix b/pkgs/applications/audio/mopidy/moped.nix
index edf9877fcaf6..69cf10dbdc1a 100644
--- a/pkgs/applications/audio/mopidy/moped.nix
+++ b/pkgs/applications/audio/mopidy/moped.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   pythonPackages,
   fetchPypi,
   mopidy,
@@ -18,7 +19,9 @@ pythonPackages.buildPythonApplication rec {
   };
 
   LC_ALL = "en_US.UTF-8";
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   build-system = [ pythonPackages.setuptools ];
 
diff --git a/pkgs/applications/audio/quodlibet/default.nix b/pkgs/applications/audio/quodlibet/default.nix
index d1740db71df6..449fa166de4e 100644
--- a/pkgs/applications/audio/quodlibet/default.nix
+++ b/pkgs/applications/audio/quodlibet/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   tag ? "",
 
@@ -132,7 +133,9 @@ python3.pkgs.buildPythonApplication rec {
     glibcLocales
     hicolor-icon-theme
     xvfb-run
-    writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ]
   ++ (with python3.pkgs; [
     polib
diff --git a/pkgs/applications/networking/instant-messengers/profanity/default.nix b/pkgs/applications/networking/instant-messengers/profanity/default.nix
index b8dc68206883..dd29f66f4137 100644
--- a/pkgs/applications/networking/instant-messengers/profanity/default.nix
+++ b/pkgs/applications/networking/instant-messengers/profanity/default.nix
@@ -57,8 +57,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     autoconf-archive
     autoreconfHook
-    glibcLocales
     pkg-config
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   buildInputs = [
diff --git a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
index fb6fcc815c9b..96cf52f47c09 100644
--- a/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
+++ b/pkgs/build-support/build-fhsenv-bubblewrap/buildFHSEnv.nix
@@ -66,25 +66,29 @@ let
   # these match the host's architecture, glibc_multi is used for multilib
   # builds. glibcLocales must be before glibc or glibc_multi as otherwiese
   # the wrong LOCALE_ARCHIVE will be used where only C.UTF-8 is available.
-  baseTargetPaths = with pkgs; [
-    glibcLocales
-    (if isMultiBuild then glibc_multi else glibc)
-    gcc.cc.lib
-    bashInteractiveFHS
-    coreutils
-    less
-    shadow
-    su
-    gawk
-    diffutils
-    findutils
-    gnused
-    gnugrep
-    gnutar
-    gzip
-    bzip2
-    xz
-  ];
+  baseTargetPaths =
+    with pkgs;
+    lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+      glibcLocales
+    ]
+    ++ [
+      (if isMultiBuild then glibc_multi else glibc)
+      gcc.cc.lib
+      bashInteractiveFHS
+      coreutils
+      less
+      shadow
+      su
+      gawk
+      diffutils
+      findutils
+      gnused
+      gnugrep
+      gnutar
+      gzip
+      bzip2
+      xz
+    ];
   baseMultiPaths = with pkgsi686Linux; [
     gcc.cc.lib
   ];
diff --git a/pkgs/build-support/build-fhsenv-chroot/env.nix b/pkgs/build-support/build-fhsenv-chroot/env.nix
index 1f774da847a7..21bbbc1390bb 100644
--- a/pkgs/build-support/build-fhsenv-chroot/env.nix
+++ b/pkgs/build-support/build-fhsenv-chroot/env.nix
@@ -51,25 +51,29 @@ let
   # these match the host's architecture, glibc_multi is used for multilib
   # builds. glibcLocales must be before glibc or glibc_multi as otherwiese
   # the wrong LOCALE_ARCHIVE will be used where only C.UTF-8 is available.
-  basePkgs = with pkgs; [
-    glibcLocales
-    (if isMultiBuild then glibc_multi else glibc)
-    (toString gcc.cc.lib)
-    bashInteractiveFHS
-    coreutils
-    less
-    shadow
-    su
-    gawk
-    diffutils
-    findutils
-    gnused
-    gnugrep
-    gnutar
-    gzip
-    bzip2
-    xz
-  ];
+  basePkgs =
+    with pkgs;
+    lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+      glibcLocales
+    ]
+    ++ [
+      (if isMultiBuild then glibc_multi else glibc)
+      (toString gcc.cc.lib)
+      bashInteractiveFHS
+      coreutils
+      less
+      shadow
+      su
+      gawk
+      diffutils
+      findutils
+      gnused
+      gnugrep
+      gnutar
+      gzip
+      bzip2
+      xz
+    ];
   baseMultiPkgs = with pkgsi686Linux; [
     (toString gcc.cc.lib)
   ];
diff --git a/pkgs/build-support/build-graalvm-native-image/default.nix b/pkgs/build-support/build-graalvm-native-image/default.nix
index 35e47713a644..b16ab86ff26b 100644
--- a/pkgs/build-support/build-graalvm-native-image/default.nix
+++ b/pkgs/build-support/build-graalvm-native-image/default.nix
@@ -60,11 +60,15 @@ lib.extendMkDerivation {
 
       inherit dontUnpack strictDeps __structuredAttrs;
 
-      nativeBuildInputs = (args.nativeBuildInputs or [ ]) ++ [
-        graalvmDrv
-        glibcLocales
-        removeReferencesTo
-      ];
+      nativeBuildInputs =
+        (args.nativeBuildInputs or [ ])
+        ++ [
+          graalvmDrv
+          removeReferencesTo
+        ]
+        ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+          glibcLocales
+        ];
 
       # `nativeBuildInputs` does not allow `graalvmDrv`'s propagatedBuildInput to reach here this package.
       # As its `propagatedBuildInputs` is required for the build process with `native-image`, we must add it here as well.
diff --git a/pkgs/build-support/fetchsvn/default.nix b/pkgs/build-support/fetchsvn/default.nix
index 6f07626f69c1..502a56639b65 100644
--- a/pkgs/build-support/fetchsvn/default.nix
+++ b/pkgs/build-support/fetchsvn/default.nix
@@ -62,8 +62,8 @@ else
     nativeBuildInputs = [
       cacert
       subversion
-      glibcLocales
     ]
+    ++ lib.optional (lib.meta.availableOn stdenvNoCC.buildPlatform glibcLocales) glibcLocales
     ++ lib.optional sshSupport openssh;
 
     SVN_SSH = if sshSupport then "${buildPackages.openssh}/bin/ssh" else null;
diff --git a/pkgs/build-support/fetchzip/default.nix b/pkgs/build-support/fetchzip/default.nix
index 4376fef41085..b2f197364671 100644
--- a/pkgs/build-support/fetchzip/default.nix
+++ b/pkgs/build-support/fetchzip/default.nix
@@ -7,11 +7,12 @@
 
 {
   lib,
+  stdenv,
+  buildPackages,
   repoRevToNameMaybe,
   fetchurl,
   withUnzip ? true,
   unzip,
-  glibcLocalesUtf8,
 }:
 
 lib.extendMkDerivation {
@@ -69,10 +70,14 @@ lib.extendMkDerivation {
       # UTF-8 aware locale:
       #   https://github.com/NixOS/nixpkgs/issues/176225#issuecomment-1146617263
       nativeBuildInputs =
-        lib.optionals withUnzip [
-          unzip
-          glibcLocalesUtf8
-        ]
+        lib.optionals withUnzip (
+          [
+            unzip
+          ]
+          ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocalesUtf8) [
+            buildPackages.glibcLocalesUtf8
+          ]
+        )
         ++ nativeBuildInputs;
 
       postFetch = ''
diff --git a/pkgs/by-name/ar/argc/package.nix b/pkgs/by-name/ar/argc/package.nix
index fc9b1d53ef58..bb0abb05b919 100644
--- a/pkgs/by-name/ar/argc/package.nix
+++ b/pkgs/by-name/ar/argc/package.nix
@@ -43,7 +43,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   env = {
     LANG = "C.UTF-8";
   }
-  // lib.optionalAttrs (glibcLocales != null) {
+  // lib.optionalAttrs (lib.meta.availableOn stdenv.hostPlatform glibcLocales) {
     LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
   };
 
diff --git a/pkgs/by-name/bl/blesh/package.nix b/pkgs/by-name/bl/blesh/package.nix
index 35204db36a59..197725620bb4 100644
--- a/pkgs/by-name/bl/blesh/package.nix
+++ b/pkgs/by-name/bl/blesh/package.nix
@@ -21,6 +21,8 @@ stdenvNoCC.mkDerivation rec {
   doCheck = true;
   nativeCheckInputs = [
     bashInteractive
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenvNoCC.buildPlatform glibcLocales) [
     glibcLocales
   ];
   preCheck = "export LC_ALL=en_US.UTF-8";
diff --git a/pkgs/by-name/ca/castget/package.nix b/pkgs/by-name/ca/castget/package.nix
index 11c3b63a416a..bab712a1cb00 100644
--- a/pkgs/by-name/ca/castget/package.nix
+++ b/pkgs/by-name/ca/castget/package.nix
@@ -46,9 +46,11 @@ stdenv.mkDerivation (finalAttrs: {
   ];
   nativeBuildInputs = [
     autoreconfHook
+    pkg-config
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     # See comment on locale above
     glibcLocales
-    pkg-config
   ];
 
   meta = {
diff --git a/pkgs/by-name/ca/casync/package.nix b/pkgs/by-name/ca/casync/package.nix
index 9a1c009ab9b3..ffe15f06ac0a 100644
--- a/pkgs/by-name/ca/casync/package.nix
+++ b/pkgs/by-name/ca/casync/package.nix
@@ -50,9 +50,11 @@ stdenv.mkDerivation {
     sphinx
   ];
   nativeCheckInputs = [
-    glibcLocales
     rsync
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.optionals udevSupport [
     udevCheckHook
   ];
diff --git a/pkgs/by-name/de/devenv/package.nix b/pkgs/by-name/de/devenv/package.nix
index 3fa704104734..ff33d1e5ef56 100644
--- a/pkgs/by-name/de/devenv/package.nix
+++ b/pkgs/by-name/de/devenv/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   fetchpatch2,
   gitMinimal,
@@ -94,7 +95,7 @@ rustPlatform.buildRustPackage {
 
   postInstall =
     let
-      setDefaultLocaleArchive = lib.optionalString (glibcLocalesUtf8 != null) ''
+      setDefaultLocaleArchive = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocalesUtf8) ''
         --set-default LOCALE_ARCHIVE ${glibcLocalesUtf8}/lib/locale/locale-archive
       '';
     in
diff --git a/pkgs/by-name/de/devpi-client/package.nix b/pkgs/by-name/de/devpi-client/package.nix
index 229a592e25b8..da1775004639 100644
--- a/pkgs/by-name/de/devpi-client/package.nix
+++ b/pkgs/by-name/de/devpi-client/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   devpi-server,
   git,
   glibcLocales,
@@ -24,7 +25,9 @@ python3.pkgs.buildPythonApplication rec {
     setuptools-changelog-shortener
   ];
 
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   dependencies = with python3.pkgs; [
     build
diff --git a/pkgs/by-name/dt/dtee/package.nix b/pkgs/by-name/dt/dtee/package.nix
index b8b92a3b1ade..751f589e3e2a 100644
--- a/pkgs/by-name/dt/dtee/package.nix
+++ b/pkgs/by-name/dt/dtee/package.nix
@@ -53,6 +53,8 @@ stdenv.mkDerivation (finalAttrs: {
     coreutils
     diffutils
     findutils
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales # For tests that check translations work
   ];
 
diff --git a/pkgs/by-name/ev/eventstore/package.nix b/pkgs/by-name/ev/eventstore/package.nix
index fd730c0fd77c..f3fd81589502 100644
--- a/pkgs/by-name/ev/eventstore/package.nix
+++ b/pkgs/by-name/ev/eventstore/package.nix
@@ -34,8 +34,10 @@ buildDotnetModule rec {
 
   nativeBuildInputs = [
     git
-    glibcLocales
     bintools
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   runtimeDeps = [ mono ];
diff --git a/pkgs/by-name/fh/fheroes2/package.nix b/pkgs/by-name/fh/fheroes2/package.nix
index f2fa31c4422b..cb055c27e789 100644
--- a/pkgs/by-name/fh/fheroes2/package.nix
+++ b/pkgs/by-name/fh/fheroes2/package.nix
@@ -31,7 +31,6 @@ stdenv.mkDerivation rec {
 
   buildInputs = [
     gettext
-    glibcLocalesUtf8
     libpng
     SDL2
     SDL2_image
@@ -39,6 +38,9 @@ stdenv.mkDerivation rec {
     SDL2_ttf
     zlib
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocalesUtf8) [
+    glibcLocalesUtf8
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
 
   makeFlags = [
diff --git a/pkgs/by-name/fi/file-roller/package.nix b/pkgs/by-name/fi/file-roller/package.nix
index 74e87da34e23..6a899af25a9e 100644
--- a/pkgs/by-name/fi/file-roller/package.nix
+++ b/pkgs/by-name/fi/file-roller/package.nix
@@ -34,7 +34,6 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     desktop-file-utils
     gettext
-    glibcLocales
     itstool
     libxml2
     meson
@@ -42,6 +41,9 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
     python3
     wrapGAppsHook4
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/fi/fish/package.nix b/pkgs/by-name/fi/fish/package.nix
index 8154a047e795..e5215b386a8f 100644
--- a/pkgs/by-name/fi/fish/package.nix
+++ b/pkgs/by-name/fi/fish/package.nix
@@ -347,11 +347,13 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     coreutils
-    glibcLocales
     (python3.withPackages (ps: [ ps.pexpect ]))
     procps
     sphinx
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # For the getconf command, used in default-setup-path.fish
     darwin.system_cmds
diff --git a/pkgs/by-name/ge/geary/package.nix b/pkgs/by-name/ge/geary/package.nix
index b741ac74f993..ebe5fc02bc73 100644
--- a/pkgs/by-name/ge/geary/package.nix
+++ b/pkgs/by-name/ge/geary/package.nix
@@ -100,6 +100,8 @@ stdenv.mkDerivation rec {
     gnutls # for certtool
     cacert # trust store for glib-networking
     xvfb-run
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales # required by Geary.ImapDb.DatabaseTest/utf8_case_insensitive_collation
   ];
 
diff --git a/pkgs/by-name/gi/github-runner/package.nix b/pkgs/by-name/gi/github-runner/package.nix
index 9e16ca80dee6..c62221e951d8 100644
--- a/pkgs/by-name/gi/github-runner/package.nix
+++ b/pkgs/by-name/gi/github-runner/package.nix
@@ -103,7 +103,7 @@ buildDotnetModule (finalAttrs: {
                      'true'
   '';
 
-  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = isNull glibcLocales;
+  DOTNET_SYSTEM_GLOBALIZATION_INVARIANT = !(lib.meta.availableOn stdenv.hostPlatform glibcLocales);
   LOCALE_ARCHIVE = lib.optionalString (
     !finalAttrs.DOTNET_SYSTEM_GLOBALIZATION_INVARIANT
   ) "${glibcLocales}/lib/locale/locale-archive";
diff --git a/pkgs/by-name/gn/gnucash/package.nix b/pkgs/by-name/gn/gnucash/package.nix
index 5fb43dfdf35e..fe02aa37d091 100644
--- a/pkgs/by-name/gn/gnucash/package.nix
+++ b/pkgs/by-name/gn/gnucash/package.nix
@@ -94,6 +94,9 @@ stdenv.mkDerivation (finalAttrs: {
     webkitgtk_4_1
     py
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ (with perlPackages; [
     JSONParse
     FinanceQuote
diff --git a/pkgs/by-name/gr/gramps/package.nix b/pkgs/by-name/gr/gramps/package.nix
index 290f80bfd269..09a02d9ed5a8 100644
--- a/pkgs/by-name/gr/gramps/package.nix
+++ b/pkgs/by-name/gr/gramps/package.nix
@@ -61,12 +61,14 @@ python3Packages.buildPythonApplication (finalAttrs: {
   ];
 
   nativeCheckInputs = [
-    glibcLocales
     python3Packages.unittestCheckHook
     python3Packages.jsonschema
     python3Packages.mock
     python3Packages.lxml
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   # TODO: use JHBuild to build the Gramps' bundle
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     desktopToDarwinBundle
diff --git a/pkgs/by-name/gs/gspeech/package.nix b/pkgs/by-name/gs/gspeech/package.nix
index 93dd6b69a7d5..77d54c04c946 100644
--- a/pkgs/by-name/gs/gspeech/package.nix
+++ b/pkgs/by-name/gs/gspeech/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3,
   gtk3,
@@ -47,9 +48,11 @@ python3.pkgs.buildPythonApplication rec {
   ];
 
   buildInputs = [
-    glibcLocales
     gtk3
     python3
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
   ];
 
   propagatedBuildInputs = with python3.pkgs; [
diff --git a/pkgs/by-name/gt/gtimelog/package.nix b/pkgs/by-name/gt/gtimelog/package.nix
index e2646484e761..b647b92d9b27 100644
--- a/pkgs/by-name/gt/gtimelog/package.nix
+++ b/pkgs/by-name/gt/gtimelog/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3Packages,
   wrapGAppsHook3,
@@ -31,10 +32,12 @@ python3Packages.buildPythonApplication rec {
     gobject-introspection
   ];
   buildInputs = [
-    glibcLocales
     gtk3
     libsoup_3
     libsecret
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
   ];
   propagatedBuildInputs = with python3Packages; [
     pygobject3
diff --git a/pkgs/by-name/gu/guix/package.nix b/pkgs/by-name/gu/guix/package.nix
index 1ad8a6d73a7e..d0f6eceddc9a 100644
--- a/pkgs/by-name/gu/guix/package.nix
+++ b/pkgs/by-name/gu/guix/package.nix
@@ -69,7 +69,6 @@ stdenv.mkDerivation rec {
     git
     graphviz
     gettext
-    glibcLocales
     guile
     guile-avahi
     guile-gcrypt
@@ -91,6 +90,9 @@ stdenv.mkDerivation rec {
     scheme-bytestructures
     slirp4netns
     texinfo
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/ha/harlequin/package.nix b/pkgs/by-name/ha/harlequin/package.nix
index d0f3c2e3bc0f..ff3e208758e4 100644
--- a/pkgs/by-name/ha/harlequin/package.nix
+++ b/pkgs/by-name/ha/harlequin/package.nix
@@ -35,7 +35,9 @@ python3Packages.buildPythonApplication rec {
 
   build-system = with python3Packages; [ hatchling ];
 
-  nativeBuildInputs = [ glibcLocales ];
+  nativeBuildInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   dependencies =
     with python3Packages;
diff --git a/pkgs/by-name/ht/httpstat/package.nix b/pkgs/by-name/ht/httpstat/package.nix
index 33fde12a6d5f..39f6fdd9a76c 100644
--- a/pkgs/by-name/ht/httpstat/package.nix
+++ b/pkgs/by-name/ht/httpstat/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   curl,
   python3Packages,
@@ -20,7 +21,9 @@ python3Packages.buildPythonApplication rec {
   build-system = with python3Packages; [ setuptools ];
 
   doCheck = false; # No tests
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
   runtimeDeps = [ curl ];
 
   LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/by-name/hy/hydra/package.nix b/pkgs/by-name/hy/hydra/package.nix
index 7856f5f43204..617cc7ffe736 100644
--- a/pkgs/by-name/hy/hydra/package.nix
+++ b/pkgs/by-name/hy/hydra/package.nix
@@ -207,12 +207,14 @@ stdenv.mkDerivation (finalAttrs: {
   nativeCheckInputs = [
     cacert
     foreman
-    glibcLocales
     python3
     netcat
     nix-eval-jobs
     openldap
     postgresql
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   env = {
diff --git a/pkgs/by-name/i3/i3minator/package.nix b/pkgs/by-name/i3/i3minator/package.nix
index 9473fffb67f4..b982e74a9a2b 100644
--- a/pkgs/by-name/i3/i3minator/package.nix
+++ b/pkgs/by-name/i3/i3minator/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   fetchFromGitHub,
   python3Packages,
   glibcLocales,
@@ -18,7 +19,9 @@ python3Packages.buildPythonApplication rec {
   };
 
   LC_ALL = "en_US.UTF-8";
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   build-system = [
     python3Packages.setuptools
diff --git a/pkgs/by-name/kh/khal/package.nix b/pkgs/by-name/kh/khal/package.nix
index fbd8fb683b24..dfbb12d072ee 100644
--- a/pkgs/by-name/kh/khal/package.nix
+++ b/pkgs/by-name/kh/khal/package.nix
@@ -36,11 +36,13 @@ python3Packages.buildPythonApplication rec {
   ];
 
   nativeBuildInputs = [
-    glibcLocales
     installShellFiles
     sphinxHook
     python3Packages.sphinx-rtd-theme
     python3Packages.sphinxcontrib-newsfeed
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   dependencies = with python3Packages; [
diff --git a/pkgs/by-name/li/libaccounts-glib/package.nix b/pkgs/by-name/li/libaccounts-glib/package.nix
index 72e5b0915f97..de5a6fc339ac 100644
--- a/pkgs/by-name/li/libaccounts-glib/package.nix
+++ b/pkgs/by-name/li/libaccounts-glib/package.nix
@@ -43,7 +43,6 @@ stdenv.mkDerivation rec {
     check
     docbook_xml_dtd_43
     docbook_xsl
-    glibcLocales
     gobject-introspection
     gtk-doc
     meson
@@ -51,6 +50,9 @@ stdenv.mkDerivation rec {
     pkg-config
     vala
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.optionals (!stdenv.buildPlatform.canExecute stdenv.hostPlatform) [
     mesonEmulatorHook
   ];
diff --git a/pkgs/by-name/li/libarchive/package.nix b/pkgs/by-name/li/libarchive/package.nix
index b622460ec1b8..9fa1ffe7de08 100644
--- a/pkgs/by-name/li/libarchive/package.nix
+++ b/pkgs/by-name/li/libarchive/package.nix
@@ -5,8 +5,8 @@
   acl,
   attr,
   autoreconfHook,
+  buildPackages,
   bzip2,
-  glibcLocalesUtf8,
   lzo,
   openssl,
   pkg-config,
@@ -79,8 +79,10 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [
     autoreconfHook
-    glibcLocalesUtf8 # test_I test requires an UTF-8 locale
     pkg-config
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocalesUtf8) [
+    buildPackages.glibcLocalesUtf8 # test_I test requires an UTF-8 locale
   ];
 
   buildInputs = [
diff --git a/pkgs/by-name/li/libgudev/package.nix b/pkgs/by-name/li/libgudev/package.nix
index 1db56931abc0..10c1ed746c7c 100644
--- a/pkgs/by-name/li/libgudev/package.nix
+++ b/pkgs/by-name/li/libgudev/package.nix
@@ -63,8 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   checkInputs = [
-    glibcLocales
     umockdev
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
   ];
 
   doCheck = withIntrospection;
diff --git a/pkgs/by-name/mi/minigalaxy/package.nix b/pkgs/by-name/mi/minigalaxy/package.nix
index 51791c74717d..5bac10a3cbd0 100644
--- a/pkgs/by-name/mi/minigalaxy/package.nix
+++ b/pkgs/by-name/mi/minigalaxy/package.nix
@@ -55,11 +55,15 @@ python3Packages.buildPythonApplication rec {
     requests
   ];
 
-  nativeCheckInputs = with python3Packages; [
-    glibcLocales
-    pytestCheckHook
-    simplejson
-  ];
+  nativeCheckInputs =
+    with python3Packages;
+    [
+      pytestCheckHook
+      simplejson
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+      glibcLocales
+    ];
 
   preCheck = ''
     export HOME=$(mktemp -d)
diff --git a/pkgs/by-name/ms/msbuild/package.nix b/pkgs/by-name/ms/msbuild/package.nix
index 6d8010e4e0cb..0f1e152be9c1 100644
--- a/pkgs/by-name/ms/msbuild/package.nix
+++ b/pkgs/by-name/ms/msbuild/package.nix
@@ -51,7 +51,7 @@ mkPackage rec {
     makeWrapper
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/by-name/mu/mu/package.nix b/pkgs/by-name/mu/mu/package.nix
index 7ce80638d320..f979b2fd87f8 100644
--- a/pkgs/by-name/mu/mu/package.nix
+++ b/pkgs/by-name/mu/mu/package.nix
@@ -86,6 +86,8 @@ stdenv.mkDerivation (finalAttrs: {
     meson
     ninja
     python3
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 5f64508fae60..5c03c6314b7b 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -143,9 +143,11 @@ stdenv.mkDerivation (
       utf8proc
     ]
     ++ lib.optionals finalAttrs.finalPackage.doCheck [
-      glibcLocales
       procps
     ]
+    ++ lib.optionals (glibcLocales != null && lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+      glibcLocales
+    ]
     ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
       # Provide libintl for non-glibc platforms
       gettext
diff --git a/pkgs/by-name/oc/ocrodjvu/package.nix b/pkgs/by-name/oc/ocrodjvu/package.nix
index d06e2710d837..b8ae992b7eba 100644
--- a/pkgs/by-name/oc/ocrodjvu/package.nix
+++ b/pkgs/by-name/oc/ocrodjvu/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchFromGitHub,
   djvulibre,
@@ -51,10 +52,12 @@ python3Packages.buildPythonApplication rec {
     python3Packages.unittestCheckHook
     python3Packages.pillow
     djvulibre
-    glibcLocales
     libxml2
     libxml2Python
     tesseract5
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   unittestFlagsArray = [
diff --git a/pkgs/by-name/on/onnxruntime/package.nix b/pkgs/by-name/on/onnxruntime/package.nix
index 4d171efd239a..adcf67314680 100644
--- a/pkgs/by-name/on/onnxruntime/package.nix
+++ b/pkgs/by-name/on/onnxruntime/package.nix
@@ -156,13 +156,15 @@ effectiveStdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     eigen
-    glibcLocales
     howard-hinnant-date
     libpng
     nlohmann_json
     microsoft-gsl
     zlib
   ]
+  ++ lib.optionals (lib.meta.availableOn effectiveStdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.optionals (lib.meta.availableOn effectiveStdenv.hostPlatform cpuinfo) [
     cpuinfo
   ]
diff --git a/pkgs/by-name/op/opustags/package.nix b/pkgs/by-name/op/opustags/package.nix
index 64cd4e9918f2..65ec9f1dca46 100644
--- a/pkgs/by-name/op/opustags/package.nix
+++ b/pkgs/by-name/op/opustags/package.nix
@@ -35,9 +35,11 @@ stdenv.mkDerivation rec {
 
   nativeCheckInputs = [
     ffmpeg
-    glibcLocales
     perl
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ (with perlPackages; [
     ListMoreUtils
     TestDeep
diff --git a/pkgs/by-name/py/pytrainer/package.nix b/pkgs/by-name/py/pytrainer/package.nix
index a128b4bdc42b..30cfc4ec15a5 100644
--- a/pkgs/by-name/py/pytrainer/package.nix
+++ b/pkgs/by-name/py/pytrainer/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   fetchpatch,
@@ -92,10 +93,12 @@ python.pkgs.buildPythonApplication rec {
   ];
 
   nativeCheckInputs = [
-    glibcLocales
     perl
     xvfb-run
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ (with python.pkgs; [
     mysqlclient
     psycopg2
diff --git a/pkgs/by-name/ra/rabbitmq-server/package.nix b/pkgs/by-name/ra/rabbitmq-server/package.nix
index e5cb7e1d13b3..238bd2925fdf 100644
--- a/pkgs/by-name/ra/rabbitmq-server/package.nix
+++ b/pkgs/by-name/ra/rabbitmq-server/package.nix
@@ -68,6 +68,8 @@ stdenv.mkDerivation (finalAttrs: {
     beamPackages.elixir
     libxml2
     libxslt
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/by-name/te/telepathy-glib/package.nix b/pkgs/by-name/te/telepathy-glib/package.nix
index d369a952b22a..9ad2aecf0df7 100644
--- a/pkgs/by-name/te/telepathy-glib/package.nix
+++ b/pkgs/by-name/te/telepathy-glib/package.nix
@@ -36,7 +36,7 @@ stdenv.mkDerivation rec {
     python3
   ];
 
-  buildInputs = [
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/by-name/to/tomlplusplus/package.nix b/pkgs/by-name/to/tomlplusplus/package.nix
index 7d8286454fad..5ed5ecbcd382 100644
--- a/pkgs/by-name/to/tomlplusplus/package.nix
+++ b/pkgs/by-name/to/tomlplusplus/package.nix
@@ -40,7 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  checkInputs = [
+  checkInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/by-name/to/topydo/package.nix b/pkgs/by-name/to/topydo/package.nix
index bc97e1909c8f..d93ecd300b54 100644
--- a/pkgs/by-name/to/topydo/package.nix
+++ b/pkgs/by-name/to/topydo/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   fetchpatch,
@@ -27,14 +28,18 @@ python3.pkgs.buildPythonApplication rec {
     })
   ];
 
-  propagatedBuildInputs = with python3.pkgs; [
-    arrow
-    glibcLocales
-    icalendar
-    prompt-toolkit
-    urwid
-    watchdog
-  ];
+  propagatedBuildInputs =
+    with python3.pkgs;
+    [
+      arrow
+      icalendar
+      prompt-toolkit
+      urwid
+      watchdog
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+      glibcLocales
+    ];
 
   nativeCheckInputs = with python3.pkgs; [
     freezegun
diff --git a/pkgs/by-name/ts/tsduck/package.nix b/pkgs/by-name/ts/tsduck/package.nix
index f43dfb2d021d..988e482fdb26 100644
--- a/pkgs/by-name/ts/tsduck/package.nix
+++ b/pkgs/by-name/ts/tsduck/package.nix
@@ -43,12 +43,14 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     curl
-    glibcLocales
     jdk
     libedit
     librist
     openssl
     srt
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
   ];
 
   enableParallelBuilding = true;
diff --git a/pkgs/by-name/vi/vit/package.nix b/pkgs/by-name/vi/vit/package.nix
index d96f7c300efa..8fd23a20b721 100644
--- a/pkgs/by-name/vi/vit/package.nix
+++ b/pkgs/by-name/vi/vit/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3Packages,
   fetchPypi,
   taskwarrior2,
@@ -26,7 +27,9 @@ buildPythonApplication rec {
     urwid
   ];
 
-  nativeCheckInputs = [ glibcLocales ];
+  nativeCheckInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   makeWrapperArgs = [
     "--suffix"
diff --git a/pkgs/by-name/xo/xonsh/unwrapped.nix b/pkgs/by-name/xo/xonsh/unwrapped.nix
index 446ea12268a5..8ceb89f6d53e 100644
--- a/pkgs/by-name/xo/xonsh/unwrapped.nix
+++ b/pkgs/by-name/xo/xonsh/unwrapped.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -53,13 +54,15 @@ buildPythonPackage rec {
     addBinToPathHook
     writableTmpDirAsHomeHook
     gitMinimal
-    glibcLocales
     pip
     pyte
     pytest-mock
     pytest-subprocess
     pytestCheckHook
     requests
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   disabledTests = [
diff --git a/pkgs/by-name/zu/zulip-term/package.nix b/pkgs/by-name/zu/zulip-term/package.nix
index 074b6df06f96..4c41cf085543 100644
--- a/pkgs/by-name/zu/zulip-term/package.nix
+++ b/pkgs/by-name/zu/zulip-term/package.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   python3,
   fetchFromGitHub,
   glibcLocales,
@@ -71,14 +72,15 @@ buildPythonApplication rec {
     zulip
   ];
 
-  nativeCheckInputs = [
-    glibcLocales
-  ]
-  ++ (with python3.pkgs; [
-    pytestCheckHook
-    pytest-cov-stub
-    pytest-mock
-  ]);
+  nativeCheckInputs =
+    lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+      glibcLocales
+    ]
+    ++ (with python3.pkgs; [
+      pytestCheckHook
+      pytest-cov-stub
+      pytest-mock
+    ]);
 
   disabledTests = [
     # these break the build but don't seem to affect
diff --git a/pkgs/desktops/lomiri/development/geonames/default.nix b/pkgs/desktops/lomiri/development/geonames/default.nix
index 879cfdcd5230..144eba0e292e 100644
--- a/pkgs/desktops/lomiri/development/geonames/default.nix
+++ b/pkgs/desktops/lomiri/development/geonames/default.nix
@@ -76,7 +76,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   # Tests need to be able to check locale
   LC_ALL = lib.optionalString finalAttrs.finalPackage.doCheck "en_US.UTF-8";
-  nativeCheckInputs = [
+  nativeCheckInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/desktops/lomiri/development/libusermetrics/default.nix b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
index 4ae7541b553a..efa7221a27c9 100644
--- a/pkgs/desktops/lomiri/development/libusermetrics/default.nix
+++ b/pkgs/desktops/lomiri/development/libusermetrics/default.nix
@@ -84,6 +84,8 @@ stdenv.mkDerivation (finalAttrs: {
 
   nativeCheckInputs = [
     dbus
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index 841ef03c311c..fc9390da1691 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -385,7 +385,7 @@ stdenv.mkDerivation {
   # https://github.com/NixOS/nixpkgs/issues/38991
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
   LOCALE_ARCHIVE = lib.optionalString (
-    isLinux && glibcLocales != null
+    isLinux && lib.meta.availableOn stdenv.hostPlatform glibcLocales
   ) "${glibcLocales}/lib/locale/locale-archive";
 
   # clang: error: argument unused during compilation: '-Wa,--compress-debug-sections' [-Werror,-Wunused-command-line-argument]
diff --git a/pkgs/development/interpreters/octave/build-env.nix b/pkgs/development/interpreters/octave/build-env.nix
index 373567d92cc5..28a337e99480 100644
--- a/pkgs/development/interpreters/octave/build-env.nix
+++ b/pkgs/development/interpreters/octave/build-env.nix
@@ -19,8 +19,7 @@
 let
   packages = computeRequiredOctavePackages extraLibs;
 
-  # glibcLocalesUtf8 is null on darwin
-  localeArchiveArgs = lib.optionalString (glibcLocalesUtf8 != null) ''
+  localeArchiveArgs = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocalesUtf8) ''
     --set LOCALE_ARCHIVE "${glibcLocalesUtf8}/lib/locale/locale-archive"
   '';
 
diff --git a/pkgs/development/libraries/glibc/locales.nix b/pkgs/development/libraries/glibc/locales.nix
index 9a812894dc40..34d9fd6288e9 100644
--- a/pkgs/development/libraries/glibc/locales.nix
+++ b/pkgs/development/libraries/glibc/locales.nix
@@ -104,6 +104,9 @@
         export LOCALE_ARCHIVE=@out@/lib/locale/locale-archive
       '';
 
-      meta.description = "Locale information for the GNU C Library";
+      meta = {
+        description = "Locale information for the GNU C Library";
+        platforms = with lib.systems.inspect; patternLogicalAnd patterns.isLinux patterns.isGnu;
+      };
     }
   )
diff --git a/pkgs/development/perl-modules/Po4a/default.nix b/pkgs/development/perl-modules/Po4a/default.nix
index 9974cc217752..4b65f820b74e 100644
--- a/pkgs/development/perl-modules/Po4a/default.nix
+++ b/pkgs/development/perl-modules/Po4a/default.nix
@@ -54,6 +54,8 @@ buildPerlPackage rec {
       docbook_sgml_dtd_41
       opensp
       kpsewhich-stub
+    ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
       glibcLocales
     ];
   patches = [
diff --git a/pkgs/development/python-modules/agate/default.nix b/pkgs/development/python-modules/agate/default.nix
index 34659ff19f3e..ddcab892b870 100644
--- a/pkgs/development/python-modules/agate/default.nix
+++ b/pkgs/development/python-modules/agate/default.nix
@@ -43,10 +43,12 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     cssselect
-    glibcLocales
     lxml
     pyicu
     pytestCheckHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   disabledTests = lib.optionals stdenv.isDarwin [
diff --git a/pkgs/development/python-modules/ansible-runner/default.nix b/pkgs/development/python-modules/ansible-runner/default.nix
index 346907d999b6..042b3b818244 100644
--- a/pkgs/development/python-modules/ansible-runner/default.nix
+++ b/pkgs/development/python-modules/ansible-runner/default.nix
@@ -61,7 +61,6 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     addBinToPathHook
     ansible-core # required to place ansible CLI onto the PATH in tests
-    glibcLocales
     mock
     openssh
     pytest-mock
@@ -70,6 +69,9 @@ buildPythonPackage rec {
     pytestCheckHook
     versionCheckHook
     writableTmpDirAsHomeHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/autopep8/default.nix b/pkgs/development/python-modules/autopep8/default.nix
index 423671330af7..c57c9087eecc 100644
--- a/pkgs/development/python-modules/autopep8/default.nix
+++ b/pkgs/development/python-modules/autopep8/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   glibcLocales,
@@ -27,8 +28,10 @@ buildPythonPackage rec {
   propagatedBuildInputs = [ pycodestyle ] ++ lib.optionals (pythonOlder "3.11") [ tomli ];
 
   nativeCheckInputs = [
-    glibcLocales
     pytestCheckHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   env.LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/development/python-modules/babel/default.nix b/pkgs/development/python-modules/babel/default.nix
index 85466baf4573..34b0631930bb 100644
--- a/pkgs/development/python-modules/babel/default.nix
+++ b/pkgs/development/python-modules/babel/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   isPyPy,
@@ -29,11 +30,13 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     freezegun
-    glibcLocales
     pytestCheckHook
     # https://github.com/python-babel/babel/issues/988#issuecomment-1521765563
     pytz
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.optionals isPyPy [ tzdata ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/beaker/default.nix b/pkgs/development/python-modules/beaker/default.nix
index aad6383f249e..6c77dc4fd430 100644
--- a/pkgs/development/python-modules/beaker/default.nix
+++ b/pkgs/development/python-modules/beaker/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   glibcLocales,
@@ -45,7 +46,6 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    glibcLocales
     python-memcached
     mock
     pylibmc
@@ -53,6 +53,9 @@ buildPythonPackage rec {
     redis
     webtest
     pytestCheckHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   # Can not run memcached tests because it immediately tries to connect.
diff --git a/pkgs/development/python-modules/blessed/default.nix b/pkgs/development/python-modules/blessed/default.nix
index 82c357dfdb8a..2471ce573e2e 100644
--- a/pkgs/development/python-modules/blessed/default.nix
+++ b/pkgs/development/python-modules/blessed/default.nix
@@ -34,6 +34,8 @@ buildPythonPackage {
   nativeCheckInputs = [
     pytestCheckHook
     mock
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/development/python-modules/cmd2/default.nix b/pkgs/development/python-modules/cmd2/default.nix
index 2bf3c917838c..1fce0bedcbdb 100644
--- a/pkgs/development/python-modules/cmd2/default.nix
+++ b/pkgs/development/python-modules/cmd2/default.nix
@@ -36,10 +36,12 @@ buildPythonPackage rec {
   doCheck = true;
 
   nativeCheckInputs = [
-    glibcLocales
     pytestCheckHook
     pytest-cov-stub
     pytest-mock
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/djmail/default.nix b/pkgs/development/python-modules/djmail/default.nix
index 432e09e41aee..e5c5158ad5aa 100644
--- a/pkgs/development/python-modules/djmail/default.nix
+++ b/pkgs/development/python-modules/djmail/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   glibcLocales,
@@ -24,7 +25,9 @@ buildPythonPackage rec {
     sha256 = "cf3ce7626305d218a8bf2b6a219266ef8061aceeefc1c70a54170f4105465202";
   };
 
-  nativeBuildInputs = [ glibcLocales ];
+  nativeBuildInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   LC_ALL = "en_US.UTF-8";
 
diff --git a/pkgs/development/python-modules/dulwich/default.nix b/pkgs/development/python-modules/dulwich/default.nix
index b2ed18893711..62544b47f14c 100644
--- a/pkgs/development/python-modules/dulwich/default.nix
+++ b/pkgs/development/python-modules/dulwich/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cargo,
   fastimport,
@@ -69,9 +70,11 @@ buildPythonPackage rec {
     gevent
     geventhttpclient
     git
-    glibcLocales
     pytestCheckHook
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.concatAttrValues optional-dependencies;
 
   enabledTestPaths = [ "tests" ];
diff --git a/pkgs/development/python-modules/fs/default.nix b/pkgs/development/python-modules/fs/default.nix
index 4f55ef6384bf..872ab60e86d5 100644
--- a/pkgs/development/python-modules/fs/default.nix
+++ b/pkgs/development/python-modules/fs/default.nix
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     psutil
     pytestCheckHook
   ]
-  ++ lib.optionals isPyPy [
+  ++ lib.optionals (isPyPy && lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/development/python-modules/junitparser/default.nix b/pkgs/development/python-modules/junitparser/default.nix
index be695611cd60..b555a7ebfce8 100644
--- a/pkgs/development/python-modules/junitparser/default.nix
+++ b/pkgs/development/python-modules/junitparser/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   glibcLocales,
@@ -22,6 +23,8 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     pytestCheckHook
     lxml
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/development/python-modules/libarchive-c/default.nix b/pkgs/development/python-modules/libarchive-c/default.nix
index 9501f9bc7cbc..8e19ac861a75 100644
--- a/pkgs/development/python-modules/libarchive-c/default.nix
+++ b/pkgs/development/python-modules/libarchive-c/default.nix
@@ -40,9 +40,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "libarchive" ];
 
   nativeCheckInputs = [
-    glibcLocales
     mock
     pytestCheckHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   meta = {
diff --git a/pkgs/development/python-modules/mail-parser/default.nix b/pkgs/development/python-modules/mail-parser/default.nix
index 5f31ca8d35c5..2c25a3704f28 100644
--- a/pkgs/development/python-modules/mail-parser/default.nix
+++ b/pkgs/development/python-modules/mail-parser/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   python,
   glibcLocales,
@@ -24,7 +25,9 @@ buildPythonPackage rec {
 
   LC_ALL = "en_US.utf-8";
 
-  nativeBuildInputs = [ glibcLocales ];
+  nativeBuildInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/development/python-modules/musicbrainzngs/default.nix b/pkgs/development/python-modules/musicbrainzngs/default.nix
index 7992af9e1fbe..223f25315384 100644
--- a/pkgs/development/python-modules/musicbrainzngs/default.nix
+++ b/pkgs/development/python-modules/musicbrainzngs/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   pkgs,
@@ -15,7 +16,9 @@ buildPythonPackage rec {
     sha256 = "09z6k07pxncfgfc8clfmmxl2xqbd7h8x8bjzwr95hc0bzl00275b";
   };
 
-  buildInputs = [ pkgs.glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform pkgs.glibcLocales) [
+    pkgs.glibcLocales
+  ];
 
   LC_ALL = "en_US.UTF-8";
 
diff --git a/pkgs/development/python-modules/natsort/default.nix b/pkgs/development/python-modules/natsort/default.nix
index a32f3ef97881..01b7801b9df3 100644
--- a/pkgs/development/python-modules/natsort/default.nix
+++ b/pkgs/development/python-modules/natsort/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fastnumbers,
   fetchPypi,
@@ -26,10 +27,12 @@ buildPythonPackage rec {
   ];
 
   nativeCheckInputs = [
-    glibcLocales
     hypothesis
     pytest-mock
     pytestCheckHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   disabledTests = [
diff --git a/pkgs/development/python-modules/nbval/default.nix b/pkgs/development/python-modules/nbval/default.nix
index f36ade47923d..ed69359b05bf 100644
--- a/pkgs/development/python-modules/nbval/default.nix
+++ b/pkgs/development/python-modules/nbval/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -24,7 +25,9 @@ buildPythonPackage rec {
     hash = "sha256-d8lXl2B7CpaLq9JZfuNJQQLSXDrTdDXeu9rA5G43kJQ=";
   };
 
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   build-system = [ setuptools ];
 
diff --git a/pkgs/development/python-modules/nipype/default.nix b/pkgs/development/python-modules/nipype/default.nix
index 8a656cf0c78d..d6f4e597887c 100644
--- a/pkgs/development/python-modules/nipype/default.nix
+++ b/pkgs/development/python-modules/nipype/default.nix
@@ -78,12 +78,14 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pybids
-    glibcLocales
     mock
     pytest
     pytest-forked
     pytest-xdist
     which
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   # checks on darwin inspect memory which doesn't work in build environment
diff --git a/pkgs/development/python-modules/pelican/default.nix b/pkgs/development/python-modules/pelican/default.nix
index aff3ee770632..5903f37c1bb3 100644
--- a/pkgs/development/python-modules/pelican/default.nix
+++ b/pkgs/development/python-modules/pelican/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -61,11 +62,13 @@ buildPythonPackage rec {
   pythonRelaxDeps = [ "pygments" ];
 
   buildInputs = [
-    glibcLocales
     pandoc
     git
     markdown
     typogrify
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
   ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/pweave/default.nix b/pkgs/development/python-modules/pweave/default.nix
index 1050a5fbdb73..4fec096dc0a9 100644
--- a/pkgs/development/python-modules/pweave/default.nix
+++ b/pkgs/development/python-modules/pweave/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   mock,
@@ -26,6 +27,8 @@ buildPythonPackage rec {
 
   buildInputs = [
     mock
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform pkgs.glibcLocales) [
     pkgs.glibcLocales
   ];
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/pyfaidx/default.nix b/pkgs/development/python-modules/pyfaidx/default.nix
index 9ef083e558b3..69b0d8ac5c8d 100644
--- a/pkgs/development/python-modules/pyfaidx/default.nix
+++ b/pkgs/development/python-modules/pyfaidx/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   glibcLocales,
@@ -40,6 +41,8 @@ buildPythonPackage rec {
     biopython
     htslib
     fsspec
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/development/python-modules/pymatgen/default.nix b/pkgs/development/python-modules/pymatgen/default.nix
index c3a42c082a73..68fc0c0b38f6 100644
--- a/pkgs/development/python-modules/pymatgen/default.nix
+++ b/pkgs/development/python-modules/pymatgen/default.nix
@@ -69,6 +69,8 @@ buildPythonPackage rec {
 
   nativeBuildInputs = [
     cython
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/development/python-modules/pypdf3/default.nix b/pkgs/development/python-modules/pypdf3/default.nix
index 78b230965674..efbbc785e663 100644
--- a/pkgs/development/python-modules/pypdf3/default.nix
+++ b/pkgs/development/python-modules/pypdf3/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   glibcLocales,
@@ -19,7 +20,9 @@ buildPythonPackage (finalAttrs: {
   };
 
   LC_ALL = "en_US.UTF-8";
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   checkPhase = ''
     ${python.interpreter} -m unittest tests/*.py
diff --git a/pkgs/development/python-modules/pyspnego/default.nix b/pkgs/development/python-modules/pyspnego/default.nix
index ee9fb61ce9f1..233a2addde64 100644
--- a/pkgs/development/python-modules/pyspnego/default.nix
+++ b/pkgs/development/python-modules/pyspnego/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   cryptography,
   fetchFromGitHub,
@@ -39,9 +40,11 @@ buildPythonPackage rec {
   pythonImportsCheck = [ "spnego" ];
 
   nativeCheckInputs = [
-    glibcLocales
     pytest-mock
     pytestCheckHook
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   env.LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/development/python-modules/python-bugzilla/default.nix b/pkgs/development/python-modules/python-bugzilla/default.nix
index 8c103537e00d..d6f5f965f1a6 100644
--- a/pkgs/development/python-modules/python-bugzilla/default.nix
+++ b/pkgs/development/python-modules/python-bugzilla/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -26,8 +27,10 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     pytestCheckHook
-    glibcLocalesUtf8
     responses
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocalesUtf8) [
+    glibcLocalesUtf8
   ];
 
   preCheck = ''
diff --git a/pkgs/development/python-modules/rainbowstream/default.nix b/pkgs/development/python-modules/rainbowstream/default.nix
index a99caaf67a2c..e8814399f6c3 100644
--- a/pkgs/development/python-modules/rainbowstream/default.nix
+++ b/pkgs/development/python-modules/rainbowstream/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   arrow,
   buildPythonPackage,
   fetchFromGitHub,
@@ -32,9 +33,11 @@ buildPythonPackage {
 
   buildInputs = [
     freetype
-    glibcLocales
     libjpeg
     zlib
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
   ];
 
   propagatedBuildInputs = [
diff --git a/pkgs/development/python-modules/rpmfluff/default.nix b/pkgs/development/python-modules/rpmfluff/default.nix
index 920b153b5577..520feedca451 100644
--- a/pkgs/development/python-modules/rpmfluff/default.nix
+++ b/pkgs/development/python-modules/rpmfluff/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchurl,
   glibcLocales,
@@ -16,7 +17,9 @@ buildPythonPackage rec {
   };
 
   LC_ALL = "en_US.utf-8";
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   meta = {
     description = "Lightweight way of building RPMs, and sabotaging them";
diff --git a/pkgs/development/python-modules/scikit-learn/default.nix b/pkgs/development/python-modules/scikit-learn/default.nix
index 4849a5851db9..fc49bf5acc7d 100644
--- a/pkgs/development/python-modules/scikit-learn/default.nix
+++ b/pkgs/development/python-modules/scikit-learn/default.nix
@@ -46,6 +46,8 @@ buildPythonPackage rec {
   buildInputs = [
     numpy.blas
     pillow
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
     glibcLocales
   ]
   ++ lib.optionals stdenv.cc.isClang [ llvmPackages.openmp ];
diff --git a/pkgs/development/python-modules/scrapy/default.nix b/pkgs/development/python-modules/scrapy/default.nix
index 0bc10158095b..501d303f2349 100644
--- a/pkgs/development/python-modules/scrapy/default.nix
+++ b/pkgs/development/python-modules/scrapy/default.nix
@@ -85,7 +85,6 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     botocore
-    glibcLocales
     jmespath
     pexpect
     pytest-asyncio
@@ -96,6 +95,9 @@ buildPythonPackage rec {
     sybil
     testfixtures
     uvloop
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   LC_ALL = "en_US.UTF-8";
diff --git a/pkgs/development/python-modules/seekpath/default.nix b/pkgs/development/python-modules/seekpath/default.nix
index 7954f569db90..b5c958ef4810 100644
--- a/pkgs/development/python-modules/seekpath/default.nix
+++ b/pkgs/development/python-modules/seekpath/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
   setuptools,
@@ -35,7 +36,9 @@ buildPythonPackage rec {
     bz = [ scipy ];
   };
 
-  nativeBuildInputs = [ glibcLocales ];
+  nativeBuildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   pythonImportsCheck = [ "seekpath" ];
 
diff --git a/pkgs/development/python-modules/sniffio/default.nix b/pkgs/development/python-modules/sniffio/default.nix
index 4908346c2e59..1a4bbd01f0e0 100644
--- a/pkgs/development/python-modules/sniffio/default.nix
+++ b/pkgs/development/python-modules/sniffio/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   lib,
+  stdenv,
   fetchPypi,
   setuptools,
   setuptools-scm,
@@ -27,7 +28,9 @@ buildPythonPackage rec {
     setuptools-scm
   ];
 
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   nativeCheckInputs = [
     curio
diff --git a/pkgs/development/python-modules/sympy/default.nix b/pkgs/development/python-modules/sympy/default.nix
index a06f80ce2a2f..02e6789d10c0 100644
--- a/pkgs/development/python-modules/sympy/default.nix
+++ b/pkgs/development/python-modules/sympy/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   glibcLocales,
@@ -19,7 +20,9 @@ buildPythonPackage rec {
     hash = "sha256-09P+jfHloLQvDnvfUFQWl9vn0jdG6JSZDAMOKwXnJRc=";
   };
 
-  nativeCheckInputs = [ glibcLocales ];
+  nativeCheckInputs = lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   propagatedBuildInputs = [ mpmath ];
 
diff --git a/pkgs/development/python-modules/tensorflow/default.nix b/pkgs/development/python-modules/tensorflow/default.nix
index 75cd0d771d71..f682e1168d56 100644
--- a/pkgs/development/python-modules/tensorflow/default.nix
+++ b/pkgs/development/python-modules/tensorflow/default.nix
@@ -313,7 +313,6 @@ let
     buildInputs = [
       jemalloc
       mpi
-      glibcLocales
       git
 
       # libs taken from system through the TF_SYS_LIBS mechanism
@@ -337,6 +336,9 @@ let
       snappy-cpp
       sqlite
     ]
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+      glibcLocales
+    ]
     ++ lib.optionals cudaSupport [
       cudatoolkit
       cudnnMerged
diff --git a/pkgs/development/python-modules/twisted/default.nix b/pkgs/development/python-modules/twisted/default.nix
index 316a281a106f..193a102bf1cb 100644
--- a/pkgs/development/python-modules/twisted/default.nix
+++ b/pkgs/development/python-modules/twisted/default.nix
@@ -215,6 +215,8 @@ buildPythonPackage rec {
 
   nativeCheckInputs = [
     gitMinimal
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ]
   ++ optional-dependencies.test
diff --git a/pkgs/development/python-modules/typeguard/default.nix b/pkgs/development/python-modules/typeguard/default.nix
index 81a5310ec78b..30492183147f 100644
--- a/pkgs/development/python-modules/typeguard/default.nix
+++ b/pkgs/development/python-modules/typeguard/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   setuptools,
@@ -29,12 +30,14 @@ buildPythonPackage rec {
   ];
 
   build-system = [
-    glibcLocales
     setuptools
     setuptools-scm
     sphinxHook
     sphinx-autodoc-typehints
     sphinx-rtd-theme
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   dependencies = [
diff --git a/pkgs/development/python-modules/u-msgpack-python/default.nix b/pkgs/development/python-modules/u-msgpack-python/default.nix
index 3e1935cfd1dd..f1da95c9241c 100644
--- a/pkgs/development/python-modules/u-msgpack-python/default.nix
+++ b/pkgs/development/python-modules/u-msgpack-python/default.nix
@@ -1,6 +1,7 @@
 {
   buildPythonPackage,
   lib,
+  stdenv,
   fetchPypi,
   glibcLocales,
   unittestCheckHook,
@@ -18,7 +19,9 @@ buildPythonPackage rec {
 
   env.LC_ALL = "en_US.UTF-8";
 
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   nativeCheckInputs = [ unittestCheckHook ];
 
diff --git a/pkgs/development/python-modules/urwid/default.nix b/pkgs/development/python-modules/urwid/default.nix
index 03a9dbaab902..c0b6811b86b7 100644
--- a/pkgs/development/python-modules/urwid/default.nix
+++ b/pkgs/development/python-modules/urwid/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   exceptiongroup,
   fetchFromGitHub,
@@ -57,9 +58,11 @@ buildPythonPackage rec {
   };
 
   nativeCheckInputs = [
-    glibcLocales
     pytestCheckHook
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.concatAttrValues optional-dependencies;
 
   env.LC_ALL = "en_US.UTF8";
diff --git a/pkgs/development/python-modules/whichcraft/default.nix b/pkgs/development/python-modules/whichcraft/default.nix
index 7c7ac4e269ae..715ad462eb99 100644
--- a/pkgs/development/python-modules/whichcraft/default.nix
+++ b/pkgs/development/python-modules/whichcraft/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchPypi,
   pytest,
@@ -17,7 +18,9 @@ buildPythonPackage rec {
   };
 
   LC_ALL = "en_US.utf-8";
-  buildInputs = [ glibcLocales ];
+  buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    glibcLocales
+  ];
 
   nativeCheckInputs = [ pytest ];
 
diff --git a/pkgs/development/tools/misc/texinfo/common.nix b/pkgs/development/tools/misc/texinfo/common.nix
index 00dd5a5811a5..f18935c58012 100644
--- a/pkgs/development/tools/misc/texinfo/common.nix
+++ b/pkgs/development/tools/misc/texinfo/common.nix
@@ -130,7 +130,9 @@ stdenv.mkDerivation {
   ];
 
   nativeCheckInputs = [ procps ] ++ optionals stdenv.buildPlatform.isFreeBSD [ freebsd.locale ];
-  checkInputs = optionals (lib.versionAtLeast version "7.2") [ glibcLocales ];
+  checkInputs = optionals (
+    lib.versionAtLeast version "7.2" && lib.meta.availableOn stdenv.hostPlatform glibcLocales
+  ) [ glibcLocales ];
 
   doCheck = interactive && !stdenv.hostPlatform.isDarwin && !stdenv.hostPlatform.isSunOS; # flaky
 
diff --git a/pkgs/os-specific/linux/systemd/default.nix b/pkgs/os-specific/linux/systemd/default.nix
index f6510f5a783f..7ed69f6926ad 100644
--- a/pkgs/os-specific/linux/systemd/default.nix
+++ b/pkgs/os-specific/linux/systemd/default.nix
@@ -333,7 +333,6 @@ stdenv.mkDerivation (finalAttrs: {
     gperf
     ninja
     meson
-    glibcLocales
     m4
     autoPatchelfHook
 
@@ -356,6 +355,9 @@ stdenv.mkDerivation (finalAttrs: {
       ++ lib.optional (withUkify && finalAttrs.finalPackage.doCheck) ps.pefile
     ))
   ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
+  ]
   ++ lib.optionals withLibBPF [
     bpftools
     buildPackages.llvmPackages.clang
diff --git a/pkgs/servers/dict/wiktionary/default.nix b/pkgs/servers/dict/wiktionary/default.nix
index c8fcd868f06a..06b0bda1954f 100644
--- a/pkgs/servers/dict/wiktionary/default.nix
+++ b/pkgs/servers/dict/wiktionary/default.nix
@@ -20,8 +20,10 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     python3
     dict
-    glibcLocales
     libfaketime
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+    glibcLocales
   ];
 
   dontUnpack = true;
diff --git a/pkgs/shells/bash/5.nix b/pkgs/shells/bash/5.nix
index 86d3727cd94f..33022fad3a45 100644
--- a/pkgs/shells/bash/5.nix
+++ b/pkgs/shells/bash/5.nix
@@ -174,12 +174,16 @@ lib.warnIf (withDocs != null)
       tests.withChecks = fa.finalPackage.overrideAttrs (attrs: {
         doCheck = true;
 
-        nativeCheckInputs = attrs.nativeCheckInputs or [ ] ++ [
-          util-linuxMinimal
-          libredirect.hook
-          glibcLocales
-          gnused
-        ];
+        nativeCheckInputs =
+          attrs.nativeCheckInputs or [ ]
+          ++ [
+            util-linuxMinimal
+            libredirect.hook
+            gnused
+          ]
+          ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
+            glibcLocales
+          ];
 
         meta = attrs.meta // {
           # Ignore Darwin for now, because the tests fail in many more ways than on Linux
diff --git a/pkgs/tools/text/gawk/gawkextlib.nix b/pkgs/tools/text/gawk/gawkextlib.nix
index 7fc2b6177fc7..a0ada358efd3 100644
--- a/pkgs/tools/text/gawk/gawkextlib.nix
+++ b/pkgs/tools/text/gawk/gawkextlib.nix
@@ -162,7 +162,9 @@ let
     mbs = buildExtension {
       inherit gawkextlib;
       name = "mbs";
-      extraBuildInputs = [ glibcLocales ];
+      extraBuildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+        glibcLocales
+      ];
       #! "spät": length: 5, mbs_length: 6, wcswidth: 4
       doCheck = !stdenv.hostPlatform.isDarwin;
     };
diff --git a/pkgs/tools/text/gnugrep/default.nix b/pkgs/tools/text/gnugrep/default.nix
index d22e3434d738..076bf6a7af5f 100644
--- a/pkgs/tools/text/gnugrep/default.nix
+++ b/pkgs/tools/text/gnugrep/default.nix
@@ -1,8 +1,8 @@
 {
   lib,
   stdenv,
+  buildPackages,
   updateAutotoolsGnuConfigScriptsHook,
-  glibcLocales,
   fetchurl,
   pcre2,
   libiconv,
@@ -49,7 +49,9 @@ stdenv.mkDerivation {
 
   nativeCheckInputs = [
     perl
-    glibcLocales
+  ]
+  ++ lib.optionals (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) [
+    buildPackages.glibcLocales
   ];
   outputs = [
     "out"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 968a10fcad00..0dafebfd72e9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -6903,24 +6903,15 @@ with pkgs;
         package = windows.mcfgthreads;
       };
 
-  # Only supported on Linux and only on glibc
-  glibcLocales =
-    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu then
-      callPackage ../development/libraries/glibc/locales.nix {
-        stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
-        withLinuxHeaders = !stdenv.cc.isGNU;
-      }
-    else
-      null;
-  glibcLocalesUtf8 =
-    if stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isGnu then
-      callPackage ../development/libraries/glibc/locales.nix {
-        stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
-        withLinuxHeaders = !stdenv.cc.isGNU;
-        allLocales = false;
-      }
-    else
-      null;
+  glibcLocales = callPackage ../development/libraries/glibc/locales.nix {
+    stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
+    withLinuxHeaders = !stdenv.cc.isGNU;
+  };
+  glibcLocalesUtf8 = callPackage ../development/libraries/glibc/locales.nix {
+    stdenv = if (!stdenv.cc.isGNU) then gccStdenv else stdenv;
+    withLinuxHeaders = !stdenv.cc.isGNU;
+    allLocales = false;
+  };
 
   glibcInfo = callPackage ../development/libraries/glibc/info.nix { };
 
