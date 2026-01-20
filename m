From: "Colin" <colin@uninsane.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: gate `glibcLocales` consistently
Date: Tue, 20 Jan 2026 03:45:56 +0000
Message-ID: <481844.patch.9cf3be9e490d@nixpkgs.nixlore.dev>
In-Reply-To: <481844@nixpkgs.nixlore.dev>
References: <481844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/481844/commits/9cf3be9e490d3809f6751b3a363594ad5368ae66
X-GitHub-Login: uninsane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if it's available, use it. if not, don't. no need for overlapping
(and redundant) checks like `isLinux` or `!isDarwin`.
---
 .../science/logic/cedille/default.nix         |  4 +--
 .../science/logic/tamarin-prover/default.nix  |  2 +-
 pkgs/by-name/bl/bluespec/package.nix          |  2 +-
 pkgs/by-name/he/hentai-at-home/package.nix    |  4 +--
 pkgs/by-name/ms/msbuild/package.nix           |  2 +-
 pkgs/by-name/ne/neovim-unwrapped/package.nix  |  4 +--
 pkgs/by-name/ra/racket/package.nix            | 26 ++++++++++---------
 pkgs/development/compilers/dotnet/vmr.nix     |  4 +--
 .../compilers/ghc/common-hadrian.nix          |  2 +-
 .../ghc/common-make-native-bignum.nix         |  2 +-
 .../haskell-modules/generic-builder.nix       | 24 +++--------------
 .../haskell-modules/generic-stack-builder.nix |  3 ++-
 .../haskell-modules/make-package-set.nix      |  4 +--
 pkgs/development/misc/resholve/oildev.nix     |  4 +--
 pkgs/development/tools/ilspycmd/default.nix   |  2 +-
 pkgs/misc/source-and-tags/default.nix         |  2 +-
 pkgs/tools/text/gawk/default.nix              |  6 ++---
 pkgs/top-level/perl-packages.nix              |  4 ++-
 18 files changed, 38 insertions(+), 63 deletions(-)

diff --git a/pkgs/applications/science/logic/cedille/default.nix b/pkgs/applications/science/logic/cedille/default.nix
index d5a9c617efb8..d51bb8520e0d 100644
--- a/pkgs/applications/science/logic/cedille/default.nix
+++ b/pkgs/applications/science/logic/cedille/default.nix
@@ -35,9 +35,7 @@ stdenv.mkDerivation rec {
   ];
 
   LANG = "en_US.UTF-8";
