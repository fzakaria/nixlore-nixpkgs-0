From: "Claudio Bley" <claudio.bley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] haskell: Split GHC into multiple outputs
Date: Fri, 20 Mar 2026 16:19:37 +0000
Message-ID: <501668.patch.4a3533c04aab@nixpkgs.nixlore.dev>
In-Reply-To: <501668@nixpkgs.nixlore.dev>
References: <501668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501668/commits/4a3533c04aab8181d99d6a20aeebccbb6e2d1ad0
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`lib` - contains shared libraries only
`debug` - contains debug versions of the RTS shared library

This reduces the size of the runtime closure when you choose to build a Haskell binary linking
to Haskell libraries dynamically.
---
 .../compilers/ghc/common-hadrian.nix          | 63 ++++++++++++++-
 pkgs/development/compilers/ghc/ghc_split.diff | 80 +++++++++++++++++++
 2 files changed, 141 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/development/compilers/ghc/ghc_split.diff

diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
index 33f95c9c37eb..8e19ec722936 100644
--- a/pkgs/development/compilers/ghc/common-hadrian.nix
+++ b/pkgs/development/compilers/ghc/common-hadrian.nix
@@ -230,6 +230,10 @@
             ../../tools/haskell/hadrian/disable-hyperlinked-source-extra-args.patch
         )
       ]
