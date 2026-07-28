From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] haskell-modules/generic-builder: inherit lib functions to higher scope
Date: Tue, 28 Jul 2026 14:06:04 +0000
Message-ID: <546701.patch.09a9d6454ade@nixpkgs.nixlore.dev>
In-Reply-To: <546701@nixpkgs.nixlore.dev>
References: <546701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546701/commits/09a9d6454ade8e154e45f8d8414d7c40aa60735e
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       | 149 ++++++++++--------
 1 file changed, 79 insertions(+), 70 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4d12e580a9c5..a9e388383da1 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -18,6 +18,30 @@
 }:
 
 let
+  inherit (lib)
+    concatMap
+    concatStringsSep
+    enableFeature
+    escapeShellArgs
+    filter
+    fix
+    genericClosure
+    getExe'
+    isDerivation
+    optional
+    optionalAttrs
+    optionalString
+    optionals
+    partition
+    splitString
+    toFile
+    toUpper
+    unsafeGetAttrPos
+    versionAtLeast
+    versionOlder
+    warnIf
+    ;
+
   isCross = stdenv.buildPlatform != stdenv.hostPlatform;
 
   crossSupport = rec {
@@ -28,7 +52,7 @@ let
     canProxyTH =
       # Using iserv-proxy with 9.4 yields
       #   no location info>: error: Dynamic loading not supported
-      lib.versionAtLeast ghc.version "9.6" && stdenv.hostPlatform.emulatorAvailable buildPackages;
+      versionAtLeast ghc.version "9.6" && stdenv.hostPlatform.emulatorAvailable buildPackages;
 
     iservWrapper =
       let
@@ -39,14 +63,14 @@ let
               enableLibraryProfiling = enableProfiling;
               enableExecutableProfiling = enableProfiling;
             };
-            buildProxy = lib.getExe' iserv-proxy.build "iserv-proxy";
-            hostProxy = lib.getExe' (overrides iserv-proxy.host) (
+            buildProxy = getExe' iserv-proxy.build "iserv-proxy";
+            hostProxy = getExe' (overrides iserv-proxy.host) (
               "iserv-proxy-interpreter" + stdenv.hostPlatform.extensions.executable
             );
           in
-          buildPackages.writeShellScriptBin ("iserv-wrapper" + lib.optionalString enableProfiling "-prof") ''
+          buildPackages.writeShellScriptBin ("iserv-wrapper" + optionalString enableProfiling "-prof") ''
             set -euo pipefail
-            ${lib.optionalString stdenv.hostPlatform.isWindows "export WINEDEBUG=-all WINEPREFIX=$TMP"}
+            ${optionalString stdenv.hostPlatform.isWindows "export WINEDEBUG=-all WINEPREFIX=$TMP"}
             ${buildProxy} $@ --pipe ${emulator} ${hostProxy} tmp --stdio
           '';
 
@@ -159,7 +183,7 @@ in
   mainProgram ? null,
   doCoverage ? false,
   doHaddock ? !(ghc.isHaLVM or false) && (ghc.hasHaddock or true),
-  doHaddockInterfaces ? doHaddock && lib.versionAtLeast ghc.version "9.0.1",
+  doHaddockInterfaces ? doHaddock && versionAtLeast ghc.version "9.0.1",
   passthru ? { },
   pkg-configDepends ? [ ],
   libraryPkgconfigDepends ? [ ],
@@ -176,7 +200,7 @@ in
   benchmarkFrameworkDepends ? [ ],
   # testTarget is deprecated. Use testTargets instead.
   testTarget ? "",
-  testTargets ? lib.strings.splitString " " testTarget,
+  testTargets ? splitString " " testTarget,
   testFlags ? [ ],
   broken ? false,
   preCompileBuildDriver ? null,
@@ -205,7 +229,7 @@ in
   coreSetup ? false, # Use only core packages to build Setup.hs.
   useCpphs ? false,
   hardeningDisable ? null,
-  enableObjectDeterminism ? lib.versionAtLeast ghc.version "9.12",
+  enableObjectDeterminism ? versionAtLeast ghc.version "9.12",
   enableSeparateBinOutput ? false,
   enableSeparateDataOutput ? false,
   enableSeparateDocOutput ? doHaddock,