-  LOCALE_ARCHIVE = lib.optionalString (
-    stdenv.buildPlatform.libc == "glibc"
-  ) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
+  LOCALE_ARCHIVE = lib.optionalString (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
 
   postPatch = ''
     patchShebangs create-libraries.sh
diff --git a/pkgs/applications/science/logic/tamarin-prover/default.nix b/pkgs/applications/science/logic/tamarin-prover/default.nix
index 889613593601..17c5d60bb8e8 100644
--- a/pkgs/applications/science/logic/tamarin-prover/default.nix
+++ b/pkgs/applications/science/logic/tamarin-prover/default.nix
@@ -173,7 +173,7 @@ mkDerivation (
     postInstall = ''
       wrapProgram $out/bin/tamarin-prover \
     ''
-    + lib.optionalString stdenv.hostPlatform.isLinux ''
+    + lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocales) ''
       --set LOCALE_ARCHIVE "${glibcLocales}/lib/locale/locale-archive" \
     ''
     + ''
diff --git a/pkgs/by-name/bl/bluespec/package.nix b/pkgs/by-name/bl/bluespec/package.nix
index c5eeb8e962d9..5b6bb5e32d91 100644
--- a/pkgs/by-name/bl/bluespec/package.nix
+++ b/pkgs/by-name/bl/bluespec/package.nix
@@ -237,7 +237,7 @@ stdenv.mkDerivation rec {
 
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
   LOCALE_ARCHIVE = lib.optionalString (
-    withSuiteCheck && stdenv.hostPlatform.isLinux
+    withSuiteCheck && lib.meta.availableOn stdenv.hostPlatform glibcLocales
   ) "${glibcLocales}/lib/locale/locale-archive";
 
   nativeCheckInputs = [
diff --git a/pkgs/by-name/he/hentai-at-home/package.nix b/pkgs/by-name/he/hentai-at-home/package.nix
index 9d819530488c..a717ce723d99 100644
--- a/pkgs/by-name/he/hentai-at-home/package.nix
+++ b/pkgs/by-name/he/hentai-at-home/package.nix
@@ -23,9 +23,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   ];
 
   LANG = "en_US.UTF-8";
-  LOCALE_ARCHIVE = lib.optionalString (
-    stdenvNoCC.buildPlatform.libc == "glibc"
-  ) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
+  LOCALE_ARCHIVE = lib.optionalString (lib.meta.availableOn stdenvNoCC.buildPlatform buildPackages.glibcLocales) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
 
   makeFlags = [ "all" ];
   enableParallelBuilding = false;
diff --git a/pkgs/by-name/ms/msbuild/package.nix b/pkgs/by-name/ms/msbuild/package.nix
index 0f1e152be9c1..3c8f56601691 100644
--- a/pkgs/by-name/ms/msbuild/package.nix
+++ b/pkgs/by-name/ms/msbuild/package.nix
@@ -57,7 +57,7 @@ mkPackage rec {
 
   # https://github.com/NixOS/nixpkgs/issues/38991
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  LOCALE_ARCHIVE = lib.optionalString stdenv.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
+  LOCALE_ARCHIVE = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocales) "${glibcLocales}/lib/locale/locale-archive";
 
   postPatch = ''
     # not patchShebangs, there is /bin/bash in the body of the script as well
diff --git a/pkgs/by-name/ne/neovim-unwrapped/package.nix b/pkgs/by-name/ne/neovim-unwrapped/package.nix
index 5c03c6314b7b..a03c5d27bcdf 100644
--- a/pkgs/by-name/ne/neovim-unwrapped/package.nix
+++ b/pkgs/by-name/ne/neovim-unwrapped/package.nix
@@ -14,7 +14,7 @@
   buildPackages,
   treesitter-parsers ? import ./treesitter-parsers.nix { inherit fetchurl; },
   fixDarwinDylibNames,
-  glibcLocales ? null,
+  glibcLocales,
   procps ? null,
   versionCheckHook,
   nix-update-script,
@@ -145,7 +145,7 @@ stdenv.mkDerivation (
     ++ lib.optionals finalAttrs.finalPackage.doCheck [
       procps
     ]
-    ++ lib.optionals (glibcLocales != null && lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
+    ++ lib.optionals (lib.meta.availableOn stdenv.hostPlatform glibcLocales) [
       glibcLocales
     ]
     ++ lib.optionals (stdenv.hostPlatform.libc != "glibc") [
diff --git a/pkgs/by-name/ra/racket/package.nix b/pkgs/by-name/ra/racket/package.nix
index 03ed6377f94d..59af7972f057 100644
--- a/pkgs/by-name/ra/racket/package.nix
+++ b/pkgs/by-name/ra/racket/package.nix
@@ -89,18 +89,20 @@ minimal.overrideAttrs (
 
     dontWrapGApps = true;
 
-    preFixup = lib.optionalString (!isDarwin) ''
-      gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
-
-      find $out/bin -type f -executable -print0 |
-          while IFS= read -r -d ''' f; do
-              if test "$(file --brief --mime-type "$f")" = application/x-executable; then
-                  wrapGApp "$f"
-              fi
-          done
-
-      wrapGApp $out/lib/racket/gracket
-    '';
+    preFixup =
+      lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocales) ''
+        gappsWrapperArgs+=("--set" "LOCALE_ARCHIVE" "${glibcLocales}/lib/locale/locale-archive")
+      ''
+      + lib.optionalString (!isDarwin) ''
+        find $out/bin -type f -executable -print0 |
+            while IFS= read -r -d ''' f; do
+                if test "$(file --brief --mime-type "$f")" = application/x-executable; then
+                    wrapGApp "$f"
+                fi
+            done
+
+        wrapGApp $out/lib/racket/gracket
+      '';
 
     passthru =
       let
diff --git a/pkgs/development/compilers/dotnet/vmr.nix b/pkgs/development/compilers/dotnet/vmr.nix
index fc9390da1691..ccac8452b933 100644
--- a/pkgs/development/compilers/dotnet/vmr.nix
+++ b/pkgs/development/compilers/dotnet/vmr.nix
@@ -384,9 +384,7 @@ stdenv.mkDerivation {
 
   # https://github.com/NixOS/nixpkgs/issues/38991
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  LOCALE_ARCHIVE = lib.optionalString (
-    isLinux && lib.meta.availableOn stdenv.hostPlatform glibcLocales
-  ) "${glibcLocales}/lib/locale/locale-archive";
+  LOCALE_ARCHIVE = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocales) "${glibcLocales}/lib/locale/locale-archive";
 
   # clang: error: argument unused during compilation: '-Wa,--compress-debug-sections' [-Werror,-Wunused-command-line-argument]
   # caused by separateDebugInfo
diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index e744c5081760..18902f520f2b 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -577,7 +577,7 @@ stdenv.mkDerivation (
       ''
         export LANG="en_US.UTF-8"
       ''
-      + lib.optionalString (stdenv.buildPlatform.libc == "glibc") ''
+      + lib.optionalString (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) ''
         export LOCALE_ARCHIVE="${buildPackages.glibcLocales}/lib/locale/locale-archive"
       ''
     )
diff --git a/pkgs/development/compilers/ghc/common-make-native-bignum.nix b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
index 2300e0470ca7..82e5e3d2c06b 100644
--- a/pkgs/development/compilers/ghc/common-make-native-bignum.nix
+++ b/pkgs/development/compilers/ghc/common-make-native-bignum.nix
@@ -450,7 +450,7 @@ stdenv.mkDerivation (
       ''
         export LANG="en_US.UTF-8"
       ''
-      + lib.optionalString (stdenv.buildPlatform.libc == "glibc") ''
+      + lib.optionalString (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) ''
         export LOCALE_ARCHIVE="${buildPackages.glibcLocales}/lib/locale/locale-archive"
       ''
     )
diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 94cc50b83076..8bcd56f05eca 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -80,7 +80,6 @@ let
     removeReferencesTo
     pkg-config
     coreutils
-    glibcLocales
     emscripten
     ;
 
@@ -657,8 +656,8 @@ lib.fix (
       propagatedBuildInputs = optionals isLibrary propagatedBuildInputs;
 
       env =
-        optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
-          LOCALE_ARCHIVE = "${glibcLocales}/lib/locale/locale-archive";
+        optionalAttrs (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) {
+          LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
         }
         // env';
 
@@ -1069,24 +1068,7 @@ lib.fix (
               "NIX_${ghcCommandCaps}_LIBDIR" =
                 if ghc.isHaLVM or false then "${ghcEnv}/lib/HaLVM-${ghc.version}" else "${ghcEnv}/${ghcLibdir}";
             }
-            // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
-              # TODO: Why is this written in terms of `buildPackages`, unlike
-              # the outer `env`?
-              #
-              # According to @sternenseemann [1]:
-              #
-              # > The condition is based on `buildPlatform`, so it needs to
-              # > match. `LOCALE_ARCHIVE` is set to accompany `LANG` which
-              # > concerns things we execute on the build platform like
-              # > `haddock`.
-              # >
-              # > Arguably the outer non `buildPackages` one is incorrect and
-              # > probably works by accident in most cases since the locale
-              # > archive is not platform specific (the trouble is that it
-              # > may sometimes be impossible to cross-compile). At least
-              # > that would be my assumption.
-              #
-              # [1]: https://github.com/NixOS/nixpkgs/pull/424368#discussion_r2202683378
+            // optionalAttrs (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) {
               LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
             }
             // env';
diff --git a/pkgs/development/haskell-modules/generic-stack-builder.nix b/pkgs/development/haskell-modules/generic-stack-builder.nix
index 47e0a4086674..f6f45bc8bc85 100644
--- a/pkgs/development/haskell-modules/generic-stack-builder.nix
+++ b/pkgs/development/haskell-modules/generic-stack-builder.nix
@@ -38,7 +38,8 @@ stdenv.mkDerivation (
     # `--option sandbox false` to be able to build this
     __noChroot = true;
 
-    buildInputs = buildInputs ++ lib.optional (stdenv.hostPlatform.libc == "glibc") glibcLocales;
+    buildInputs =
+      buildInputs ++ lib.optional (lib.meta.availableOn stdenv.hostPlatform glibcLocales) glibcLocales;
 
     nativeBuildInputs = nativeBuildInputs ++ [
       ghc
diff --git a/pkgs/development/haskell-modules/make-package-set.nix b/pkgs/development/haskell-modules/make-package-set.nix
index 4b66ccb6314f..56691f8065f1 100644
--- a/pkgs/development/haskell-modules/make-package-set.nix
+++ b/pkgs/development/haskell-modules/make-package-set.nix
@@ -182,9 +182,7 @@ let
         preferLocalBuild = true;
         allowSubstitutes = false;
         LANG = "en_US.UTF-8";
-        LOCALE_ARCHIVE = pkgs.lib.optionalString (
-          buildPlatform.libc == "glibc"
-        ) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
+        LOCALE_ARCHIVE = pkgs.lib.optionalString (lib.meta.availableOn stdenv.buildPlatform buildPackages.glibcLocales) "${buildPackages.glibcLocales}/lib/locale/locale-archive";
       }
       ''
         export HOME="$TMP"
diff --git a/pkgs/development/misc/resholve/oildev.nix b/pkgs/development/misc/resholve/oildev.nix
index 7eb6314a2edc..f7b30eb5c1bb 100644
--- a/pkgs/development/misc/resholve/oildev.nix
+++ b/pkgs/development/misc/resholve/oildev.nix
@@ -94,9 +94,7 @@
     '';
 
     # See earlier note on glibcLocales TODO: verify needed?
-    LOCALE_ARCHIVE = lib.optionalString (
-      stdenv.buildPlatform.libc == "glibc"
-    ) "${glibcLocales}/lib/locale/locale-archive";
+    LOCALE_ARCHIVE = lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocales) "${glibcLocales}/lib/locale/locale-archive";
 
     # not exhaustive; sample what resholve uses as a sanity check
     pythonImportsCheck = [
diff --git a/pkgs/development/tools/ilspycmd/default.nix b/pkgs/development/tools/ilspycmd/default.nix
index 7d5dc107cf22..0d9b0f06565d 100644
--- a/pkgs/development/tools/ilspycmd/default.nix
+++ b/pkgs/development/tools/ilspycmd/default.nix
@@ -28,7 +28,7 @@ buildDotnetModule (finalAttrs: {
 
   # https://github.com/NixOS/nixpkgs/issues/38991
   # bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
-  env.LOCALE_ARCHIVE = lib.optionalString stdenvNoCC.hostPlatform.isLinux "${glibcLocales}/lib/locale/locale-archive";
+  env.LOCALE_ARCHIVE = lib.optionalString (lib.meta.availableOn stdenvNoCC.hostPlatform glibcLocales) "${glibcLocales}/lib/locale/locale-archive";
 
   dotnet-sdk = dotnetCorePackages.sdk_8_0;
 
diff --git a/pkgs/misc/source-and-tags/default.nix b/pkgs/misc/source-and-tags/default.nix
index a117beb45d5d..e1bf4b3b860c 100644
--- a/pkgs/misc/source-and-tags/default.nix
+++ b/pkgs/misc/source-and-tags/default.nix
@@ -84,7 +84,7 @@
                     # without this creating tag files for lifted-base fails
                     export LC_ALL=en_US.UTF-8
                     export LANG=en_US.UTF-8
-                    ${lib.optionalString stdenv.hostPlatform.isLinux "export LOCALE_ARCHIVE=${glibcLocales}/lib/locale/locale-archive;"}
+                    ${lib.optionalString (lib.meta.availableOn stdenv.hostPlatform glibcLocales) "export LOCALE_ARCHIVE=${glibcLocales}/lib/locale/locale-archive;"}
 
                     ${toString hasktags}/bin/hasktags --ignore-close-implementation --ctags .
                     mv tags \$TAG_FILE
diff --git a/pkgs/tools/text/gawk/default.nix b/pkgs/tools/text/gawk/default.nix
index bf9b9b3fba52..5a0c8fea8c4b 100644
--- a/pkgs/tools/text/gawk/default.nix
+++ b/pkgs/tools/text/gawk/default.nix
@@ -17,12 +17,10 @@
      || stdenv.hostPlatform.isFreeBSD
   */
   doCheck ? (interactive && stdenv.hostPlatform.isLinux),
-  glibcLocales ? null,
+  glibcLocales,
   locale ? null,
 }:
 
-assert (doCheck && stdenv.hostPlatform.isLinux) -> glibcLocales != null;
-
 stdenv.mkDerivation rec {
   pname = "gawk" + lib.optionalString interactive "-interactive";
   version = "5.3.2";
@@ -49,7 +47,7 @@ stdenv.mkDerivation rec {
   ++ lib.optionals interactive [
     removeReferencesTo
   ]
-  ++ lib.optionals (doCheck && stdenv.hostPlatform.isLinux) [
+  ++ lib.optionals (doCheck && lib.meta.availableOn stdenv.buildPlatform glibcLocales) [
     glibcLocales
   ];
 
diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
index 112db2c2d0be..ba95e5119a84 100644
--- a/pkgs/top-level/perl-packages.nix
+++ b/pkgs/top-level/perl-packages.nix
@@ -36638,7 +36638,9 @@ with self;
       url = "mirror://cpan/authors/id/K/KU/KUBOTA/Text-WrapI18N-0.06.tar.gz";
       hash = "sha256-S9KaF/DCx5LRLBAFs8J28qsPrjnACFmuF0HXlBhGpIg=";
     };
-    buildInputs = lib.optionals (!stdenv.hostPlatform.isDarwin) [ pkgs.glibcLocales ];
+    buildInputs = lib.optionals (lib.meta.availableOn stdenv.hostPlatform pkgs.glibcLocales) [
+      pkgs.glibcLocales
+    ];
     propagatedBuildInputs = [ TextCharWidth ];
     preConfigure = ''
       substituteInPlace WrapI18N.pm --replace '/usr/bin/locale' '${pkgs.unixtools.locale}/bin/locale'
