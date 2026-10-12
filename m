From: "Moritz Heidkamp" <moritz@twoticketsplease.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] chicken: Switch to installCheckPhase for eggDerivation
Date: Mon, 12 Oct 2026 11:08:46 +0000
Message-ID: <573155.patch.570427c3f2e0@nixpkgs.nixlore.dev>
In-Reply-To: <573155@nixpkgs.nixlore.dev>
References: <573155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573155/commits/570427c3f2e00b76e0a78751f5fce32c0e7427a5
X-GitHub-Login: DerGuteMoritz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does exactly what we introduced the self-referencing no-check build for, namely execute tests
after the package was already installed. The only slight drawback is that we now have to invoke
addChickenRepositoryPath manually but overall, it's much simpler this way.
---
 .../compilers/chicken/5/overrides.nix         |  56 +++++-----
 .../compilers/chicken/6/overrides.nix         |  51 +++++----
 .../compilers/chicken/common/default.nix      |   2 +-
 .../chicken/common/eggDerivation.nix          | 102 ++++++------------
 4 files changed, 88 insertions(+), 123 deletions(-)

diff --git a/pkgs/development/compilers/chicken/5/overrides.nix b/pkgs/development/compilers/chicken/5/overrides.nix
index b94d144415d9..104de635bfeb 100644
--- a/pkgs/development/compilers/chicken/5/overrides.nix
+++ b/pkgs/development/compilers/chicken/5/overrides.nix
@@ -12,11 +12,11 @@ let
   addToBuildInputs = pkg: old: {
     buildInputs = (old.buildInputs or [ ]) ++ lib.toList pkg;
   };
-  addToCheckInputs = pkg: old: {
-    checkInputs = (old.checkInputs or [ ]) ++ lib.toList pkg;
+  addToInstallCheckInputs = pkg: old: {
+    installCheckInputs = (old.installCheckInputs or [ ]) ++ lib.toList pkg;
   };
-  addToNativeCheckInputs = pkg: old: {
-    nativeCheckInputs = (old.nativeCheckInputs or [ ]) ++ lib.toList pkg;
+  addToNativeInstallCheckInputs = pkg: old: {
+    nativeInstallCheckInputs = (old.nativeInstallCheckInputs or [ ]) ++ lib.toList pkg;
   };
   addToPropagatedBuildInputs = pkg: old: {
     propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ lib.toList pkg;
@@ -57,7 +57,7 @@ in
     };
   address-info = {
     # Tests require internet access
-    doCheck = false;
+    doInstallCheck = false;
   };
   awful-static-pages = {
     # To make tests look for the compiled program in PATH instead of at the same directory as csi
@@ -111,7 +111,7 @@ in
     }
     // {
       # Tests seem to be slightly incompatible with libxcrypt
-      doCheck = false;
+      doInstallCheck = false;
     };
   epoxy =
     old:
@@ -134,15 +134,15 @@ in
     (addToBuildInputs pkgs.libnova old)
     // {
       # Some tests fail due to slightly off results - probably caused by changes in libnova
-      doCheck = false;
+      doInstallCheck = false;
     };
   envsubst = {
     # Tests broken
-    doCheck = false;
+    doInstallCheck = false;
   };
   estraier-client = {
     # Tests require Hyper Estraier which isn't part of nixpkgs
-    doCheck = false;
+    doInstallCheck = false;
   };
   exif = addToBuildInputsWithPkgConfig pkgs.libexif;
   expat =
@@ -169,7 +169,7 @@ in
   freetype = addToBuildInputsWithPkgConfig pkgs.freetype;
   # requires fuse2
   fuse = broken;
-  ggplot = addToCheckInputs chickenEggs.test;
+  ggplot = addToInstallCheckInputs chickenEggs.test;
   isaac =
     old:
     (addToBuildInputsWithPkgConfig pkgs.libffi old)
@@ -199,7 +199,7 @@ in
       ] old
     )
     // (addToBuildInputs pkgs.libglut old);
-  gnuplot-pipe = addToNativeCheckInputs pkgs.gnuplot;
+  gnuplot-pipe = addToNativeInstallCheckInputs pkgs.gnuplot;
   hypergiant = addPkgConfig;
   icu = addToBuildInputsWithPkgConfig pkgs.icu;
   imlib2 = addToBuildInputsWithPkgConfig pkgs.imlib2;
@@ -215,7 +215,7 @@ in
     };
   };
   lmdb-ht = addToBuildInputs pkgs.lmdb;