+      # XXX this is only tested with GHC 9.10 currently
+      ++ lib.optionals (lib.versionAtLeast version "9.10") [
+        ./ghc_split.diff
+      ]
       ++ lib.optionals (lib.versionAtLeast version "9.8" && lib.versionOlder version "9.12") [
         (fetchpatch {
           name = "enable-ignore-build-platform-mismatch.patch";
@@ -608,7 +612,7 @@ stdenv.mkDerivation (
       ''
     )
     + lib.optionalString (!stdenv.hostPlatform.isDarwin) ''
-      export NIX_LDFLAGS+=" -rpath $out/lib/ghc-${version}"
+      export NIX_LDFLAGS+=" -rpath $lib/lib/ghc-${version}"
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
       export NIX_LDFLAGS+=" -no_dtrace_dof"
@@ -748,6 +752,7 @@ stdenv.mkDerivation (
       python3
       # Tool used to update GHC's settings file in postInstall
       bootPkgs.ghc-settings-edit
+      buildPackages.removeReferencesTo
     ]
     ++ lib.optionals (stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64) [
       autoSignDarwinBinariesHook
@@ -826,6 +831,8 @@ stdenv.mkDerivation (
     outputs = [
       "out"
       "doc"
+      "lib"
+      "debug"
     ];
 
     # We need to configure the bindist *again* before installing
@@ -835,6 +842,38 @@ stdenv.mkDerivation (
     preInstall = ''
       pushd _build/bindist/*
 
+      # install RTS debug files to $debug, install other libs to $lib
+      pushd NIXOUT
+      find -type f,l -name '*_debug*.so' | \
+        while read file; do
+          targetdir="$debug/$(dirname "$file")"
+          mkdir -p "$targetdir"
+          mv "$file" -t "$targetdir"
+        done
+      mkdir $lib && cp -r * $lib/
+      popd
+
+      # fix RPATH to reference the .so libs in the nix store correctly
+      grep --binary -l -r /NIXOUT/ bin/ | while read file; do
+         mapfile -t -d : rpaths < <( patchelf --print-rpath "$file" )
+         suffix=""
+         for i in "''${!rpaths[@]}"; do
+            rpath="''${rpaths[i]}"
+            if [[ "$rpath" == */NIXOUT/* ]]; then
+               suffix="''${rpath#*/NIXOUT/}"
+               unset 'rpaths[i]'
+            fi
+         done
+         IFS=: newrpath="$lib/$suffix:''${rpaths[*]}"
+         echo "Set RPATH on $file" >&2
+         patchelf --set-rpath "$newrpath" "$file"
+      done
+
+      # fix package .conf files
+      pushd lib/package.conf.d
+      sed -i -e '/NIXOUT/{ p; s,[$]{pkgroot}/../lib/../NIXOUT/,'"$debug"'/,; }' rts-*.conf
+      substituteInPlace *.conf --replace-quiet ${"'$"}{pkgroot}/../lib/../NIXOUT/' "$lib/"
+      popd
     ''
     # the bindist configure script uses different env variables than the GHC configure script
     # see https://github.com/NixOS/nixpkgs/issues/267250 krank:ignore-line
@@ -845,13 +884,18 @@ stdenv.mkDerivation (
     ''
     # Replicate configurePhase
     + ''
-      $configureScript "''${configureFlags[@]}"
+      $configureScript "''${configureFlags[@]}" --libdir=$out/lib --libexecdir=$out/libexec
     '';
 
     postInstall = ''
       # leave bindist directory
       popd
 
+      find $lib -type f -exec remove-references-to -t $out '{}' +
+
+      # clean up: remove .copy files
+      find $out -type f -name '*.copy' -exec rm '{}' +
+
       settingsFile="$out/lib/${targetPrefix}${haskellCompilerName}/lib/settings"
 
       # Make the installed GHC use the host->target tools.
@@ -902,6 +946,21 @@ stdenv.mkDerivation (
       install -Dm 644 utils/completion/ghc.bash $out/share/bash-completion/completions/${targetPrefix}ghc
     '';
 
+    # this is weird. after the fixup phase (including patchELF) the binaries are broken
+    # (no version information available, symbol lookup error)
+    # the workaround is to add an arbitrary path to the RPATH and shrink the RPATH again.
+    postFixup = ''
+      find "$out/lib/${targetPrefix}${haskellCompilerName}/bin" -type f -executable | \
+        while read binary; do
+          if file "$binary" | grep -q "ELF"; then
+             echo "  Repairing: $(basename "$binary")"
+             p=$( patchelf --print-rpath "$binary" )
+             patchelf --set-rpath "$p:/fake/path" "$binary"
+             patchelf --shrink-rpath "$binary"
+          fi
+        done
+    '';
+
     passthru = {
       inherit bootPkgs targetPrefix haskellCompilerName;
 
diff --git a/pkgs/development/compilers/ghc/ghc_split.diff b/pkgs/development/compilers/ghc/ghc_split.diff
new file mode 100644
index 000000000000..fb7c1843f1e1
--- /dev/null
+++ b/pkgs/development/compilers/ghc/ghc_split.diff
@@ -0,0 +1,80 @@
+diff -ur -x '*.in' -x '*-nix' -x '*.py' -x '*lint' -x '*build-*' -x '*build' -x '*.sh' ghc-9.10.3-source/hadrian/src/Hadrian/BuildPath.hs ../ghc-9.10.3-source/hadrian/src/Hadrian/BuildPath.hs
+--- ghc-9.10.3-source/hadrian/src/Hadrian/BuildPath.hs	1970-01-01 00:00:01.000000000 +0000
++++ ../ghc-9.10.3-source/hadrian/src/Hadrian/BuildPath.hs	2026-03-25 13:07:18.095438381 +0000
+@@ -62,8 +62,9 @@
+     _ <- Parsec.string root *> Parsec.optional (Parsec.char '/')
+     stage <- parseStage
+     _ <- Parsec.char '/'
+-    regPath <- Parsec.string "lib/"
+-            <> Parsec.manyTill Parsec.anyChar (Parsec.try $ Parsec.string "/")
++    regPath <-
++      (Parsec.string "NIXOUT/" <> Parsec.many1 (Parsec.noneOf "/") <> Parsec.string "/" <> Parsec.string "lib/")
++      <|> (Parsec.string "lib/" <> Parsec.manyTill Parsec.anyChar (Parsec.try $ Parsec.string "/"))
+     a <- after
+     return (GhcPkgPath root stage regPath a)
+ 
+diff -ur -x '*.in' -x '*-nix' -x '*.py' -x '*lint' -x '*build-*' -x '*build' -x '*.sh' ghc-9.10.3-source/hadrian/src/Rules/BinaryDist.hs ../ghc-9.10.3-source/hadrian/src/Rules/BinaryDist.hs
+--- ghc-9.10.3-source/hadrian/src/Rules/BinaryDist.hs	1970-01-01 00:00:01.000000000 +0000
++++ ../ghc-9.10.3-source/hadrian/src/Rules/BinaryDist.hs	2026-03-26 12:16:56.432683646 +0000
+@@ -222,6 +222,7 @@
+                   IO.createFileLink version_prog versioned_runhaskell_path
+ 
+         copyDirectory (ghcBuildDir -/- "lib") bindistFilesDir
++        copyDirectory (ghcBuildDir -/- "NIXOUT") bindistFilesDir
+         copyDirectory (rtsIncludeDir)         bindistFilesDir
+         when windowsHost $ createGhcii (bindistFilesDir -/- "bin")
+ 
+@@ -548,4 +549,3 @@
+       [ "#!/bin/sh"
+       , "exec \"$(dirname \"$0\")\"/ghc --interactive \"$@\""
+       ]
+-
+diff -ur -x '*.in' -x '*-nix' -x '*.py' -x '*lint' -x '*build-*' -x '*build' -x '*.sh' ghc-9.10.3-source/hadrian/src/Rules/Library.hs ../ghc-9.10.3-source/hadrian/src/Rules/Library.hs
+--- ghc-9.10.3-source/hadrian/src/Rules/Library.hs	1970-01-01 00:00:01.000000000 +0000
++++ ../ghc-9.10.3-source/hadrian/src/Rules/Library.hs	2026-03-24 12:08:54.463849628 +0000
+@@ -25,16 +25,16 @@
+ libraryRules :: Rules ()
+ libraryRules = do
+     root <- buildRootRules
+-    root -/- "**/libHS*-*.dylib"       %> buildDynamicLib root "dylib"
+-    root -/- "**/libHS*-*.so"          %> buildDynamicLib root "so"
+-    root -/- "**/libHS*-*.dll"         %> buildDynamicLib root "dll"
++    root -/- "**/build/libHS*-*.dylib"       %> buildDynamicLib root "dylib"
++    root -/- "**/build/libHS*-*.so"          %> buildDynamicLib root "so"
++    root -/- "**/build/libHS*-*.dll"         %> buildDynamicLib root "dll"
+     root -/- "**/*.a"                  %> buildStaticLib  root
+     root -/- "**/stamp-*"              %> buildPackage root
+     priority 2 $ do
+-        root -/- "stage*/lib/**/libHS*-*.dylib" %> registerDynamicLib root "dylib"
+-        root -/- "stage*/lib/**/libHS*-*.so"    %> registerDynamicLib root "so"
+-        root -/- "stage*/lib/**/libHS*-*.dll"   %> registerDynamicLib root "dll"
+-        root -/- "stage*/lib/**/*.a"            %> registerStaticLib  root
++        root -/- "stage*/**/lib/**/libHS*-*.dylib" %> registerDynamicLib root "dylib"
++        root -/- "stage*/**/lib/**/libHS*-*.so"    %> registerDynamicLib root "so"
++        root -/- "stage*/**/lib/**/libHS*-*.dll"   %> registerDynamicLib root "dll"
++        root -/- "stage*/**/lib/**/*.a"            %> registerStaticLib  root
+         root -/- "**/HS*-*.o"   %> buildGhciLibO root
+         root -/- "**/HS*-*.p_o" %> buildGhciLibO root
+ 
+diff -ur -x '*.in' -x '*-nix' -x '*.py' -x '*lint' -x '*build-*' -x '*build' -x '*.sh' ghc-9.10.3-source/hadrian/src/Settings/Builders/Cabal.hs ../ghc-9.10.3-source/hadrian/src/Settings/Builders/Cabal.hs
+--- ghc-9.10.3-source/hadrian/src/Settings/Builders/Cabal.hs	1970-01-01 00:00:01.000000000 +0000
++++ ../ghc-9.10.3-source/hadrian/src/Settings/Builders/Cabal.hs	2026-03-26 13:06:50.455693077 +0000
+@@ -86,6 +86,7 @@
+   pkg       <- getPackage
+   package_id <- expr $ pkgUnitId stage pkg
+   let prefix = "${pkgroot}" ++ (if windowsHost then "" else "/..")
++      dynlibdir = "$libdir/../NIXOUT/$compiler/lib"
+   mconcat [ -- Don't strip libraries when cross compiling.
+             -- TODO: We need to set @--with-strip=(stripCmdPath :: Action FilePath)@,
+             -- and if it's @:@ disable stripping as well. As it is now, I believe
+@@ -103,6 +104,8 @@
+             , arg package_id
+             , arg "--prefix"
+             , arg prefix
++            , arg "--dynlibdir"
++            , arg dynlibdir
+ 
+             -- NB: this is valid only because Hadrian puts the @doc@ and
+             -- @libraries@ folders in the same relative position:
+Only in ../ghc-9.10.3-source/hadrian/src/Settings/Builders: Cabal.hs.orig
+Only in ../ghc-9.10.3-source/hadrian/src/Settings/Builders: Cabal.hs.rej
