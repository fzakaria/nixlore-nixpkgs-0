From: "Wolfgang Walther" <walther@technowledgy.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] stdenv/{native,nix}: drop
Date: Mon, 03 Nov 2025 14:05:30 +0000
Message-ID: <458111.patch.05a5653964e4@nixpkgs.nixlore.dev>
In-Reply-To: <458111@nixpkgs.nixlore.dev>
References: <458111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458111/commits/05a5653964e4aaee3b180bf85399361dbca61792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

stdenv/native was broken and the nativeXXX flags for binutils and
cc-wrapper caused infinite recursion when using spliced packages as the
default in all-packages.nix.
---
 .../bintools-wrapper/default.nix              |  49 +---
 pkgs/build-support/cc-wrapper/default.nix     |  45 +---
 .../haskell-modules/configuration-darwin.nix  |  30 +--
 .../libraries/libiconv/default.nix            |  10 +-
 pkgs/stdenv/darwin/default.nix                |   9 -
 pkgs/stdenv/default.nix                       |  16 +-
 pkgs/stdenv/freebsd/default.nix               |   4 -
 pkgs/stdenv/linux/default.nix                 |   6 -
 pkgs/stdenv/native/default.nix                | 226 ------------------
 pkgs/stdenv/nix/default.nix                   |  73 ------
 pkgs/top-level/all-packages.nix               |  11 +-
 11 files changed, 41 insertions(+), 438 deletions(-)
 delete mode 100644 pkgs/stdenv/native/default.nix
 delete mode 100644 pkgs/stdenv/nix/default.nix

diff --git a/pkgs/build-support/bintools-wrapper/default.nix b/pkgs/build-support/bintools-wrapper/default.nix
index 4ceddfa59db5..6b5a4e9b0026 100644
--- a/pkgs/build-support/bintools-wrapper/default.nix
+++ b/pkgs/build-support/bintools-wrapper/default.nix
@@ -28,10 +28,7 @@
         null
     else
       lib.getLib libc,
-  nativeTools,
   noLibc ? false,
-  nativeLibc,
-  nativePrefix ? "",
   propagateDoc ? bintools != null && bintools ? man,
   extraPackages ? [ ],
   extraBuildCommands ? "",
@@ -76,10 +73,7 @@
 }:
 
 assert propagateDoc -> bintools ? man;
-assert nativeTools -> !propagateDoc && nativePrefix != "";
-assert !nativeTools -> bintools != null && coreutils != null && gnugrep != null;
-assert !(nativeLibc && noLibc);
-assert (noLibc || nativeLibc) == (libc == null);
+assert noLibc == (libc == null);
 
 let
   inherit (lib)
@@ -114,9 +108,9 @@ let
   libc_bin = optionalString (libc != null) (getBin libc);
   libc_dev = optionalString (libc != null) (getDev libc);
   libc_lib = optionalString (libc != null) (getLib libc);
-  bintools_bin = optionalString (!nativeTools) (getBin bintools);
-  # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
-  coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
+  bintools_bin = getBin bintools;
+  # The wrapper scripts use 'cat' and 'grep', so we need coreutils.
+  coreutils_bin = getBin coreutils;
 
   # See description in cc-wrapper.
   suffixSalt =