-  lowdown = addToNativeCheckInputs [
+  lowdown = addToNativeInstallCheckInputs [
     pkgs.perl
     pkgs.html-tidy
   ];
@@ -228,7 +228,7 @@ in
   mpi =
     old:
     (addToBuildInputs pkgs.openmpi old)
-    // (addToNativeCheckInputs pkgs.openmpi old)
+    // (addToNativeInstallCheckInputs pkgs.openmpi old)
     // {
       preBuild = ''
         mkdir -p $NIX_BUILD_TOP/mpi-dir
@@ -257,10 +257,12 @@ in
     ] old)
     // {
       # Tests don't work in the build sandbox
-      doCheck = false;
+      doInstallCheck = false;
     };
   openssl =
-    old: (addToBuildInputsWithPkgConfig pkgs.openssl old) // (addToNativeCheckInputs pkgs.openssl old);
+    old:
+    (addToBuildInputsWithPkgConfig pkgs.openssl old)
+    // (addToNativeInstallCheckInputs pkgs.openssl old);
   orm-db-rqlite = removeBundledEggs "orm-db-rqlite";
   orm-db-sqlite = removeBundledEggs "orm-db-sqlite";
   orm = removeBundledEggs "orm";
@@ -289,7 +291,7 @@ in
   scheme2c-compatibility = addPkgConfig;
   s48-modules = {
     # Some tests fail
-    doCheck = false;
+    doInstallCheck = false;
   };
   sdl-base =
     old:
@@ -308,7 +310,7 @@ in
         (addToNativeBuildInputs pkgs.SDL2 old)
       // {
         # Tests don't work in the build sandbox
-        doCheck = false;
+        doInstallCheck = false;
       }
     );
   sdl2-image =
@@ -320,7 +322,7 @@ in
         (addToNativeBuildInputs pkgs.SDL2 old)
       // {
         # Tests broken
-        doCheck = false;
+        doInstallCheck = false;
       }
     );
   sdl2-ttf =
@@ -334,11 +336,11 @@ in
   soil = addToPropagatedBuildInputsWithPkgConfig pkgs.libepoxy;
   spock = {
     # Tests broken
-    doCheck = false;
+    doInstallCheck = false;
   };
   sqlite3 = addToBuildInputs pkgs.sqlite;
   sqlite3pth = {
-    doCheck = false;
+    doInstallCheck = false;
   };
   stemmer = old: (addToBuildInputs pkgs.libstemmer old) // (addToCscOptions "-L -lstemmer" old);
   stfl =
@@ -370,9 +372,9 @@ in
     );
   tick =
     old:
-    (addToNativeCheckInputs pkgs.git old)
+    (addToNativeInstallCheckInputs pkgs.git old)
     // {
-      preCheck = ''
+      preInstallCheck = ''
         export GIT_CONFIG_GLOBAL="$NIX_BUILD_TOP/.gitconfig"
         git config --global user.email "nix@example.com"
         git config --global user.name "Nix Build"
@@ -411,7 +413,7 @@ in
     (addToBuildInputs pkgs.zstd old)
     // {
       # Test fails due to change in zstd behavior
-      doCheck = false;
+      doInstallCheck = false;
     };
 
   # less trivial fixes, should be upstreamed
@@ -449,7 +451,7 @@ in
     (addToBuildInputsWithPkgConfig [ pkgs.dbus ] old)
     // {
       # Tests require a running dbus daemon
-      doCheck = false;
+      doInstallCheck = false;
       # backticks in compiler options
       # aren't supported anymore as of chicken 5.4, it seems.
       preBuild = ''
@@ -473,7 +475,7 @@ in
     '';
   };
   raylib = addToBuildInputsWithPkgConfig pkgs.raylib;
-  memcached = addToNativeCheckInputs pkgs.memcached;
+  memcached = addToNativeInstallCheckInputs pkgs.memcached;
   socket = old: {
     # chicken-do checks for changes to a file that doesn't exist
     preBuild = ''
@@ -482,11 +484,11 @@ in
   };
   srfi-19 = {
     # Some tests fail for unknown reasons
-    doCheck = false;
+    doInstallCheck = false;
   };
   srfi-253 = {
     # Tests cannot be run with chicken-install -test (breaks the same way in salmonella)
-    doCheck = false;
+    doInstallCheck = false;
   };
 
   # mark broken
diff --git a/pkgs/development/compilers/chicken/6/overrides.nix b/pkgs/development/compilers/chicken/6/overrides.nix
index 3190375daa99..09c8a178cded 100644
--- a/pkgs/development/compilers/chicken/6/overrides.nix
+++ b/pkgs/development/compilers/chicken/6/overrides.nix
@@ -15,11 +15,11 @@ let
   addToPropagatedBuildInputs = pkg: old: {
     propagatedBuildInputs = (old.propagatedBuildInputs or [ ]) ++ lib.toList pkg;
   };