@@ -247,7 +271,7 @@ in
   # GHC >= 9.3 by default. This option allows overriding this behavior manually
   # if mismatching Cabal and GHC versions are used.
   # See also <https://github.com/haskell/cabal/issues/8455>.
-  __propagatePkgConfigDepends ? lib.versionAtLeast ghc.version "9.3",
+  __propagatePkgConfigDepends ? versionAtLeast ghc.version "9.3",
   # Propagation can easily lead to the argv limit being exceeded in linker or C
   # compiler invocations. To work around this we can only propagate derivations
   # that are known to provide pkg-config modules, as indicated by the presence
@@ -270,17 +294,6 @@ assert stdenv.hostPlatform.isWindows -> enableStaticLibraries == false;
 assert stdenv.hostPlatform.isWasm -> enableStaticLibraries == false;
 
 let
-
-  inherit (lib)
-    optional
-    optionals
-    optionalString
-    versionAtLeast
-    concatStringsSep
-    enableFeature
-    optionalAttrs
-    ;
-
   isHaLVM = ghc.isHaLVM or false;
 
   # GHC used for building Setup.hs
@@ -301,7 +314,7 @@ let
     name = "${pname}-${version}-r${revision}.cabal";
   };
 
-  defaultSetupHs = builtins.toFile "Setup.hs" ''
+  defaultSetupHs = toFile "Setup.hs" ''
     import Distribution.Simple
     main = defaultMain
   '';
@@ -317,7 +330,7 @@ let
   #
   #   author: John Doe <john-doe@example.com>
   #   description: The purpose of this library is to do foo and bar among other things
-  unprettyConf = builtins.toFile "unpretty-cabal-conf.awk" ''
+  unprettyConf = toFile "unpretty-cabal-conf.awk" ''
     /^[^ ]+:/ {
       # When the line starts with a new field, terminate the previous one with a newline
       if (started == 1) print ""
@@ -362,20 +375,20 @@ let
         "-pgmi"
         crossSupport.iservWrapper
       ]
-      ++ lib.optionals stdenv.hostPlatform.isWindows [
+      ++ optionals stdenv.hostPlatform.isWindows [
         "-L${windows.pthreads}/bin"
         "-L${windows.pthreads}/lib"
       ]
     )
   );
 
-  makeGhcOptions = opts: lib.concatStringsSep " " (map (opt: "--ghc-option=${opt}") opts);
+  makeGhcOptions = opts: concatStringsSep " " (map (opt: "--ghc-option=${opt}") opts);
 
   defaultConfigureFlags = [
     "--verbose"
     "--prefix=$out"
     # Note: This must be kept in sync manually with mkGhcLibdir
-    ("--libdir=\\$prefix/lib/\\$compiler" + lib.optionalString (ghc ? hadrian) "/lib")
+    ("--libdir=\\$prefix/lib/\\$compiler" + optionalString (ghc ? hadrian) "/lib")
     "--libsubdir=\\$abi/\\$libname"
     (optionalString enableSeparateDataOutput "--datadir=$data/share/${ghcNameWithPrefix}")
     (optionalString enableSeparateDocOutput "--docdir=${docdir "$doc"}")
@@ -460,35 +473,33 @@ let
       # meta.pkgConfigModules will be filtered out, otherwise all packages in
       # buildInputs and propagatePlainBuildInputs are propagated.
       propagateValue =
-        drv: lib.isDerivation drv && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
+        drv: isDerivation drv && (__onlyPropagateKnownPkgConfigModules -> drv ? meta.pkgConfigModules);
 
       # Take list of derivations and return list of the transitive dependency
       # closure, only taking into account buildInputs. Loosely based on
       # closePropagationFast.
       propagatePlainBuildInputs =
         drvs:
-        map (i: i.val) (
-          builtins.genericClosure {
-            startSet = map (drv: {
-              key = drv.outPath;
-              val = drv;
-            }) (builtins.filter propagateValue drvs);
-            operator =
-              { val, ... }:
-              builtins.concatMap (
-                drv:
-                if propagateValue drv then
-                  [
-                    {
-                      key = drv.outPath;
-                      val = drv;
-                    }
-                  ]
-                else
-                  [ ]
-              ) (val.buildInputs or [ ] ++ val.propagatedBuildInputs or [ ]);
-          }
-        );
+        map (i: i.val) (genericClosure {
+          startSet = map (drv: {
+            key = drv.outPath;
+            val = drv;
+          }) (filter propagateValue drvs);
+          operator =
+            { val, ... }:
+            concatMap (
+              drv:
+              if propagateValue drv then
+                [
+                  {
+                    key = drv.outPath;
+                    val = drv;
+                  }
+                ]
+              else
+                [ ]
+            ) (val.buildInputs or [ ] ++ val.propagatedBuildInputs or [ ]);
+        });
     in
 
     if __propagatePkgConfigDepends then
@@ -507,7 +518,7 @@ let
   ]
   # CC_FOR_BUILD may be necessary if we have no C preprocessor for the host
   # platform. See crossCabalFlags above for more details.
