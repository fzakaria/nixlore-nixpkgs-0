From: "Eman Resu" <elevenaka11@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages: avoid massive chain of optionalAttrs
Date: Wed, 15 Jul 2026 05:14:04 +0000
Message-ID: <542082.patch.62de022b90b0@nixpkgs.nixlore.dev>
In-Reply-To: <542082@nixpkgs.nixlore.dev>
References: <542082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/542082/commits/62de022b90b07235d3b2e42ebf254a020d1db947
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/generic-builder.nix       | 958 +++++++++---------
 1 file changed, 481 insertions(+), 477 deletions(-)

diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
index 4d12e580a9c5..07c5b93b5418 100644
--- a/pkgs/development/haskell-modules/generic-builder.nix
+++ b/pkgs/development/haskell-modules/generic-builder.nix
@@ -637,505 +637,509 @@ in
 lib.fix (
   drv:
 
-  stdenv.mkDerivation (
-    {
-      inherit pname version;
+  stdenv.mkDerivation {
+    inherit pname version;
 
-      outputs = [
-        "out"
-      ]
-      ++ (optional enableSeparateDataOutput "data")
-      ++ (optional enableSeparateDocOutput "doc")
-      ++ (optional enableSeparateBinOutput "bin")
-      ++ (optional enableSeparateIntermediatesOutput "intermediates");
-
-      setOutputFlags = false;
-
-      pos = builtins.unsafeGetAttrPos "pname" args;
-
-      prePhases = [ "setupCompilerEnvironmentPhase" ];
-      preConfigurePhases = [ "compileBuildDriverPhase" ];
-      preInstallPhases = [ "haddockPhase" ];
-
-      inherit src;
-
-      inherit depsBuildBuild nativeBuildInputs;
-      buildInputs =
-        otherBuildInputs
-        ++ optionals (!isLibrary) propagatedBuildInputs
-        # For patchShebangsAuto in fixupPhase
-        ++ optionals stdenv.hostPlatform.isGhcjs [ nodejs ];
-      propagatedBuildInputs = optionals isLibrary propagatedBuildInputs;
-
-      env =
-        optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
-          # To match LANG for e.g. haddock
-          LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
-        }
-        // env';
-
-      prePatch =
-        optionalString (editedCabalFile != null) ''
-          echo "Replace Cabal file with edited version from ${newCabalFileUrl}."
-          cp ${newCabalFile} ${pname}.cabal
-        ''
-        + prePatch
-        + "\n"
-        # cabal2nix-generated expressions run hpack not until prePatch to create
-        # the .cabal file (if necessary)
-        + lib.optionalString (!dontConvertCabalFileToUnix) ''
-          sed -i -e 's/\r$//' *.cabal
-        '';
-
-      postPatch =
-        optionalString jailbreak ''
-          echo "Run jailbreak-cabal to lift version restrictions on build inputs."
-          ${jailbreak-cabal}/bin/jailbreak-cabal *.cabal
-        ''
-        + postPatch;
-
-      setupCompilerEnvironmentPhase = ''
-        NIX_BUILD_CORES=$(( NIX_BUILD_CORES < ${toString maxBuildCores} ? NIX_BUILD_CORES : ${toString maxBuildCores} ))
-        runHook preSetupCompilerEnvironment
-
-        echo "Build with ${ghc}."
-        ${optionalString (isLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
-
-        builddir="$(mktemp -d)"
-        setupPackageConfDir="$builddir/setup-package.conf.d"
-        mkdir -p $setupPackageConfDir
-        packageConfDir="$builddir/package.conf.d"
-        mkdir -p $packageConfDir
-
-        setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
-        configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
-      ''
-      # We build the Setup.hs on the *build* machine, and as such should only add
-      # dependencies for the build machine.
-      #
-      # pkgs* arrays defined in stdenv/setup.hs
-      + ''
-        for p in "''${pkgsBuildBuild[@]}" "''${pkgsBuildHost[@]}" "''${pkgsBuildTarget[@]}"; do
-          ${buildPkgDb nativeGhc "$setupPackageConfDir"}
-        done
-        ${nativeGhcCommand}-pkg --package-db="$setupPackageConfDir" recache
-      ''
-      # For normal components
-      + ''
-        for p in "''${pkgsHostHost[@]}" "''${pkgsHostTarget[@]}"; do
-          ${buildPkgDb ghc "$packageConfDir"}
-          if [ -d "$p/include" ]; then
-            appendToVar configureFlags "--extra-include-dirs=$p/include"
-          fi
-          if [ -d "$p/lib" ]; then
-            appendToVar configureFlags "--extra-lib-dirs=$p/lib"
-          fi
-          if [[ -d "$p/Library/Frameworks" ]]; then
-            appendToVar configureFlags "--extra-framework-dirs=$p/Library/Frameworks"
-          fi
-      ''
-      + ''
-        done
-      ''
-      + (optionalString stdenv.hostPlatform.isGhcjs ''
-        export EM_CACHE="$(realpath "$(mktemp -d emcache.XXXXXXXXXX)")"
-        cp -Lr ${emscripten}/share/emscripten/cache/* "$EM_CACHE/"
-        chmod u+rwX -R "$EM_CACHE"
-      '')
-      # only use the links hack if we're actually building dylibs. otherwise, the
-      # "dynamic-library-dirs" point to nonexistent paths, and the ln command becomes
-      # "ln -s $out/lib/links", which tries to recreate the links dir and fails
-      #
-      # Note: We need to disable this work-around when using intermediate build
-      # products from a prior build because otherwise Nix will change permissions on
-      # the `$out/lib/links` directory to read-only when the build is done after the
-      # dist directory has already been exported, which triggers an unnecessary
-      # rebuild of modules included in the exported dist directory.
-      + (optionalString
-        (
-          stdenv.hostPlatform.isDarwin
-          && (enableSharedLibraries || enableSharedExecutables)
-          && !enableSeparateIntermediatesOutput
-        )
-        ''
-          # Work around a limit in the macOS Sierra linker on the number of paths
-          # referenced by any one dynamic library:
-          #
-          # Create a local directory with symlinks of the *.dylib (macOS shared
-          # libraries) from all the dependencies.
-          local dynamicLinksDir="$out/lib/links"
-          mkdir -p $dynamicLinksDir
-
-          # Unprettify all package conf files before reading/writing them
-          for d in "$packageConfDir/"*; do
-            # gawk -i inplace seems to strip the last newline
-            gawk -f ${unprettyConf} "$d" > tmp
-            mv tmp "$d"
-          done
+    outputs = [
+      "out"
+    ]
+    ++ (optional enableSeparateDataOutput "data")
+    ++ (optional enableSeparateDocOutput "doc")
+    ++ (optional enableSeparateBinOutput "bin")
+    ++ (optional enableSeparateIntermediatesOutput "intermediates");
 
-          for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
-            for lib in "$d/"*.{dylib,so}; do
-              # Allow overwriting because C libs can be pulled in multiple times.
-              ln -sf "$lib" "$dynamicLinksDir"
-            done
-          done
-          # Edit the local package DB to reference the links directory.
-          for f in "$packageConfDir/"*.conf; do
-            sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," "$f"
-          done
-        ''
-      )
-      + ''
-        ${ghcCommand}-pkg --package-db="$packageConfDir" recache
+    setOutputFlags = false;
 
-        runHook postSetupCompilerEnvironment
-      '';
+    pos = builtins.unsafeGetAttrPos "pname" args;
 
-      compileBuildDriverPhase = ''
-        runHook preCompileBuildDriver
+    prePhases = [ "setupCompilerEnvironmentPhase" ];
+    preConfigurePhases = [ "compileBuildDriverPhase" ];
+    preInstallPhases = [ "haddockPhase" ];
 
-        for i in Setup.hs Setup.lhs ${defaultSetupHs}; do
-          test -f $i && break
-        done
+    inherit src;
 
-        echo setupCompileFlags: $setupCompileFlags
-        ${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $builddir -hidir $builddir $i
+    inherit depsBuildBuild nativeBuildInputs;
+    buildInputs =
+      otherBuildInputs
+      ++ optionals (!isLibrary) propagatedBuildInputs
+      # For patchShebangsAuto in fixupPhase
+      ++ optionals stdenv.hostPlatform.isGhcjs [ nodejs ];
+    propagatedBuildInputs = optionals isLibrary propagatedBuildInputs;
 
-        runHook postCompileBuildDriver
-      '';
+    env =
+      optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
+        # To match LANG for e.g. haddock
+        LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
+      }
+      // env';
 
-      # Cabal takes flags like `--configure-option=--host=...` instead
-      configurePlatforms = [ ];
-      inherit configureFlags buildFlags;
-
-      # Note: the options here must be always added, regardless of whether the
-      # package specifies `hardeningDisable`.
-      hardeningDisable =
-        lib.optionals (args ? hardeningDisable) hardeningDisable
-        ++ lib.optional (ghc.isHaLVM or false) "all";
-
-      configurePhase = ''
-        runHook preConfigure
-
-        echo configureFlags: $configureFlags
-        ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
-        ${lib.optionalString (!allowInconsistentDependencies) ''
-          if grep -E -q -z 'Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
-            echo >&2 "*** abort because of serious configure-time warning from Cabal"
-            exit 1
-          fi
-        ''}
-
-        runHook postConfigure
+    prePatch =
+      optionalString (editedCabalFile != null) ''
+        echo "Replace Cabal file with edited version from ${newCabalFileUrl}."
+        cp ${newCabalFile} ${pname}.cabal
+      ''
+      + prePatch
+      + "\n"
+      # cabal2nix-generated expressions run hpack not until prePatch to create
+      # the .cabal file (if necessary)
+      + lib.optionalString (!dontConvertCabalFileToUnix) ''
+        sed -i -e 's/\r$//' *.cabal
       '';
 
-      buildPhase = ''
-        runHook preBuild
+    postPatch =
+      optionalString jailbreak ''
+        echo "Run jailbreak-cabal to lift version restrictions on build inputs."
+        ${jailbreak-cabal}/bin/jailbreak-cabal *.cabal
       ''
-      + lib.optionalString (previousIntermediates != null) ''
-        mkdir -p dist;
-        rm -r dist/build
-        cp -r ${previousIntermediates}/${intermediatesDir}/build dist/build
-        find dist/build -exec chmod u+w {} +
-        find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
+      + postPatch;
+
+    setupCompilerEnvironmentPhase = ''
+      NIX_BUILD_CORES=$(( NIX_BUILD_CORES < ${toString maxBuildCores} ? NIX_BUILD_CORES : ${toString maxBuildCores} ))
+      runHook preSetupCompilerEnvironment
+
+      echo "Build with ${ghc}."
+      ${optionalString (isLibrary && hyperlinkSource) "export PATH=${hscolour}/bin:$PATH"}
+
+      builddir="$(mktemp -d)"
+      setupPackageConfDir="$builddir/setup-package.conf.d"
+      mkdir -p $setupPackageConfDir
+      packageConfDir="$builddir/package.conf.d"
+      mkdir -p $packageConfDir
+
+      setupCompileFlags="${concatStringsSep " " setupCompileFlags}"
+      configureFlags="${concatStringsSep " " defaultConfigureFlags} $configureFlags"
+    ''
+    # We build the Setup.hs on the *build* machine, and as such should only add
+    # dependencies for the build machine.
+    #
+    # pkgs* arrays defined in stdenv/setup.hs
+    + ''
+      for p in "''${pkgsBuildBuild[@]}" "''${pkgsBuildHost[@]}" "''${pkgsBuildTarget[@]}"; do
+        ${buildPkgDb nativeGhc "$setupPackageConfDir"}
+      done
+      ${nativeGhcCommand}-pkg --package-db="$setupPackageConfDir" recache
+    ''
+    # For normal components
+    + ''
+      for p in "''${pkgsHostHost[@]}" "''${pkgsHostTarget[@]}"; do
+        ${buildPkgDb ghc "$packageConfDir"}
+        if [ -d "$p/include" ]; then
+          appendToVar configureFlags "--extra-include-dirs=$p/include"
+        fi
+        if [ -d "$p/lib" ]; then
+          appendToVar configureFlags "--extra-lib-dirs=$p/lib"
+        fi
+        if [[ -d "$p/Library/Frameworks" ]]; then
+          appendToVar configureFlags "--extra-framework-dirs=$p/Library/Frameworks"
+        fi
+    ''
+    + ''
+      done
+    ''
+    + (optionalString stdenv.hostPlatform.isGhcjs ''
+      export EM_CACHE="$(realpath "$(mktemp -d emcache.XXXXXXXXXX)")"
+      cp -Lr ${emscripten}/share/emscripten/cache/* "$EM_CACHE/"
+      chmod u+rwX -R "$EM_CACHE"
+    '')
+    # only use the links hack if we're actually building dylibs. otherwise, the
+    # "dynamic-library-dirs" point to nonexistent paths, and the ln command becomes
+    # "ln -s $out/lib/links", which tries to recreate the links dir and fails
+    #
+    # Note: We need to disable this work-around when using intermediate build
+    # products from a prior build because otherwise Nix will change permissions on
+    # the `$out/lib/links` directory to read-only when the build is done after the
+    # dist directory has already been exported, which triggers an unnecessary
+    # rebuild of modules included in the exported dist directory.
+    + (optionalString
+      (
+        stdenv.hostPlatform.isDarwin
+        && (enableSharedLibraries || enableSharedExecutables)
+        && !enableSeparateIntermediatesOutput
+      )
       ''
-      + ''
-        ${setupCommand} build ${buildTarget} $buildFlags
-        runHook postBuild
-      '';
-
-      inherit doCheck;
-
-      # Run test suite(s) and pass `checkFlags` as well as `checkFlagsArray`.
-      # `testFlags` are added to `checkFlagsArray` each prefixed with
-      # `--test-option`, so Cabal passes it to the underlying test suite binary.
-      #
-      # We also take care of setting GHC_PACKAGE_PATH during test suite execution,
-      # so it can run GHC(i) with build dependencies available:
-      # - If NIX_GHC_PACKAGE_PATH_FOR_TEST is set, it become the value of GHC_PACKAGE_PATH
-      #   while the test suite is executed.
-      # - If it is empty, it'll be unset during test suite execution.
-      # - Otherwise GHC_PACKAGE_PATH will have the package db used for configuring
-      #   plus GHC's core packages.
-      checkPhase = ''
-        runHook preCheck
-        checkFlagsArray+=(
-          "--show-details=streaming"
-          "--test-wrapper=${testWrapperScript}"
-          ${lib.escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
-        )
-        export NIX_GHC_PACKAGE_PATH_FOR_TEST="''${NIX_GHC_PACKAGE_PATH_FOR_TEST:-$packageConfDir:}"
-        ${setupCommand} test ${testTargetsString} $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
-        runHook postCheck
-      '';
-
-      haddockPhase = ''
-        runHook preHaddock
-        ${optionalString (doHaddock && isLibrary) ''
-          ${setupCommand} haddock --html \
-            ${optionalString doHoogle "--hoogle"} \
-            ${optionalString doHaddockQuickjump "--quickjump"} \
-            ${optionalString (isLibrary && hyperlinkSource) "--hyperlink-source"} \
-            ${optionalString enableParallelBuilding "--haddock-option=-j$NIX_BUILD_CORES"} \
-            --haddock-option=--no-tmp-comp-dir \
-            ${lib.concatStringsSep " " haddockFlags}
-        ''}
-        runHook postHaddock
-      '';
-
-      installPhase = ''
-        runHook preInstall
-
-        ${
-          if !isLibrary && buildTarget == "" then
-            "${setupCommand} install"
-          # ^^ if the project is not a library, and no build target is specified, we can just use "install".
-          else if !isLibrary then
-            "${setupCommand} copy ${buildTarget}"
-          # ^^ if the project is not a library, and we have a build target, then use "copy" to install
-          # just the target specified; "install" will error here, since not all targets have been built.
-          else
-            ''
-              ${setupCommand} copy ${buildTarget}
-              local packageConfDir="$out/${ghcLibdir}/package.conf.d"
-              local packageConfFile="$packageConfDir/${pname}-${version}.conf"
-              mkdir -p "$packageConfDir"
-              ${setupCommand} register --gen-pkg-config=$packageConfFile
-              if [ -d "$packageConfFile" ]; then
-                mv "$packageConfFile/"* "$packageConfDir"
-                rmdir "$packageConfFile"
-              fi
-              for packageConfFile in "$packageConfDir/"*; do
-                local pkgId=$(gawk -f ${unprettyConf} "$packageConfFile" \
-                  | grep '^id:' | cut -d' ' -f2)
-                mv "$packageConfFile" "$packageConfDir/$pkgId.conf"
-              done
-
-              # delete confdir if there are no libraries
-              find $packageConfDir -maxdepth 0 -empty -delete;
-            ''
-        }
-
-
-        ${optionalString doCoverage "mkdir -p $out/share && cp -r dist/hpc $out/share"}
-
-        ${optionalString jsexe.shouldCopy ''
-          for jsexeDir in dist/build/*/*.jsexe; do
-            bn=$(basename $jsexeDir)
-            exe="''${bn%.jsexe}"
-            cp -r dist/build/$exe/$exe.jsexe ${binDir}
-          done
-        ''}
-
-        ${optionalString enableSeparateDocOutput ''
-          for x in ${docdir "$doc"}"/html/src/"*.html; do
-            remove-references-to -t $out $x
-          done
-          mkdir -p $doc
-        ''}
-        ${optionalString enableSeparateDataOutput "mkdir -p $data"}
-
-        runHook postInstall
-      '';
+        # Work around a limit in the macOS Sierra linker on the number of paths
+        # referenced by any one dynamic library:
+        #
+        # Create a local directory with symlinks of the *.dylib (macOS shared
+        # libraries) from all the dependencies.
+        local dynamicLinksDir="$out/lib/links"
+        mkdir -p $dynamicLinksDir
+
+        # Unprettify all package conf files before reading/writing them
+        for d in "$packageConfDir/"*; do
+          # gawk -i inplace seems to strip the last newline
+          gawk -f ${unprettyConf} "$d" > tmp
+          mv tmp "$d"
+        done
 
-      ${if doInstallIntermediates then "installIntermediatesPhase" else null} = ''
-        runHook preInstallIntermediates
-        intermediatesOutput=${if enableSeparateIntermediatesOutput then "$intermediates" else "$out"}
-        installIntermediatesDir="$intermediatesOutput/${intermediatesDir}"
-        mkdir -p "$installIntermediatesDir"
-        cp -r dist/build "$installIntermediatesDir"
-        runHook postInstallIntermediates
-
-        ${optionalString jsexe.shouldSymlink ''
-          for jsexeDir in $installIntermediatesDir/build/*/*.jsexe; do
-            bn=$(basename $jsexeDir)
-            exe="''${bn%.jsexe}"
-            (cd ${binDir} && ln -s $installIntermediatesDir/build/$exe/$exe.jsexe)
+        for d in $(grep '^dynamic-library-dirs:' "$packageConfDir"/* | cut -d' ' -f2- | tr ' ' '\n' | sort -u); do
+          for lib in "$d/"*.{dylib,so}; do
+            # Allow overwriting because C libs can be pulled in multiple times.
+            ln -sf "$lib" "$dynamicLinksDir"
           done
-        ''}
-      '';
-
-      passthru = passthru // rec {
-
-        inherit pname version disallowGhcReference;
-
-        compiler = ghc;
-
-        # All this information is intended just for `shellFor`.  It should be
-        # considered unstable and indeed we knew how to keep it private we would.
-        getCabalDeps = {
-          inherit
-            buildDepends
-            buildTools
-            executableFrameworkDepends
-            executableHaskellDepends
-            executablePkgconfigDepends
-            executableSystemDepends
-            executableToolDepends
-            extraLibraries
-            libraryFrameworkDepends
-            libraryHaskellDepends
-            libraryPkgconfigDepends
-            librarySystemDepends
-            libraryToolDepends
-            pkg-configDepends
-            setupHaskellDepends
-            ;
-        }
-        // lib.optionalAttrs doCheck {
-          inherit
-            testDepends
-            testFrameworkDepends
-            testHaskellDepends
-            testPkgconfigDepends
-            testSystemDepends
-            testToolDepends
-            ;
-        }
-        // lib.optionalAttrs doBenchmark {
-          inherit
-            benchmarkDepends
-            benchmarkFrameworkDepends
-            benchmarkHaskellDepends
-            benchmarkPkgconfigDepends
-            benchmarkSystemDepends
-            benchmarkToolDepends
-            ;
-        };
-
-        # Attributes for the old definition of `shellFor`. Should be removed but
-        # this predates the warning at the top of `getCabalDeps`.
-        getBuildInputs = rec {
-          inherit propagatedBuildInputs otherBuildInputs allPkgconfigDepends;
-          haskellBuildInputs = isHaskellPartition.right;
-          systemBuildInputs = isHaskellPartition.wrong;
-          isHaskellPartition = lib.partition isHaskellPkg (
-            propagatedBuildInputs ++ otherBuildInputs ++ depsBuildBuild ++ nativeBuildInputs
-          );
-        };
+        done
+        # Edit the local package DB to reference the links directory.
+        for f in "$packageConfDir/"*.conf; do
+          sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," "$f"
+        done
+      ''
+    )
+    + ''
+      ${ghcCommand}-pkg --package-db="$packageConfDir" recache
+
+      runHook postSetupCompilerEnvironment
+    '';
+
+    compileBuildDriverPhase = ''
+      runHook preCompileBuildDriver
+
+      for i in Setup.hs Setup.lhs ${defaultSetupHs}; do
+        test -f $i && break
+      done
+
+      echo setupCompileFlags: $setupCompileFlags
+      ${nativeGhcCommand} $setupCompileFlags --make -o Setup -odir $builddir -hidir $builddir $i
+
+      runHook postCompileBuildDriver
+    '';
+
+    # Cabal takes flags like `--configure-option=--host=...` instead
+    configurePlatforms = [ ];
+    inherit configureFlags buildFlags;
+
+    # Note: the options here must be always added, regardless of whether the
+    # package specifies `hardeningDisable`.
+    hardeningDisable =
+      lib.optionals (args ? hardeningDisable) hardeningDisable
+      ++ lib.optional (ghc.isHaLVM or false) "all";
+
+    configurePhase = ''
+      runHook preConfigure
+
+      echo configureFlags: $configureFlags
+      ${setupCommand} configure $configureFlags 2>&1 | ${coreutils}/bin/tee "$NIX_BUILD_TOP/cabal-configure.log"
+      ${lib.optionalString (!allowInconsistentDependencies) ''
+        if grep -E -q -z 'Warning:.*depends on multiple versions' "$NIX_BUILD_TOP/cabal-configure.log"; then
+          echo >&2 "*** abort because of serious configure-time warning from Cabal"
+          exit 1
+        fi
+      ''}
+
+      runHook postConfigure
+    '';
+
+    buildPhase = ''
+      runHook preBuild
+    ''
+    + lib.optionalString (previousIntermediates != null) ''
+      mkdir -p dist;
+      rm -r dist/build
+      cp -r ${previousIntermediates}/${intermediatesDir}/build dist/build
+      find dist/build -exec chmod u+w {} +
+      find dist/build -exec touch -d '1970-01-01T00:00:00Z' {} +
+    ''
+    + ''
+      ${setupCommand} build ${buildTarget} $buildFlags
+      runHook postBuild
+    '';
+
+    inherit doCheck;
+
+    # Run test suite(s) and pass `checkFlags` as well as `checkFlagsArray`.
+    # `testFlags` are added to `checkFlagsArray` each prefixed with
+    # `--test-option`, so Cabal passes it to the underlying test suite binary.
+    #
+    # We also take care of setting GHC_PACKAGE_PATH during test suite execution,
+    # so it can run GHC(i) with build dependencies available:
+    # - If NIX_GHC_PACKAGE_PATH_FOR_TEST is set, it become the value of GHC_PACKAGE_PATH
+    #   while the test suite is executed.
+    # - If it is empty, it'll be unset during test suite execution.
+    # - Otherwise GHC_PACKAGE_PATH will have the package db used for configuring
+    #   plus GHC's core packages.
+    checkPhase = ''
+      runHook preCheck
+      checkFlagsArray+=(
+        "--show-details=streaming"
+        "--test-wrapper=${testWrapperScript}"
+        ${lib.escapeShellArgs (map (opt: "--test-option=${opt}") testFlags)}
+      )
+      export NIX_GHC_PACKAGE_PATH_FOR_TEST="''${NIX_GHC_PACKAGE_PATH_FOR_TEST:-$packageConfDir:}"
+      ${setupCommand} test ${testTargetsString} $checkFlags ''${checkFlagsArray:+"''${checkFlagsArray[@]}"}
+      runHook postCheck
+    '';
+
+    haddockPhase = ''
+      runHook preHaddock
+      ${optionalString (doHaddock && isLibrary) ''
+        ${setupCommand} haddock --html \
+          ${optionalString doHoogle "--hoogle"} \
+          ${optionalString doHaddockQuickjump "--quickjump"} \
+          ${optionalString (isLibrary && hyperlinkSource) "--hyperlink-source"} \
+          ${optionalString enableParallelBuilding "--haddock-option=-j$NIX_BUILD_CORES"} \
+          --haddock-option=--no-tmp-comp-dir \
+          ${lib.concatStringsSep " " haddockFlags}
+      ''}
+      runHook postHaddock
+    '';
+
+    installPhase = ''
+      runHook preInstall
+
+      ${
+        if !isLibrary && buildTarget == "" then
+          "${setupCommand} install"
+        # ^^ if the project is not a library, and no build target is specified, we can just use "install".
+        else if !isLibrary then
+          "${setupCommand} copy ${buildTarget}"
+        # ^^ if the project is not a library, and we have a build target, then use "copy" to install
+        # just the target specified; "install" will error here, since not all targets have been built.
+        else
+          ''
+            ${setupCommand} copy ${buildTarget}
+            local packageConfDir="$out/${ghcLibdir}/package.conf.d"
+            local packageConfFile="$packageConfDir/${pname}-${version}.conf"
+            mkdir -p "$packageConfDir"
+            ${setupCommand} register --gen-pkg-config=$packageConfFile
+            if [ -d "$packageConfFile" ]; then
+              mv "$packageConfFile/"* "$packageConfDir"
+              rmdir "$packageConfFile"
+            fi
+            for packageConfFile in "$packageConfDir/"*; do
+              local pkgId=$(gawk -f ${unprettyConf} "$packageConfFile" \
+                | grep '^id:' | cut -d' ' -f2)
+              mv "$packageConfFile" "$packageConfDir/$pkgId.conf"
+            done
 
-        isHaskellLibrary = isLibrary;
+            # delete confdir if there are no libraries
+            find $packageConfDir -maxdepth 0 -empty -delete;
+          ''
+      }
 
-        # TODO: ask why the split outputs are configurable at all?
-        # TODO: include tests for split if possible
-        # Given the haskell package, returns
-        # the directory containing the haddock documentation.
-        # `null' if no haddock documentation was built.
-        # TODO: fetch the self from the fixpoint instead
-        haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;
 
-        # Creates a derivation containing all of the necessary dependencies for building the
-        # parent derivation. The attribute set that it takes as input can be viewed as:
-        #
-        #    { withHoogle }
-        #
-        # The derivation that it builds contains no outpaths because it is meant for use
-        # as an environment
-        #
-        #   # Example use
-        #   # Creates a shell with all of the dependencies required to build the "hello" package,
-        #   # and with python:
-        #
-        #   > nix-shell -E 'with (import <nixpkgs> {}); \
-        #   >    haskellPackages.hello.envFunc { buildInputs = [ python ]; }'
-        envFunc =
-          {
-            withHoogle ? false,
-          }:
-          let
-            name = "ghc-shell-for-${drv.name}";
+      ${optionalString doCoverage "mkdir -p $out/share && cp -r dist/hpc $out/share"}
 
-            withPackages = if withHoogle then ghcWithHoogle else ghcWithPackages;
+      ${optionalString jsexe.shouldCopy ''
+        for jsexeDir in dist/build/*/*.jsexe; do
+          bn=$(basename $jsexeDir)
+          exe="''${bn%.jsexe}"
+          cp -r dist/build/$exe/$exe.jsexe ${binDir}
+        done
+      ''}
 
-            # We use the `ghcWithPackages` function from `buildHaskellPackages` if we
-            # want a shell for the sake of cross compiling a package. In the native case
-            # we don't use this at all, and instead put the setupDepends in the main
-            # `ghcWithPackages`. This way we don't have two wrapper scripts called `ghc`
-            # shadowing each other on the PATH.
-            ghcEnvForBuild =
-              assert isCross;
-              buildHaskellPackages.ghcWithPackages (_: setupHaskellDepends);
+      ${optionalString enableSeparateDocOutput ''
+        for x in ${docdir "$doc"}"/html/src/"*.html; do
+          remove-references-to -t $out $x
+        done
+        mkdir -p $doc
+      ''}
+      ${optionalString enableSeparateDataOutput "mkdir -p $data"}
+
+      runHook postInstall
+    '';
+
+    ${if doInstallIntermediates then "installIntermediatesPhase" else null} = ''
+      runHook preInstallIntermediates
+      intermediatesOutput=${if enableSeparateIntermediatesOutput then "$intermediates" else "$out"}
+      installIntermediatesDir="$intermediatesOutput/${intermediatesDir}"
+      mkdir -p "$installIntermediatesDir"
+      cp -r dist/build "$installIntermediatesDir"
+      runHook postInstallIntermediates
+
+      ${optionalString jsexe.shouldSymlink ''
+        for jsexeDir in $installIntermediatesDir/build/*/*.jsexe; do
+          bn=$(basename $jsexeDir)
+          exe="''${bn%.jsexe}"
+          (cd ${binDir} && ln -s $installIntermediatesDir/build/$exe/$exe.jsexe)
+        done
+      ''}
+    '';
+
+    passthru = passthru // rec {
+
+      inherit pname version disallowGhcReference;
+
+      compiler = ghc;
+
+      # All this information is intended just for `shellFor`.  It should be
+      # considered unstable and indeed we knew how to keep it private we would.
+      getCabalDeps = {
+        inherit
+          buildDepends
+          buildTools
+          executableFrameworkDepends
+          executableHaskellDepends
+          executablePkgconfigDepends
+          executableSystemDepends
+          executableToolDepends
+          extraLibraries
+          libraryFrameworkDepends
+          libraryHaskellDepends
+          libraryPkgconfigDepends
+          librarySystemDepends
+          libraryToolDepends
+          pkg-configDepends
+          setupHaskellDepends
+          ;
+      }
+      // lib.optionalAttrs doCheck {
+        inherit
+          testDepends
+          testFrameworkDepends
+          testHaskellDepends
+          testPkgconfigDepends
+          testSystemDepends
+          testToolDepends
+          ;
+      }
+      // lib.optionalAttrs doBenchmark {
+        inherit
+          benchmarkDepends
+          benchmarkFrameworkDepends
+          benchmarkHaskellDepends
+          benchmarkPkgconfigDepends
+          benchmarkSystemDepends
+          benchmarkToolDepends
+          ;
+      };
 
-            ghcEnv = withPackages (
-              _: otherBuildInputsHaskell ++ propagatedBuildInputs ++ lib.optionals (!isCross) setupHaskellDepends
-            );
+      # Attributes for the old definition of `shellFor`. Should be removed but
+      # this predates the warning at the top of `getCabalDeps`.
+      getBuildInputs = rec {
+        inherit propagatedBuildInputs otherBuildInputs allPkgconfigDepends;
+        haskellBuildInputs = isHaskellPartition.right;
+        systemBuildInputs = isHaskellPartition.wrong;
+        isHaskellPartition = lib.partition isHaskellPkg (
+          propagatedBuildInputs ++ otherBuildInputs ++ depsBuildBuild ++ nativeBuildInputs
+        );
+      };
 
-            ghcCommandCaps = lib.toUpper ghcCommand';
-          in
-          runCommandCC name {
-            inherit shellHook;
-
-            depsBuildBuild = lib.optional isCross ghcEnvForBuild;
-            nativeBuildInputs = [
-              ghcEnv
-            ]
-            ++ optional (allPkgconfigDepends != [ ]) pkg-config
-            ++ collectedToolDepends;
-            buildInputs = otherBuildInputsSystem;
-
-            env = {
-              "NIX_${ghcCommandCaps}" = "${ghcEnv}/bin/${ghcCommand}";
-              "NIX_${ghcCommandCaps}PKG" = "${ghcEnv}/bin/${ghcCommand}-pkg";
-              # TODO: is this still valid?
-              "NIX_${ghcCommandCaps}_DOCDIR" = "${ghcEnv}/share/doc/ghc/html";
-              "NIX_${ghcCommandCaps}_LIBDIR" =
-                if ghc.isHaLVM or false then "${ghcEnv}/lib/HaLVM-${ghc.version}" else "${ghcEnv}/${ghcLibdir}";
-            }
-            // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
-              # To match LANG for e.g. haddock
-              LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
-            }
-            // env';
-          } "echo $nativeBuildInputs $buildInputs > $out";
-
-        env = envFunc { };
+      isHaskellLibrary = isLibrary;
 
-      };
+      # TODO: ask why the split outputs are configurable at all?
+      # TODO: include tests for split if possible
+      # Given the haskell package, returns
+      # the directory containing the haddock documentation.
+      # `null' if no haddock documentation was built.
+      # TODO: fetch the self from the fixpoint instead
+      haddockDir = self: if doHaddock then "${docdir self.doc}/html" else null;
 
-      meta = {
-        inherit homepage platforms;
-      }
-      // optionalAttrs (args ? broken) { inherit broken; }
-      // optionalAttrs (args ? description) { inherit description; }
-      // optionalAttrs (args ? license) { inherit license; }
-      // optionalAttrs (args ? maintainers) { inherit maintainers; }
-      // optionalAttrs (args ? teams) { inherit teams; }
-      // optionalAttrs (args ? hydraPlatforms) { inherit hydraPlatforms; }
-      // optionalAttrs (args ? badPlatforms) { inherit badPlatforms; }
-      // optionalAttrs (args ? changelog) { inherit changelog; }
-      // optionalAttrs (args ? mainProgram) { inherit mainProgram; };
+      # Creates a derivation containing all of the necessary dependencies for building the
+      # parent derivation. The attribute set that it takes as input can be viewed as:
+      #
+      #    { withHoogle }
+      #
+      # The derivation that it builds contains no outpaths because it is meant for use
+      # as an environment
+      #
+      #   # Example use
+      #   # Creates a shell with all of the dependencies required to build the "hello" package,
+      #   # and with python:
+      #
+      #   > nix-shell -E 'with (import <nixpkgs> {}); \
+      #   >    haskellPackages.hello.envFunc { buildInputs = [ python ]; }'
+      envFunc =
+        {
+          withHoogle ? false,
+        }:
+        let
+          name = "ghc-shell-for-${drv.name}";
+
+          withPackages = if withHoogle then ghcWithHoogle else ghcWithPackages;
+
+          # We use the `ghcWithPackages` function from `buildHaskellPackages` if we
+          # want a shell for the sake of cross compiling a package. In the native case
+          # we don't use this at all, and instead put the setupDepends in the main
+          # `ghcWithPackages`. This way we don't have two wrapper scripts called `ghc`
+          # shadowing each other on the PATH.
+          ghcEnvForBuild =
+            assert isCross;
+            buildHaskellPackages.ghcWithPackages (_: setupHaskellDepends);
+
+          ghcEnv = withPackages (
+            _: otherBuildInputsHaskell ++ propagatedBuildInputs ++ lib.optionals (!isCross) setupHaskellDepends
+          );
 
-    }
-    // optionalAttrs (args ? sourceRoot) { inherit sourceRoot; }
-    // optionalAttrs (args ? setSourceRoot) { inherit setSourceRoot; }
-    // optionalAttrs (args ? preCompileBuildDriver) { inherit preCompileBuildDriver; }
-    // optionalAttrs (args ? postCompileBuildDriver) { inherit postCompileBuildDriver; }
-    // optionalAttrs (args ? preUnpack) { inherit preUnpack; }
-    // optionalAttrs (args ? postUnpack) { inherit postUnpack; }
-    // optionalAttrs (args ? patches) { inherit patches; }
-    // optionalAttrs (args ? patchPhase) { inherit patchPhase; }
-    // optionalAttrs (args ? preConfigure) { inherit preConfigure; }
-    // optionalAttrs (args ? postConfigure) { inherit postConfigure; }
-    // optionalAttrs (args ? preBuild) { inherit preBuild; }
-    // optionalAttrs (args ? postBuild) { inherit postBuild; }
-    // optionalAttrs (args ? doBenchmark) { inherit doBenchmark; }
-    // optionalAttrs (args ? checkPhase) { inherit checkPhase; }
-    // optionalAttrs (args ? preCheck) { inherit preCheck; }
-    // optionalAttrs (args ? postCheck) { inherit postCheck; }
-    // optionalAttrs (args ? preHaddock) { inherit preHaddock; }
-    // optionalAttrs (args ? postHaddock) { inherit postHaddock; }
-    // optionalAttrs (args ? preInstall) { inherit preInstall; }
-    // optionalAttrs (args ? installPhase) { inherit installPhase; }
-    // optionalAttrs (args ? postInstall) { inherit postInstall; }
-    // optionalAttrs (args ? preFixup) { inherit preFixup; }
-    // optionalAttrs (args ? postFixup) { inherit postFixup; }
-    // optionalAttrs (args ? dontStrip) { inherit dontStrip; }
-    // optionalAttrs (postPhases != [ ]) { inherit postPhases; }
-    // optionalAttrs (disallowedRequisites != [ ] || disallowGhcReference) {
-      disallowedRequisites = disallowedRequisites ++ (if disallowGhcReference then [ ghc ] else [ ]);
-    }
-    // optionalAttrs (__darwinAllowLocalNetworking || args ? __darwinAllowLocalNetworking) {
-      inherit __darwinAllowLocalNetworking;
-    }
-  )
+          ghcCommandCaps = lib.toUpper ghcCommand';
+        in
+        runCommandCC name {
+          inherit shellHook;
+
+          depsBuildBuild = lib.optional isCross ghcEnvForBuild;
+          nativeBuildInputs = [
+            ghcEnv
+          ]
+          ++ optional (allPkgconfigDepends != [ ]) pkg-config
+          ++ collectedToolDepends;
+          buildInputs = otherBuildInputsSystem;
+
+          env = {
+            "NIX_${ghcCommandCaps}" = "${ghcEnv}/bin/${ghcCommand}";
+            "NIX_${ghcCommandCaps}PKG" = "${ghcEnv}/bin/${ghcCommand}-pkg";
+            # TODO: is this still valid?
+            "NIX_${ghcCommandCaps}_DOCDIR" = "${ghcEnv}/share/doc/ghc/html";
+            "NIX_${ghcCommandCaps}_LIBDIR" =
+              if ghc.isHaLVM or false then "${ghcEnv}/lib/HaLVM-${ghc.version}" else "${ghcEnv}/${ghcLibdir}";
+          }
+          // optionalAttrs (stdenv.buildPlatform.libc == "glibc") {
+            # To match LANG for e.g. haddock
+            LOCALE_ARCHIVE = "${buildPackages.glibcLocales}/lib/locale/locale-archive";
+          }
+          // env';
+        } "echo $nativeBuildInputs $buildInputs > $out";
+
+      env = envFunc { };
+
+    };
+
+    meta = {
+      inherit homepage platforms;
+      ${if args ? broken then "broken" else null} = args.broken;
+      ${if args ? description then "description" else null} = args.description;
+      ${if args ? license then "license" else null} = args.license;
+      ${if args ? maintainers then "maintainers" else null} = args.maintainers;
+      ${if args ? teams then "teams" else null} = args.teams;
+      ${if args ? hydraPlatforms then "hydraPlatforms" else null} = args.hydraPlatforms;
+      ${if args ? badPlatforms then "badPlatforms" else null} = args.badPlatforms;
+      ${if args ? changelog then "changelog" else null} = args.changelog;
+      ${if args ? mainProgram then "mainProgram" else null} = args.mainProgram;
+    };
+
+    ${if args ? sourceRoot then "sourceRoot" else null} = args.sourceRoot;
+    ${if args ? setSourceRoot then "setSourceRoot" else null} = args.setSourceRoot;
+    ${if args ? preCompileBuildDriver then "preCompileBuildDriver" else null} =
+      args.preCompileBuildDriver;
+    ${if args ? postCompileBuildDriver then "postCompileBuildDriver" else null} =
+      args.postCompileBuildDriver;
+    ${if args ? preUnpack then "preUnpack" else null} = args.preUnpack;
+    ${if args ? postUnpack then "postUnpack" else null} = args.postUnpack;
+    ${if args ? patches then "patches" else null} = args.patches;
+    ${if args ? patchPhase then "patchPhase" else null} = args.patchPhase;
+    ${if args ? preConfigure then "preConfigure" else null} = args.preConfigure;
+    ${if args ? postConfigure then "postConfigure" else null} = args.postConfigure;
+    ${if args ? preBuild then "preBuild" else null} = args.preBuild;
+    ${if args ? postBuild then "postBuild" else null} = args.postBuild;
+    ${if args ? doBenchmark then "doBenchmark" else null} = args.doBenchmark;
+    ${if args ? checkPhase then "checkPhase" else null} = args.checkPhase;
+    ${if args ? preCheck then "preCheck" else null} = args.preCheck;
+    ${if args ? postCheck then "postCheck" else null} = args.postCheck;
+    ${if args ? preHaddock then "preHaddock" else null} = args.preHaddock;
+    ${if args ? postHaddock then "postHaddock" else null} = args.postHaddock;
+    ${if args ? preInstall then "preInstall" else null} = args.preInstall;
+    ${if args ? installPhase then "installPhase" else null} = args.installPhase;
+    ${if args ? postInstall then "postInstall" else null} = args.postInstall;
+    ${if args ? preFixup then "preFixup" else null} = args.preFixup;
+    ${if args ? postFixup then "postFixup" else null} = args.postFixup;
+    ${if args ? dontStrip then "dontStrip" else null} = args.dontStrip;
+
+    ${if postPhases != [ ] then "postPhases" else null} = postPhases;
+    ${if disallowedRequisites != [ ] || disallowGhcReference then "disallowedRequisites" else null} =
+      disallowedRequisites ++ (if disallowGhcReference then [ ghc ] else [ ]);
+    ${
+      if __darwinAllowLocalNetworking || args ? __darwinAllowLocalNetworking then
+        "__darwinAllowLocalNetworking"
+      else
+        null
+    } =
+      __darwinAllowLocalNetworking;
+  }
 )