-  addToCheckInputs = pkg: old: {
-    checkInputs = (old.checkInputs or [ ]) ++ lib.toList pkg;
+  addToInstallCheckInputs = pkg: old: {
+    installCheckInputs = (old.installCheckInputs or [ ]) ++ lib.toList pkg;
   };
-  addToNativeCheckInputs = pkg: old: {
-    nativeCheckInputs = (old.nativeCheckInputs or [ ]) ++ lib.toList pkg;
+  addToNativeInstallCheckInputs = pkg: old: {
+    nativeInstallCheckInputs = (old.nativeInstallCheckInputs or [ ]) ++ lib.toList pkg;
   };
   addPkgConfig = old: {
     nativeBuildInputs = (old.nativeBuildInputs or [ ]) ++ [ pkgs.pkg-config ];
@@ -47,12 +47,12 @@ in
 
   address-info = {
     # Tests require internet access
-    doCheck = false;
+    doInstallCheck = false;
   };
   array-morphisms-blas = addToPropagatedBuildInputs pkgs.blas;
   # One opaque arithmetic test fails
   array-morphisms-crunch = {
-    doCheck = false;
+    doInstallCheck = false;
   };
   # Eggs binding to a native library.
   blas = addToBuildInputsWithPkgConfig pkgs.blas;
@@ -99,7 +99,7 @@ in
     };
   crunch = {
     # Tests fail
-    doCheck = false;
+    doInstallCheck = false;
   };
   egg-tarballs = {
     # To make tests look for the compiled program in PATH instead of at the same directory as csi
@@ -113,18 +113,17 @@ in
   # The egg bundles the leptonica headers it needs, but not the library.
   leptonic = addToBuildInputs pkgs.leptonica;
   leveldb = addToBuildInputs pkgs.leveldb;
-  lowdown = addToNativeCheckInputs [
+  lowdown = addToNativeInstallCheckInputs [
     pkgs.perl
     pkgs.html-tidy
   ];
-  memcached = addToNativeCheckInputs pkgs.memcached;
+  memcached = addToNativeInstallCheckInputs pkgs.memcached;
   mosquitto = addToBuildInputs pkgs.mosquitto;
   mpi =
     old:
     (addToBuildInputs pkgs.openmpi old)
-    // (addToNativeCheckInputs pkgs.openmpi old)
+    // (addToNativeInstallCheckInputs pkgs.openmpi old)
     // {
-
       preBuild = ''
         mkdir -p $NIX_BUILD_TOP/mpi-dir
         ln -sf ${lib.getDev pkgs.openmpi}/include $NIX_BUILD_TOP/mpi-dir/include
@@ -134,33 +133,33 @@ in
       env.NIX_CFLAGS_COMPILE = "-Wno-error=incompatible-pointer-types";
 
       # Some tests fail due to number parsing precision changes in CHICKEN 6.1.0
-      doCheck = false;
+      doInstallCheck = false;
     };
   openssl =
     old:
     (addToBuildInputsWithPkgConfig pkgs.openssl old)
-    // (addToNativeCheckInputs pkgs.openssl old)
+    // (addToNativeInstallCheckInputs pkgs.openssl old)
     // {
-      preCheck = ''
+      preInstallCheck = ''
         export TMPDIR=$NIX_BUILD_TOP/tmp
         mkdir -p $TMPDIR
       '';
       # Tests fail due to a bug in C6.
       # Error: (file-mkstemps) cannot create temporary file - Invalid argument: "/build/tmp/tempXXXXXX.conf"
-      doCheck = false;
+      doInstallCheck = false;
     };
   pdfa = {
     # Warning: error in group outside of tests
     #
     # Error: (write-pdfa-document) document does not conform to PDF/A-1b:
     #   no output intent: call set-output-intent! with an ICC profile (6.2.2)
-    doCheck = false;
+    doInstallCheck = false;
   };
   postgresql = addToBuildInputsWithPkgConfig pkgs.libpq;
   raylib = addToBuildInputsWithPkgConfig pkgs.raylib;
   salt = {
     # Tests reference deprecated chicken-home
-    doCheck = false;
+    doInstallCheck = false;
   };
   sqlite3 = addToBuildInputs pkgs.sqlite;
   uuid-lib = addToBuildInputs pkgs.libuuid;
@@ -203,10 +202,10 @@ in
     # nutils calls mempcpy, which is a GNU extension that Darwin's libc does not provide, and tkgui
     # depends on nutils.
     (brokenOnDarwin old)
-    // (addToCheckInputs chickenEggs.test old)
+    // (addToInstallCheckInputs chickenEggs.test old)
     // {
       # Tests currently broken
-      doCheck = false;
+      doInstallCheck = false;
     };
 
   # pdf-font.scm imports srfi-69, which is no longer a builtin unit in CHICKEN 6.
@@ -222,17 +221,17 @@ in
 
   srfi-19 = {
     # Some tests fail for unknown reasons
-    doCheck = false;
+    doInstallCheck = false;
   };
 
   srfi-69-weak = {
     # Some tests fail for unknown reasons
-    doCheck = false;
+    doInstallCheck = false;
   };
 
   srfi-160 = {
     # Some tests fail for unknown reasons
-    doCheck = false;
+    doInstallCheck = false;
   };
 
   srfi-180 = {
@@ -244,14 +243,14 @@ in
 
   srfi-253 = {
     # Tests cannot be run with chicken-install -test (breaks the same way in salmonella)
-    doCheck = false;
+    doInstallCheck = false;
   };
 
   tick =
     old:
-    (addToNativeCheckInputs pkgs.git old)
+    (addToNativeInstallCheckInputs pkgs.git old)
     // {
-      preCheck = ''
+      preInstallCheck = ''
         export GIT_CONFIG_GLOBAL="$NIX_BUILD_TOP/.gitconfig"
         git config --global user.email "nix@example.com"
         git config --global user.name "Nix Build"
@@ -262,7 +261,7 @@ in
       '';
     };
 
-  utf8 = addToCheckInputs chickenEggs.test;
+  utf8 = addToInstallCheckInputs chickenEggs.test;
 
   # Transitively broken via nutils
   tkgui = brokenOnDarwin;
diff --git a/pkgs/development/compilers/chicken/common/default.nix b/pkgs/development/compilers/chicken/common/default.nix
index d09d52230b66..89be807eb12f 100644
--- a/pkgs/development/compilers/chicken/common/default.nix
+++ b/pkgs/development/compilers/chicken/common/default.nix
@@ -124,7 +124,7 @@ makeScope {
             self.eggDerivation {
               inherit pname version;
               src = self.fetchegg (eggData // { inherit pname; });
-              checkInputs = resolveDeps testDependencies;
+              installCheckInputs = resolveDeps testDependencies;
               propagatedBuildInputs = resolveDeps dependencies;
               # When cross-compiling, this egg built for the build platform.
               buildPlatformEgg = if isCross then eggSplices.selfBuildHost.${pname} else null;
diff --git a/pkgs/development/compilers/chicken/common/eggDerivation.nix b/pkgs/development/compilers/chicken/common/eggDerivation.nix
index ca652193d8e3..8e239d4896e3 100644
--- a/pkgs/development/compilers/chicken/common/eggDerivation.nix
+++ b/pkgs/development/compilers/chicken/common/eggDerivation.nix
@@ -40,7 +40,6 @@ lib.extendMkDerivation {
     finalAttrs:
     {
       src,
-      checkInputs ? [ ],
       chickenInstallFlags ? [ ],
       cscOptions ? [ ],
       # When cross-compiling, this egg built for the build platform, for
@@ -62,39 +61,16 @@ lib.extendMkDerivation {
           lib.getName args.name;
       version = if args ? version then args.version else lib.getVersion args.name;
       allChickenInstallFlags = chickenInstallFlags ++ lib.optional isCross "-target";
-      # Some eggs' tests expect the egg to be installed already so that their
-      # modules can be imported and their programs found in PATH. The `doCheck =
-      # false` override below builds and installs the egg without running its
-      # tests, and the checked derivation takes it as an input. We avoid running
-      # the build twice by disabling the build in the main derivation and
-      # capturing the no-check derivation's build artifacts in a separate output
-      # called "build". The main derivation then restores the build artifacts
-      # from that output in `checkPhase`.
-      noCheckDrv = finalAttrs.finalPackage.overrideAttrs { doCheck = false; };
-      # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
-      # when building an egg from the current directory, and the cache defaults
-      # to a location under HOME, which is not writable in the sandbox. The
-      # cache itself stays empty: with -cached, chicken-install builds the
-      # unpacked egg in place. The install phase runs in the same shell, so it
-      # inherits this. This snippet is included in all phases which need to run
-      # chicken-install.
-      setupCache = ''
-        export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
-        mkdir -p "$CHICKEN_EGG_CACHE"
-      '';
     in
     {
-      pname = "chicken-${lib.versions.major chicken.version}-${eggName}${
-        lib.optionalString (!finalAttrs.doCheck) "-no-check"
-      }";
+      pname = "chicken-${lib.versions.major chicken.version}-${eggName}";
       inherit version;
       # Eggs are found in dev, which propagates out and the eggs they depend on.
       outputs =
         args.outputs or [
           "out"
           "dev"
-        ]
-        ++ lib.optional (!finalAttrs.doCheck) "build";
+        ];
       nativeBuildInputs = [
         chicken
         makeWrapper
@@ -106,16 +82,7 @@ lib.extendMkDerivation {
       buildInputs = [
         hostChicken
       ]
-      ++ args.buildInputs or [ ]
-      ++ lib.optionals finalAttrs.doCheck [
-        noCheckDrv
-      ];
-      nativeCheckInputs = [
-        chicken
-      ]
-      ++ lib.optionals finalAttrs.doCheck [
-        noCheckDrv
-      ];
+      ++ args.buildInputs or [ ];
 
       strictDeps = args.strictDeps or true;
 
@@ -124,18 +91,19 @@ lib.extendMkDerivation {
       }
       // args.env or { };
 
-      dontUnpack = finalAttrs.doCheck;
-      dontPatch = finalAttrs.doCheck;
-      # Disable build when doCheck is true and re-use the build artifacts of the
-      # no-check variant via the "build" output.  This way, we only need to
-      # build the egg once across the no-check and check variants.
-      dontBuild = finalAttrs.doCheck;
-
       buildPhase =
         args.buildPhase or (
           ''
             runHook preBuild
-            ${setupCache}
+
+            # From CHICKEN 6 on, chicken-install takes a lock in its egg cache even
+            # when building an egg from the current directory, and the cache defaults
+            # to a location under HOME, which is not writable in the sandbox. The
+            # cache itself stays empty: with -cached, chicken-install builds the
+            # unpacked egg in place. The install phase runs in the same shell, so it
+            # inherits this.
+            export CHICKEN_EGG_CACHE="$NIX_BUILD_TOP/chicken-egg-cache"
+            mkdir -p "$CHICKEN_EGG_CACHE"
           ''
           + lib.optionalString (buildPlatformEgg != null) ''
             # Eggs whose modules are needed while compiling others, such as for
@@ -150,40 +118,16 @@ lib.extendMkDerivation {
           + ''
             chicken-install -cached -no-install ${lib.escapeShellArgs allChickenInstallFlags}
 
-            # Capture sources and build artifacts so we can re-use them in checkPhase
-            cp -r . $build
-
             runHook postBuild
           ''
         );
 
-      doCheck =
-        args.doCheck
-          or (stdenv.hostPlatform.isLinux && (stdenv.buildPlatform.canExecute stdenv.hostPlatform));
-
-      checkPhase = args.checkPhase or lib.optionalString finalAttrs.doCheck ''
-        runHook preCheck
-
-        # Restore build output since buildPhase is disabled when we arrive here
-        cp -r ${noCheckDrv.build}/. .
-        chmod -R +w .
-
-        if [ -e tests/run.scm ]; then
-          (
-            cd tests
-            csi -s run.scm ${eggName} "${version}"
-          )
-        fi
-
-        runHook postCheck
-      '';
+      doInstallCheck = args.doInstallCheck or stdenv.hostPlatform.isLinux;
 
       installPhase =
         args.installPhase or ''
           runHook preInstall
 
-          ${setupCache}
-
           repository=$out/lib/chicken/${binaryVersion}
           export CHICKEN_INSTALL_PREFIX=$out
           export CHICKEN_INSTALL_REPOSITORY=$repository
@@ -232,6 +176,26 @@ lib.extendMkDerivation {
           runHook postInstall
         '';
 
+      # Not using checkPhase because some egg test suites require the egg to be already installed
+      # and loadable.
+      installCheckPhase =
+        args.installCheckPhase or ''
+          runHook preInstallCheck
+
+          if [ -e tests/run.scm ]; then
+            # Make the freshly installed egg visible, the way the setup hook does for dependencies
+            addChickenRepositoryPath "$out"
+            addChickenRepositoryPath "$dev"
+            export PATH="$out/bin:$PATH"
+            (
+              cd tests
+              csi -s run.scm ${eggName} "${version}"
+            )
+          fi
+
+          runHook postInstallCheck
+        '';
+
       dontConfigure = args.dontConfigure or true;
 
       # Custom build scripts of eggs, and the helpers they use to probe for