-  ++ lib.optionals (!stdenv.hasCC) [ buildPackages.stdenv.cc ];
+  ++ optionals (!stdenv.hasCC) [ buildPackages.stdenv.cc ];
   collectedToolDepends =
     buildTools
     ++ libraryToolDepends
@@ -559,8 +570,7 @@ let
 
   ghcNameWithPrefix = "${ghc.targetPrefix}${ghc.haskellCompilerName}";
   mkGhcLibdir =
-    ghc:
-    "lib/${ghc.targetPrefix}${ghc.haskellCompilerName}" + lib.optionalString (ghc ? hadrian) "/lib";
+    ghc: "lib/${ghc.targetPrefix}${ghc.haskellCompilerName}" + optionalString (ghc ? hadrian) "/lib";
   ghcLibdir = mkGhcLibdir ghc;
 
   nativeGhcCommand = "${nativeGhc.targetPrefix}ghc";
@@ -615,9 +625,9 @@ let
   '';
 
   testTargetsString =
-    lib.warnIf (testTarget != "")
+    warnIf (testTarget != "")
       "haskellPackages.mkDerivation: testTarget is deprecated. Use testTargets instead"
-      (lib.concatStringsSep " " testTargets);
+      (concatStringsSep " " testTargets);
 
   env' = {
     LANG = "en_US.UTF-8"; # GHC needs the locale configured during the Haddock phase.
@@ -627,14 +637,14 @@ let
   # Works around https://gitlab.haskell.org/ghc/ghc/-/issues/23456. krank:ignore-line
   # A fix was included in GHC 9.10.* and backported to 9.6.5 and 9.8.2 (but we no longer
   # ship 9.8.1).
-  // optionalAttrs (lib.versionOlder ghc.version "9.6.5" && stdenv.hasCC && stdenv.cc.isClang) {
+  // optionalAttrs (versionOlder ghc.version "9.6.5" && stdenv.hasCC && stdenv.cc.isClang) {
     NIX_CFLAGS_COMPILE =
       "-Wno-error=int-conversion"
-      + lib.optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
+      + optionalString (env ? NIX_CFLAGS_COMPILE) (" " + env.NIX_CFLAGS_COMPILE);
   };
 
 in