@@ -191,9 +185,6 @@ stdenvNoCC.mkDerivation {
     inherit
       bintools
       libc
-      nativeTools
-      nativeLibc
-      nativePrefix
       isGNU
       isLLVM
       ;
@@ -234,27 +225,11 @@ stdenvNoCC.mkDerivation {
     }
   ''
 
-  + (
-    if nativeTools then
-      ''
-        echo ${nativePrefix} > $out/nix-support/orig-bintools
-
-        ldPath="${nativePrefix}/bin"
-      ''
-    else
-      ''
-        echo $bintools_bin > $out/nix-support/orig-bintools
-
-        ldPath="${bintools_bin}/bin"
-      ''
+  + ''
+    echo $bintools_bin > $out/nix-support/orig-bintools
 
-      # Solaris needs an additional ld wrapper.
-      + optionalString (targetPlatform.isSunOS && nativePrefix != "") ''
-        ldPath="${nativePrefix}/bin"
-        exec="$ldPath/${targetPrefix}ld"
-        wrap ld-solaris ${./ld-solaris-wrapper.sh}
-      ''
-  )
+    ldPath="${bintools_bin}/bin"
+  ''
 
   # If we are asked to wrap `gas` and this bintools has it,
   # then symlink it (`as` will be symlinked next).
@@ -358,7 +333,7 @@ stdenvNoCC.mkDerivation {
     # Propagate the underling unwrapped bintools so that if you
     # install the wrapper, you get tools like objdump (same for any
     # binaries of libc).
-    + optionalString (!nativeTools) ''
+    + ''
       printWords ${bintools_bin} ${
         optionalString (libc != null) libc_bin
       } > $out/nix-support/propagated-user-env-packages
@@ -465,9 +440,9 @@ stdenvNoCC.mkDerivation {
     expandResponseParams = "${expand-response-params}/bin/expand-response-params";
     # TODO(@sternenseemann): rename env var via stdenv rebuild
     shell = (getBin runtimeShell + runtimeShell.shellPath or "");
-    gnugrep_bin = optionalString (!nativeTools) gnugrep;
-    rm = if nativeTools then "rm" else lib.getExe' coreutils "rm";
-    mktemp = if nativeTools then "mktemp" else lib.getExe' coreutils "mktemp";
+    gnugrep_bin = gnugrep;
+    rm = lib.getExe' coreutils "rm";
+    mktemp = lib.getExe' coreutils "mktemp";
     wrapperName = "BINTOOLS_WRAPPER";
     inherit
       dynamicLinker
diff --git a/pkgs/build-support/cc-wrapper/default.nix b/pkgs/build-support/cc-wrapper/default.nix
index 3c6126786fcc..ad6132b33370 100644
--- a/pkgs/build-support/cc-wrapper/default.nix
+++ b/pkgs/build-support/cc-wrapper/default.nix
@@ -15,10 +15,7 @@
   bintools,
   coreutils ? null,
   apple-sdk ? null,
-  nativeTools,
   noLibc ? false,
-  nativeLibc,
-  nativePrefix ? "",
   propagateDoc ? cc != null && cc ? man,
   extraTools ? [ ],
   extraPackages ? [ ],
@@ -76,10 +73,7 @@
   includeFortifyHeaders ? null,
 }:
 
-assert nativeTools -> !propagateDoc && nativePrefix != "";
-assert !nativeTools -> cc != null && coreutils != null && gnugrep != null;
-assert !(nativeLibc && noLibc);
-assert (noLibc || nativeLibc) == (libc == null);
+assert noLibc == (libc == null);
 
 let
   inherit (lib)
@@ -129,7 +123,7 @@ let
   cc_bin = getBin cc + optionalString (targetPlatform != hostPlatform) "/${targetPlatform.config}";
 
   # The wrapper scripts use 'cat' and 'grep', so we may need coreutils.
-  coreutils_bin = optionalString (!nativeTools) (getBin coreutils);
+  coreutils_bin = getBin coreutils;
 
   # The "suffix salt" is a arbitrary string added in the end of env vars
   # defined by cc-wrapper's hooks so that multiple cc-wrappers can be used
@@ -389,9 +383,6 @@ assert includeFortifyHeaders' -> fortify-headers != null;
 assert libc_bin == bintools.libc_bin;
 assert libc_dev == bintools.libc_dev;
 assert libc_lib == bintools.libc_lib;
-assert nativeTools == bintools.nativeTools;
-assert nativeLibc == bintools.nativeLibc;
-assert nativePrefix == bintools.nativePrefix;
 
 stdenvNoCC.mkDerivation {
   pname = targetPrefix + (if name != "" then name else "${ccName}-wrapper");
@@ -421,9 +412,6 @@ stdenvNoCC.mkDerivation {
       cc
       libc
       libcxx
-      nativeTools
-      nativeLibc
-      nativePrefix
       isGNU
       isClang
       isZig
@@ -490,20 +478,11 @@ stdenvNoCC.mkDerivation {
     }
   ''
 
-  + (
-    if nativeTools then
-      ''
-        echo ${if targetPlatform.isDarwin then cc else nativePrefix} > $out/nix-support/orig-cc
-
-        ccPath="${if targetPlatform.isDarwin then cc else nativePrefix}/bin"
-      ''
-    else
-      ''
-        echo $cc > $out/nix-support/orig-cc
+  + ''
+    echo $cc > $out/nix-support/orig-cc
 
-        ccPath="${cc}/bin"
-      ''
-  )
+    ccPath="${cc}/bin"
+  ''
 
   # Create symlinks to everything in the bintools wrapper.
   + ''
@@ -776,7 +755,7 @@ stdenvNoCC.mkDerivation {
     # ${cc_solib}/lib64 (even though it does actually search there...)..
     # This confuses libtool.  So add it to the compiler tool search
     # path explicitly.
-    + optionalString (!nativeTools && !isArocc) ''
+    + optionalString (!isArocc) ''
       if [ -e "${cc_solib}/lib64" -a ! -L "${cc_solib}/lib64" ]; then
         ccLDFlags+=" -L${cc_solib}/lib64"
         ccCFlags+=" -B${cc_solib}/lib64"
@@ -970,12 +949,10 @@ stdenvNoCC.mkDerivation {
     );
     # TODO(@sternenseemann): rename env var via stdenv rebuild
     shell = getBin runtimeShell + runtimeShell.shellPath or "";
-    gnugrep_bin = optionalString (!nativeTools) gnugrep;
-    rm = if nativeTools then "rm" else lib.getExe' coreutils "rm";
-    mktemp = if nativeTools then "mktemp" else lib.getExe' coreutils "mktemp";
-    # stdenv.cc.cc should not be null and we have nothing better for now.
-    # if the native impure bootstrap is gotten rid of this can become `inherit cc;` again.
-    cc = optionalString (!nativeTools) cc;
+    gnugrep_bin = gnugrep;
+    rm = lib.getExe' coreutils "rm";
+    mktemp = lib.getExe' coreutils "mktemp";
+    inherit cc;
     wrapperName = "CC_WRAPPER";
     inherit suffixSalt coreutils_bin bintools;
     inherit libc_bin libc_dev libc_lib;
diff --git a/pkgs/development/haskell-modules/configuration-darwin.nix b/pkgs/development/haskell-modules/configuration-darwin.nix
index f3387cd2ce7f..286d8f5457c8 100644
--- a/pkgs/development/haskell-modules/configuration-darwin.nix
+++ b/pkgs/development/haskell-modules/configuration-darwin.nix
@@ -90,24 +90,18 @@ self: super:
     # TODO(matthewbauer): If someone really needs this to work in sandboxes,
     # I think we can add a propagatedImpureHost dep here, but I’m hoping to
     # get a proper fix available soonish.
-    x509-system = overrideCabal (
-      drv:
-      lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
-        postPatch = ''
-          substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
-        ''
-        + (drv.postPatch or "");
-      }
-    ) super.x509-system;
-    crypton-x509-system = overrideCabal (
-      drv:
-      lib.optionalAttrs (!pkgs.stdenv.cc.nativeLibc) {
-        postPatch = ''
-          substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
-        ''
-        + (drv.postPatch or "");
-      }
-    ) super.crypton-x509-system;
+    x509-system = overrideCabal (drv: {
+      postPatch = ''
+        substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
+      ''
+      + (drv.postPatch or "");
+    }) super.x509-system;
+    crypton-x509-system = overrideCabal (drv: {
+      postPatch = ''
+        substituteInPlace System/X509/MacOS.hs --replace security /usr/bin/security
+      ''
+      + (drv.postPatch or "");
+    }) super.crypton-x509-system;
 
     # https://github.com/haskell-foundation/foundation/pull/412
     foundation = dontCheck super.foundation;
diff --git a/pkgs/development/libraries/libiconv/default.nix b/pkgs/development/libraries/libiconv/default.nix
index c466646c9358..4fc6b005b68e 100644
--- a/pkgs/development/libraries/libiconv/default.nix
+++ b/pkgs/development/libraries/libiconv/default.nix
@@ -34,13 +34,9 @@ stdenv.mkDerivation rec {
   ];
 
   postPatch =
-    lib.optionalString
-      (
-        (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isMinGW) || stdenv.cc.nativeLibc
-      )
-      ''
-        sed '/^_GL_WARN_ON_USE (gets/d' -i srclib/stdio.in.h
-      ''
+    lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform && stdenv.hostPlatform.isMinGW) ''
+      sed '/^_GL_WARN_ON_USE (gets/d' -i srclib/stdio.in.h
+    ''
     + lib.optionalString (!enableShared) ''
       sed -i -e '/preload/d' Makefile.in
     ''
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index a63e0c9b074b..a8cda935edfa 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -97,9 +97,6 @@ let
           prevStage.wrapCCWith {
             name = "${name}-clang-wrapper";
 
-            nativeTools = false;
-            nativeLibc = false;
-
             expand-response-params = lib.optionalString (
               prevStage.stdenv.hasCC or false && prevStage.stdenv.cc != "/dev/null"
             ) prevStage.expand-response-params;
@@ -432,9 +429,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
             binutils = super.wrapBintoolsWith {
               name = "bootstrap-stage0-binutils-wrapper";
 
-              nativeTools = false;
-              nativeLibc = false;
-
               expand-response-params = "";
               libc = selfDarwin.libSystem;
 
@@ -995,9 +989,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
                 // llvmLibrariesPackages prevStage
                 // {
                   systemLibcxxClang = super.wrapCCWith rec {
-                    nativeTools = false;
-                    nativeLibc = false;
-
                     inherit (prevStage) expand-response-params;
 
                     extraPackages = [ self.llvmPackages.compiler-rt ];
diff --git a/pkgs/stdenv/default.nix b/pkgs/stdenv/default.nix
index 3bc88f59c4bb..4e16b1b5bc36 100644
--- a/pkgs/stdenv/default.nix
+++ b/pkgs/stdenv/default.nix
@@ -16,16 +16,6 @@
 }@args:
 
 let
-  # The native (i.e., impure) build environment.  This one uses the
-  # tools installed on the system outside of the Nix environment,
-  # i.e., the stuff in /bin, /usr/bin, etc.  This environment should
-  # be used with care, since many Nix packages will not build properly
-  # with it (e.g., because they require GNU Make).
-  stagesNative = import ./native args;
-
-  # The Nix build environment.
-  stagesNix = import ./nix (args // { bootStages = stagesNative; });
-
   stagesFreeBSD = import ./freebsd args;
 
   # On Linux systems, the standard build environment consists of Nix-built
@@ -52,10 +42,6 @@ else if localSystem.isDarwin then
 # misc special cases
 else
   {
-    # switch
-    x86_64-solaris = stagesNix;
-    i686-cygwin = stagesNative;
-    x86_64-cygwin = stagesNative;
     x86_64-freebsd = stagesFreeBSD;
   }
-  .${localSystem.system} or stagesNative
+  .${localSystem.system}
diff --git a/pkgs/stdenv/freebsd/default.nix b/pkgs/stdenv/freebsd/default.nix
index db991403ece0..3d6c32fd6d36 100644
--- a/pkgs/stdenv/freebsd/default.nix
+++ b/pkgs/stdenv/freebsd/default.nix
@@ -429,8 +429,6 @@ let
           libcxx = prevStage.llvmPackages.libcxx or null;
           runtimeShell = shell;
           propagateDoc = false;
-          nativeTools = false;
-          nativeLibc = false;
           cc = prevStage.llvmPackages.clang-unwrapped;
           isClang = true;
           extraPackages = lib.optionals hascxx [
@@ -450,8 +448,6 @@ let
             runtimeShell = shell;
             bintools = (prevStage.llvmPackages or { }).bintools-unwrapped or prevStage.binutils-unwrapped;
             propagateDoc = false;
-            nativeTools = false;
-            nativeLibc = false;
           };
         };
         overrides = overrides prevStage;
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index 6881718eb362..40f06c0367d5 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -202,8 +202,6 @@ let
           else
             (lib.makeOverridable (import ../../build-support/cc-wrapper) {
               name = "${name}-gcc-wrapper";
-              nativeTools = false;
-              nativeLibc = false;
               expand-response-params = lib.optionalString (
                 prevStage.stdenv.hasCC or false && prevStage.stdenv.cc != "/dev/null"
               ) prevStage.expand-response-params;
@@ -290,8 +288,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         gcc-unwrapped = bootstrapTools;
         binutils = import ../../build-support/bintools-wrapper {
           name = "bootstrap-stage0-binutils-wrapper";
-          nativeTools = false;
-          nativeLibc = false;
           expand-response-params = "";
           inherit lib;
           inherit (self)
@@ -709,8 +705,6 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         gnumake = super.gnumake.override { inBootstrap = true; };
 
         gcc = lib.makeOverridable (import ../../build-support/cc-wrapper) {
-          nativeTools = false;
-          nativeLibc = false;
           isGNU = true;
           inherit (prevStage) expand-response-params;
           cc = prevStage.gcc-unwrapped;
diff --git a/pkgs/stdenv/native/default.nix b/pkgs/stdenv/native/default.nix
deleted file mode 100644
index 7d0381698465..000000000000
--- a/pkgs/stdenv/native/default.nix
+++ /dev/null
@@ -1,226 +0,0 @@
-{
-  lib,
-  localSystem,
-  crossSystem,
-  config,
-  overlays,
-  crossOverlays ? [ ],
-}:
-
-assert crossSystem == localSystem;
-
-let
-  inherit (localSystem) system;
-
-  shell =
-    if system == "i686-freebsd" || system == "x86_64-freebsd" then
-      "/usr/local/bin/bash"
-    else
-      "/bin/bash";
-
-  path =
-    (lib.optionals (system == "i686-solaris") [ "/usr/gnu" ])
-    ++ (lib.optionals (system == "i686-netbsd") [ "/usr/pkg" ])
-    ++ (lib.optionals (system == "x86_64-solaris") [ "/opt/local/gnu" ])
-    ++ [
-      "/"
-      "/usr"
-      "/usr/local"
-    ];
-
-  prehookBase = ''
-    # Disable purity tests; it's allowed (even needed) to link to
-    # libraries outside the Nix store (like the C library).
-    export NIX_ENFORCE_PURITY=
-    export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-  '';
-
-  prehookFreeBSD = ''
-    ${prehookBase}
-
-    alias make=gmake
-    alias tar=gtar
-    alias sed=gsed
-    export MAKE=gmake
-    shopt -s expand_aliases
-  '';
-
-  prehookOpenBSD = ''
-    ${prehookBase}
-
-    alias make=gmake
-    alias grep=ggrep
-    alias mv=gmv
-    alias ln=gln
-    alias sed=gsed
-    alias tar=gtar
-
-    export MAKE=gmake
-    shopt -s expand_aliases
-  '';
-
-  prehookNetBSD = ''
-    ${prehookBase}
-
-    alias make=gmake
-    alias sed=gsed
-    alias tar=gtar
-    export MAKE=gmake
-    shopt -s expand_aliases
-  '';
-
-  # prevent libtool from failing to find dynamic libraries
-  prehookCygwin = ''
-    ${prehookBase}
-
-    shopt -s expand_aliases
-    export lt_cv_deplibs_check_method=pass_all
-  '';
-
-  extraNativeBuildInputsCygwin = [
-    ../cygwin/all-buildinputs-as-runtimedep.sh
-    ../cygwin/wrap-exes-to-find-dlls.sh
-  ]
-  ++ (
-    if system == "i686-cygwin" then
-      [
-        ../cygwin/rebase-i686.sh
-      ]
-    else if system == "x86_64-cygwin" then
-      [
-        ../cygwin/rebase-x86_64.sh
-      ]
-    else
-      [ ]
-  );
-
-  # A function that builds a "native" stdenv (one that uses tools in
-  # /usr etc.).
-  makeStdenv =
-    {
-      cc,
-      fetchurl,
-      extraPath ? [ ],
-      overrides ? (self: super: { }),
-      extraNativeBuildInputs ? [ ],
-    }:
-
-    import ../generic {
-      buildPlatform = localSystem;
-      hostPlatform = localSystem;
-      targetPlatform = localSystem;
-
-      preHook =
-        if system == "i686-freebsd" then
-          prehookFreeBSD
-        else if system == "x86_64-freebsd" then
-          prehookFreeBSD
-        else if system == "i686-openbsd" then
-          prehookOpenBSD
-        else if system == "i686-netbsd" then
-          prehookNetBSD
-        else if system == "i686-cygwin" then
-          prehookCygwin
-        else if system == "x86_64-cygwin" then
-          prehookCygwin
-        else
-          prehookBase;
-
-      extraNativeBuildInputs =
-        extraNativeBuildInputs
-        ++ (
-          if system == "i686-cygwin" then
-            extraNativeBuildInputsCygwin
-          else if system == "x86_64-cygwin" then
-            extraNativeBuildInputsCygwin
-          else
-            [ ]
-        );
-
-      initialPath = extraPath ++ path;
-
-      fetchurlBoot = fetchurl;
-
-      inherit
-        shell
-        cc
-        overrides
-        config
-        ;
-    };
-
-in
-
-[
-
-  (
-    { }:
-    rec {
-      __raw = true;
-
-      stdenv = makeStdenv {
-        cc = null;
-        fetchurl = null;
-      };
-      stdenvNoCC = stdenv;
-
-      cc =
-        let
-          nativePrefix =
-            {
-              # switch
-              i686-solaris = "/usr/gnu";
-              x86_64-solaris = "/opt/local/gcc47";
-            }
-            .${system} or "/usr";
-        in
-        import ../../build-support/cc-wrapper {
-          name = "cc-native";
-          nativeTools = true;
-          nativeLibc = true;
-          inherit lib nativePrefix;
-          bintools = import ../../build-support/bintools-wrapper {
-            name = "bintools";
-            inherit lib stdenvNoCC nativePrefix;
-            nativeTools = true;
-            nativeLibc = true;
-          };
-          inherit stdenvNoCC;
-        };
-
-      fetchurl = import ../../build-support/fetchurl {
-        inherit lib stdenvNoCC;
-        # Curl should be in /usr/bin or so.
-        curl = null;
-        inherit (config) hashedMirrors rewriteURL;
-      };
-
-    }
-  )
-
-  # First build a stdenv based only on tools outside the store.
-  (prevStage: {
-    inherit config overlays;
-    stdenv =
-      makeStdenv {
-        inherit (prevStage) cc fetchurl;
-        overrides = self: super: { inherit (prevStage) fetchurl; };
-      }
-      // {
-        inherit (prevStage) fetchurl;
-      };
-  })
-
-  # Using that, build a stdenv that adds the ‘xz’ command (which most systems
-  # don't have, so we mustn't rely on the native environment providing it).
-  (prevStage: {
-    inherit config overlays;
-    stdenv = makeStdenv {
-      inherit (prevStage.stdenv) cc fetchurl;
-      extraPath = [ prevStage.xz ];
-      overrides = self: super: { inherit (prevStage) fetchurl xz; };
-      extraNativeBuildInputs = if localSystem.isLinux then [ prevStage.patchelf ] else [ ];
-    };
-  })
-
-]
diff --git a/pkgs/stdenv/nix/default.nix b/pkgs/stdenv/nix/default.nix
deleted file mode 100644
index 59e67960aef1..000000000000
--- a/pkgs/stdenv/nix/default.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  crossSystem,
-  localSystem,
-  config,
-  overlays,
-  bootStages,
-  ...
-}:
-
-assert crossSystem == localSystem;
-
-bootStages
-++ [
-  (prevStage: {
-    inherit config overlays;
-
-    stdenv = import ../generic rec {
-      inherit config;
-
-      inherit (prevStage.stdenv) buildPlatform hostPlatform targetPlatform;
-
-      preHook = ''
-        export NIX_ENFORCE_PURITY="''${NIX_ENFORCE_PURITY-1}"
-        export NIX_ENFORCE_NO_NATIVE="''${NIX_ENFORCE_NO_NATIVE-1}"
-        export NIX_IGNORE_LD_THROUGH_GCC=1
-      '';
-
-      initialPath = (import ../generic/common-path.nix) { pkgs = prevStage; };
-
-      cc = import ../../build-support/cc-wrapper {
-        inherit lib;
-        nativeTools = false;
-        nativePrefix = lib.optionalString hostPlatform.isSunOS "/usr";
-        nativeLibc = true;
-        inherit (prevStage)
-          stdenvNoCC
-          binutils
-          coreutils
-          gnugrep
-          ;
-        cc = prevStage.gcc.cc;
-        isGNU = true;
-        shell = prevStage.bash + "/bin/sh";
-      };
-
-      shell = prevStage.bash + "/bin/sh";
-
-      fetchurlBoot = prevStage.stdenv.fetchurlBoot;
-
-      overrides = self: super: {
-        inherit cc;
-        inherit (cc) binutils;
-        inherit (prevStage)
-          gzip
-          bzip2
-          xz
-          bash
-          coreutils
-          diffutils
-          findutils
-          gawk
-          gnumake
-          gnused
-          gnutar
-          gnugrep
-          gnupatch
-          perl
-          ;
-      };
-    };
-  })
-]
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 10362b1780b1..2b035938e28b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5439,10 +5439,7 @@ with pkgs;
     callPackage ../build-support/cc-wrapper (
       let
         self = {
-          nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
-          nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
-          nativePrefix = stdenv.cc.nativePrefix or "";
-          noLibc = !self.nativeLibc && (self.libc == null);
+          noLibc = self.libc == null;
 
           isGNU = cc.isGNU or false;
           isClang = cc.isClang or false;
@@ -5478,11 +5475,7 @@ with pkgs;
     callPackage ../build-support/bintools-wrapper (
       let
         self = {
-          nativeTools = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeTools or false;
-          nativeLibc = stdenv.targetPlatform == stdenv.hostPlatform && stdenv.cc.nativeLibc or false;
-          nativePrefix = stdenv.cc.nativePrefix or "";
-
-          noLibc = (self.libc == null);
+          noLibc = self.libc == null;
 
           inherit bintools libc;
         }
