From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.mkDerivation: prepare for structuredAttrs
Date: Mon, 23 Mar 2026 12:35:11 +0000
Message-ID: <502579.patch.91cc0e65e28e@nixpkgs.nixlore.dev>
In-Reply-To: <502579@nixpkgs.nixlore.dev>
References: <502579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502579/commits/91cc0e65e28e40f0962b8572353c6f830fe8b4d8
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Consistently make bash arrays from all nix flag arrays, and expand
them at the use site.
---
 .../haskell-modules/generic-builder.nix       | 41 +++++++++++--------
 1 file changed, 24 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 6d75a2cf4057..da38778a8942 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -121,6 +121,7 @@ in
   haddockFlags ? [ ],
   description ? null,
   doCheck ? !isCross,
+  checkFlags ? [ ],
   doBenchmark ? false,
   doHoogle ? true,
   doHaddockQuickjump ? doHoogle,
@@ -663,6 +664,10 @@ let
       + lib.optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
   };
 
+  # Do not use escapeShellArgs because flags can contain $var
+  # that actually need to be expanded in the bash code
+  toBashArray = flags: "(${concatStringsSep " " (map (f: ''"${f}"'') flags)})";
+
 in
 lib.fix (
   drv:
@@ -745,8 +750,11 @@ lib.fix (
         packageConfDir="$builddir/package.conf.d"
         mkdir -p $packageConfDir
 
-        setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
-        configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
+        setupCompileFlags=${toBashArray setupCompileFlags}
+        configureFlags=${toBashArray (defaultConfigureFlags ++ configureFlags)}
+        buildFlags=${toBashArray buildFlags}
+        checkFlags=${toBashArray checkFlags}
+        haddockFlags=${toBashArray haddockFlags}
       ''
       # We build the Setup.hs on the *build* machine, and as such should only add
       # dependencies for the build machine.
@@ -836,15 +844,14 @@ lib.fix (
           test -f $i && break
         done
 
-        echo setupCompileFlags: $setupCompileFlags
-        ${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $builddir -hidir $builddir $i
+        echo setupCompileFlags: "''${setupCompileFlags[@]}"
+        ${nativeGhcCommand} "''${setupCompileFlags[@]}" --make -o Setup -odir $builddir -hidir $builddir $i
 
         runHook postCompileBuildDriver
       '';
 
       # Cabal takes flags like `--configure-option=--host=...` instead
       configurePlatforms = [ ];
-      inherit configureFlags buildFlags;
 
       # Note: the options here must be always added, regardless of whether the
       # package specifies `hardeningDisable`.
@@ -857,8 +864,8 @@ lib.fix (
       configurePhase = ''
         runHook preConfigure
 
-        echo configureFlags: $configureFlags
-        ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
+        echo configureFlags: "''${configureFlags[@]}"
+        ${setupCommand} configure "''${configureFlags[@]}" 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
         ${lib.optionalString (!allowInconsistentDependencies) ''
           if grep -E -q -z 'Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
             echo >&2 "*** abort because of serious configure-time warning from Cabal"
@@ -880,14 +887,15 @@ lib.fix (
         find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
       ''
       + ''
-        ${setupCommand} build ${buildTarget} $buildFlags
+        echo buildFlags: "''${buildFlags[@]}"
+        ${setupCommand} build ${buildTarget} "''${buildFlags[@]}"
         runHook postBuild
       '';
 
       inherit doCheck;
 
-      # Run test suite(s) and pass `checkFlags` as well as `checkFlagsArray`.
-      # `testFlags` are added to `checkFlagsArray` each prefixed with
+      # Run test suite(s) and pass `checkFlags`.
+      # `testFlags` are added to `checkFlags` each prefixed with
       # `--test-option`, so Cabal passes it to the underlying test suite binary.
       #
       # We also take care of setting GHC_PACKAGE_PATH during test suite execution,
@@ -899,26 +907,25 @@ lib.fix (
       #   plus GHC's core packages.
       checkPhase = ''
         runHook preCheck
-        checkFlagsArray+=(
-          "--show-details=streaming"
-          "--test-wrapper=${testWrapperScript}"
-          ${lib.escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
-        )
+        appendToVar checkFlags "--show-details=streaming" "--test-wrapper=${testWrapperScript}"
+        appendToVar checkFlags ${lib.escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
         export NIX_GHC_PACKAGE_PATH_FOR_TEST="''${NIX_GHC_PACKAGE_PATH_FOR_TEST:-$packageConfDir:}"
-        ${setupCommand} test ${testTargetsString} $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
+        echo checkFlags: "''${checkFlags[@]}"
+        ${setupCommand} test ${testTargetsString} "''${checkFlags[@]}"
         runHook postCheck
       '';
 
       haddockPhase = ''
         runHook preHaddock
         ${optionalString (doHaddock && isLibrary) ''
+          echo haddockFlags: "''${haddockFlags[@]}"
           ${setupCommand} haddock --html \
             ${optionalString doHoogle "--hoogle"} \
             ${optionalString doHaddockQuickjump "--quickjump"} \
             ${optionalString (isLibrary && hyperlinkSource) "--hyperlink-source"} \
             ${optionalString enableParallelBuilding "--haddock-option=-j$NIX_BUILD_CORES"} \
             --haddock-option=--no-tmp-comp-dir \
-            ${lib.concatStringsSep " " haddockFlags}
+            "''${haddockFlags[@]}"
         ''}
         runHook postHaddock
       '';