-lib.fix (
+fix (
   drv:
 
   stdenv.mkDerivation (
@@ -651,7 +661,7 @@ lib.fix (
 
       setOutputFlags = false;
 
-      pos = builtins.unsafeGetAttrPos "pname" args;
+      pos = unsafeGetAttrPos "pname" args;
 
       prePhases = [ "setupCompilerEnvironmentPhase" ];
       preConfigurePhases = [ "compileBuildDriverPhase" ];
@@ -683,7 +693,7 @@ lib.fix (
         + "\n"
         # cabal2nix-generated expressions run hpack not until prePatch to create
         # the .cabal file (if necessary)
-        + lib.optionalString (!dontConvertCabalFileToUnix) ''
+        + optionalString (!dontConvertCabalFileToUnix) ''
           sed -i -e 's/\r$//' *.cabal
         '';
 
@@ -811,15 +821,14 @@ lib.fix (
       # Note: the options here must be always added, regardless of whether the
       # package specifies `hardeningDisable`.
       hardeningDisable =
-        lib.optionals (args ? hardeningDisable) hardeningDisable
-        ++ lib.optional (ghc.isHaLVM or false) "all";
+        optionals (args ? hardeningDisable) hardeningDisable ++ optional (ghc.isHaLVM or false) "all";
 
       configurePhase = ''
         runHook preConfigure
 
         echo configureFlags: $configureFlags
         ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
-        ${lib.optionalString (!allowInconsistentDependencies) ''
+        ${optionalString (!allowInconsistentDependencies) ''
           if grep -E -q -z 'Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
             echo >&2 "*** abort because of serious configure-time warning from Cabal"
             exit 1
@@ -832,7 +841,7 @@ lib.fix (
       buildPhase = ''
         runHook preBuild
       ''
-      + lib.optionalString (previousIntermediates != null) ''
+      + optionalString (previousIntermediates != null) ''
         mkdir -p dist;
         rm -r dist/build
         cp -r ${previousIntermediates}/${intermediatesDir}/build dist/build
@@ -862,7 +871,7 @@ lib.fix (
         checkFlagsArray+=(
           "--show-details=streaming"
           "--test-wrapper=${testWrapperScript}"
-          ${lib.escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
+          ${escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
         )
         export NIX_GHC_PACKAGE_PATH_FOR_TEST="''${NIX_GHC_PACKAGE_PATH_FOR_TEST:-$packageConfDir:}"
         ${setupCommand} test ${testTargetsString} $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
@@ -878,7 +887,7 @@ lib.fix (
             ${optionalString (isLibrary && hyperlinkSource) "--hyperlink-source"} \
             ${optionalString enableParallelBuilding "--haddock-option=-j$NIX_BUILD_CORES"} \
             --haddock-option=--no-tmp-comp-dir \
-            ${lib.concatStringsSep " " haddockFlags}
+            ${concatStringsSep " " haddockFlags}
         ''}
         runHook postHaddock
       '';
@@ -982,7 +991,7 @@ lib.fix (
             setupHaskellDepends
             ;
         }
-        // lib.optionalAttrs doCheck {
+        // optionalAttrs doCheck {
           inherit
             testDepends
             testFrameworkDepends
@@ -992,7 +1001,7 @@ lib.fix (
             testToolDepends
             ;
         }
-        // lib.optionalAttrs doBenchmark {
+        // optionalAttrs doBenchmark {
           inherit
             benchmarkDepends
             benchmarkFrameworkDepends
@@ -1009,7 +1018,7 @@ lib.fix (
           inherit propagatedBuildInputs otherBuildInputs allPkgconfigDepends;
           haskellBuildInputs = isHaskellPartition.right;
           systemBuildInputs = isHaskellPartition.wrong;
-          isHaskellPartition = lib.partition isHaskellPkg (
+          isHaskellPartition = partition isHaskellPkg (
             propagatedBuildInputs ++ otherBuildInputs ++ depsBuildBuild ++ nativeBuildInputs
           );
         };
@@ -1057,15 +1066,15 @@ lib.fix (
               buildHaskellPackages.ghcWithPackages (_: setupHaskellDepends);
 
             ghcEnv = withPackages (
-              _: otherBuildInputsHaskell ++ propagatedBuildInputs ++ lib.optionals (!isCross) setupHaskellDepends
+              _: otherBuildInputsHaskell ++ propagatedBuildInputs ++ optionals (!isCross) setupHaskellDepends
             );
 
-            ghcCommandCaps = lib.toUpper ghcCommand';
+            ghcCommandCaps = toUpper ghcCommand';
           in
           runCommandCC name {
             inherit shellHook;
 
-            depsBuildBuild = lib.optional isCross ghcEnvForBuild;
+            depsBuildBuild = optional isCross ghcEnvForBuild;
             nativeBuildInputs = [
               ghcEnv
             ]
