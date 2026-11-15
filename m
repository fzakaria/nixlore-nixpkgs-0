From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for zlib
Date: Sun, 15 Nov 2026 00:58:52 +0000
Message-ID: <490999.c6886972671@nixpkgs.nixlore.dev>
In-Reply-To: <490999@nixpkgs.nixlore.dev>
References: <490999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490999#issuecomment-6886972671
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

here's a version of using cmake to build `zlib` that is able to eval both linux and darwin stdenvs. it's not pretty by any means, and even if it built, it would need some work to get into an upstreamable state. mostly just leaving it here since we'll lose it otherwise, and maybe it's useful to someone else. notably, it doesn't build. on linux, this requires `cmakeMinimal` in stage 2 of stdenv, and it looks like the stage 1 gcc isn't capable of compiling std::mutex and other thread support that cmake needs. on darwin, it gets all the way to the bootstrap flit-core, but loses at needing the `zlib` python module (though one could probably easily patch the usage out, if one cared more than i did).

(but honestly, going with kanashimia's approach and just having `zlib = zlib.override { bootstrap = true; }` or `zlib = zlib-bootstrap;` or whatever in the early stdenv stages is probably the most viable out of all of these. im not a fan of the way my patch requires taking the local complexity of the zlib derivation and distributing it among several different derivations.)

patch, on top of 826de03e87665ca2b26d59c718abcd4adc654d67 with #582740 cherry-picked
```patch
diff --git a/pkgs/by-name/fi/file/package.nix b/pkgs/by-name/fi/file/package.nix
index 39c185a8fb..d249415d69 100644
--- a/pkgs/by-name/fi/file/package.nix
+++ b/pkgs/by-name/fi/file/package.nix
@@ -7,6 +7,7 @@
   windows,
   libgnurx ? windows.libgnurx,
   updateAutotoolsGnuConfigScriptsHook,
+  withZlib ? true,
   testers,
   pkgsMusl ? { }, # default to empty set to avoid CI fails with allowVariants = false
   versionCheckHook,
@@ -49,7 +50,10 @@ stdenv.mkDerivation (finalAttrs: {
   nativeBuildInputs = [
     updateAutotoolsGnuConfigScriptsHook
   ];
-  buildInputs = [ zlib ] ++ lib.optional stdenv.hostPlatform.isMinGW libgnurx;
+  buildInputs =
+    lib.optionals withZlib [ zlib ] ++ lib.optionals stdenv.hostPlatform.isMinGW [ libgnurx ];
+
+  configureFlags = [ (lib.enableFeature withZlib "zlib") ];
 
   doCheck = true;
 
diff --git a/pkgs/by-name/mi/minizip/package.nix b/pkgs/by-name/mi/minizip/package.nix
index d3e5221c3c..fd12979773 100644
--- a/pkgs/by-name/mi/minizip/package.nix
+++ b/pkgs/by-name/mi/minizip/package.nix
@@ -1,22 +1,45 @@ stdenv.mkDerivation (finalAttrs: {
 {
   lib,
   stdenv,
+  cmake,
   zlib,
-  autoreconfHook,
+  testers,
+  enableStatic ? stdenv.hostPlatform.isStatic,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "minizip";
   inherit (zlib) src version;
 
-  nativeBuildInputs = [ autoreconfHook ];
+  sourceRoot = "${finalAttrs.src.name}/contrib/minizip";
+
+  strictDeps = true;
+
+  nativeBuildInputs = [ cmake ];
+
   buildInputs = [ zlib ];
 
-  sourceRoot = "zlib-${zlib.version}/contrib/minizip";
+  cmakeFlags = [
+    (lib.cmakeBool "MINIZIP_BUILD_SHARED" (!enableStatic))
+    (lib.cmakeBool "MINIZIP_BUILD_STATIC" enableStatic)
+    # TODO: test if this is useful / builds less
+    # (lib.cmakeBool "MINIZIP_BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+  ];
+
+  # TODO: check if this is doing anything?
+  doCheck = true;
+
+  passthru.tests.pkg-config = testers.hasPkgConfigModules {
+    package = finalAttrs.finalPackage;
+    versionCheck = true;
+  };
+
+  __structuredAttrs = true;
 
   meta = {
     description = "Compression library implementing the deflate compression method found in gzip and PKZIP";
     inherit (zlib.meta) license homepage;
+    pkgConfigModules = [ "minizip" ];
     platforms = lib.platforms.unix;
   };
-}
+})
diff --git a/pkgs/development/interpreters/perl/interpreter.nix b/pkgs/development/interpreters/perl/interpreter.nix
index 8f208502d5..0aa8543952 100644
--- a/pkgs/development/interpreters/perl/interpreter.nix
+++ b/pkgs/development/interpreters/perl/interpreter.nix
@@ -21,6 +21,7 @@
   makeWrapper,
   enableCrypt ? true,
   libxcrypt ? null,
+  enableZlib ? true,
   overrides ? config.perlPackageOverrides or (p: { }), # TODO: (self: super: {}) like in python
 }@inputs:
 
@@ -220,7 +221,8 @@ stdenv.mkDerivation (
         # https://github.com/Perl/perl5/issues/22295
         # configure cannot figure out that we have crypt automatically, but we really do
         "-Dd_crypt"
-      ];
+      ]
+      ++ lib.optionals (!enableZlib) [ "-Dnoextensions=Compress/Raw/Zlib" ];
 
     configureScript = lib.optionalString (!crossCompiling) "${stdenv.shell} ./Configure";
 
@@ -258,22 +260,17 @@ stdenv.mkDerivation (
       cf_by="nixpkgs"
       cf_time="$(date -d "@$SOURCE_DATE_EPOCH")"
       EOF
-
+    ''
+    + lib.optionalString (enableZlib) ''
       # Compress::Raw::Zlib should use our zlib package instead of the one
       # included with the distribution
       cat > ./cpan/Compress-Raw-Zlib/config.in <<EOF
       BUILD_ZLIB   = False
-      INCLUDE      = ${zlib.dev}/include
-      LIB          = ${zlib.out}/lib
+      ZLIB_INCLUDE = ${zlib.dev}/include
+      ZLIB_LIB     = ${zlib.out}/lib
       OLD_ZLIB     = False
       GZIP_OS_CODE = AUTO_DETECT
       USE_ZLIB_NG  = False
-    ''
-    + lib.optionalString (lib.versionAtLeast version "5.40.0") ''
-      ZLIB_INCLUDE = ${zlib.dev}/include
-      ZLIB_LIB     = ${zlib.out}/lib
-    ''
-    + ''
       EOF
     ''
     + lib.optionalString stdenv.hostPlatform.isDarwin ''
diff --git a/pkgs/development/libraries/sqlite/default.nix b/pkgs/development/libraries/sqlite/default.nix
index 8361b27443..48f48e4e3e 100644
--- a/pkgs/development/libraries/sqlite/default.nix
+++ b/pkgs/development/libraries/sqlite/default.nix
@@ -15,6 +15,9 @@
   sqlite-rsync,
   tinysparql,
 
+  # use zlib unless it's unavailable as we're bootstrapping it
+  withZlib ? true,
+
   # uses readline & ncurses for a better interactive experience if set to true
   interactive ? false,
 
@@ -79,13 +82,14 @@ stdenv.mkDerivation (finalAttrs: {
         'if {0 && [clang_sanitize_address]==0} {'
   '';
 
-  buildInputs = [
-    zlib
-  ]
-  ++ lib.optionals interactive [
-    readline
-    ncurses
-  ];
+  buildInputs =
+    lib.optionals withZlib [
+      zlib
+    ]
+    ++ lib.optionals interactive [
+      readline
+      ncurses
+    ];
 
   strictDeps = true;
 
diff --git a/pkgs/development/libraries/zlib/default.nix b/pkgs/development/libraries/zlib/default.nix
index 0c9693d2a4..99cb49d642 100644
--- a/pkgs/development/libraries/zlib/default.nix
+++ b/pkgs/development/libraries/zlib/default.nix
@@ -3,22 +3,7 @@
   stdenv,
   fetchurl,
   shared ? !stdenv.hostPlatform.isStatic,
-  # zlib's hand-written `./configure` script is a bit buggy, and it always
-  # builds the static library. The `--enable-shared` argument (alias to
-  # `--shared`) makes it build the shared library too. The `--static` argument
-  # is particularly confusing - if used after `--shared` it disables the build
-  # of the shared library. See also:
-  #
-  # - https://github.com/madler/zlib/pull/394
-  #
-  # Since --static is aliased to --disable-shared, we use this flag in the
-  # `configureFlags` below, along with a few more relevant arguments to
-  # `stdenv.mkDerivation`.
-  #
-  # We avoid the closure size penalty of this buggy upstream behavior by using
-  # a dedicated output for the static library, which is fortuenatly also
-  # supported by the `--libdir` argument to `./configure`.
-  splitStaticOutput ? shared && !(stdenv.hostPlatform.isWindows || stdenv.hostPlatform.isCygwin),
+  cmakeMinimal,
   testers,
   minizip,
 }:
@@ -32,76 +17,30 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "zlib";
   version = "1.4";
 
-  src =
-    let
-      inherit (finalAttrs) version;
-    in
-    fetchurl {
-      urls = [
-        # This URL works for 1.2.13 only; hopefully also for future releases.
-        "https://github.com/madler/zlib/releases/download/v${version}/zlib-${version}.tar.gz"
-        # Stable archive path, but captcha can be encountered, causing hash mismatch.
-        "https://www.zlib.net/fossils/zlib-${version}.tar.gz"
-      ];
-      hash = "sha256-At0Vl4NnenScBK290CtVuKK8x+BU9Rt2tUkZmpFq1YQ=";
-    };
-
-  patches = [
-    # https://github.com/madler/zlib/pull/1296
-    ./mingw-shared.patch
-  ];
-
-  postPatch = ''
-    substituteInPlace configure \
-      --replace-fail '/usr/bin/libtool' '${stdenv.cc.targetPrefix}ar' \
-      --replace-fail 'AR="libtool"' 'AR="${stdenv.cc.targetPrefix}ar"' \
-      --replace-fail 'ARFLAGS="-o"' 'ARFLAGS="-r"'
-    substituteInPlace win32/zlib.def \
-      --replace-fail 'gzopen_w' ""
-    substituteInPlace zlib.pc.in \
-      --replace-fail 'Libs: -L''${libdir} -L''${sharedlibdir} -lz' 'Libs: -L''${${lib.optionalString shared "shared"}libdir} -lz'
-  '';
-
-  strictDeps = true;
+  src = fetchurl {
+    url = "https://github.com/madler/zlib/releases/download/v${finalAttrs.version}/zlib-${finalAttrs.version}.tar.gz";
+    hash = "sha256-At0Vl4NnenScBK290CtVuKK8x+BU9Rt2tUkZmpFq1YQ=";
+  };
+
   outputs = [
     "out"
     "dev"
-  ]
-  ++ lib.optional splitStaticOutput "static";
-  setOutputFlags = false;
-  outputDoc = "dev"; # single tiny man3 page
+    "man"
+  ];
 
-  preConfigure = lib.optionalString (stdenv.hostPlatform != stdenv.buildPlatform) ''
-    export CHOST=${stdenv.hostPlatform.config}
-  '';
+  strictDeps = true;
 
-  configureFlags = [
-    "--includedir=${placeholder "dev"}/include"
-    "--sharedlibdir=${placeholder "out"}/${if stdenv.hostPlatform.isWindows then "bin" else "lib"}"
-    "--libdir=${placeholder (if splitStaticOutput then "static" else "out")}/lib"
-    # See comment near splitStaticOutput argument
-    (lib.enableFeature shared "shared")
-  ];
-  dontDisableStatic = true;
-  dontAddStaticConfigureFlags = true;
+  nativeBuildInputs = [ cmakeMinimal ];
 
-  # Note we don't need to set `dontDisableStatic`, because static-disabling
-  # works by grepping for `enable-static` in the `./configure` script
-  # (see `pkgs/stdenv/generic/setup.sh`), and zlib's handwritten one does
-  # not have such.
-  # It wouldn't hurt setting `dontDisableStatic = static && !splitStaticOutput`
-  # here (in case zlib ever switches to autoconf in the future),
-  # but we don't do it simply to avoid mass rebuilds.
+  cmakeFlags = [
+    (lib.cmakeBool "ZLIB_BUILD_SHARED" shared)
+    (lib.cmakeBool "ZLIB_BUILD_STATIC" (!shared))
+    # TODO: test if this is useful / builds less
+    # (lib.cmakeBool "ZLIB_BUILD_TESTING" finalAttrs.finalPackage.doCheck)
+  ];
 
-  postInstall =
-    # jww (2015-01-06): Sometimes this library install as a .so, even on
-    # Darwin; others time it installs as a .dylib.  I haven't yet figured out
-    # what causes this difference.
-    lib.optionalString stdenv.hostPlatform.isDarwin ''
-      for file in $out/lib/*.so* $out/lib/*.dylib* ; do
-        ${stdenv.cc.bintools.targetPrefix}install_name_tool -id "$file" $file
-      done
-    '';
+  # TODO: check if this is doing anything
+  doCheck = true;
 
   env =
     lib.optionalAttrs (!stdenv.hostPlatform.isDarwin) {
@@ -127,28 +66,12 @@ stdenv.mkDerivation (finalAttrs: {
   # We don't strip on static cross-compilation because of reports that native
   # stripping corrupted the target library; see commit 12e960f5 for the report.
   dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
-  configurePlatforms = [ ];
-
-  installFlags = lib.optionals (stdenv.hostPlatform.isMinGW || stdenv.hostPlatform.isCygwin) [
-    "BINARY_PATH=$(out)/bin"
-    "INCLUDE_PATH=$(dev)/include"
-    "LIBRARY_PATH=$(out)/lib"
-  ];
-
-  enableParallelBuilding = true;
-  doCheck = true;
-
-  makeFlags = [
-    "PREFIX=${stdenv.cc.targetPrefix}"
-    "pkgconfigdir=${placeholder "dev"}/share/pkgconfig"
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isCygwin [
-    "SHAREDLIB=cygz.dll"
-    "IMPLIB=libz.dll.a"
-  ];
 
   passthru.tests = {
-    pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+    pkg-config = testers.hasPkgConfigModules {
+      package = finalAttrs.finalPackage;
+      versionCheck = true;
+    };
     # uses `zlib` derivation:
     inherit minizip;
   };
diff --git a/pkgs/development/libraries/zlib/mingw-shared.patch b/pkgs/development/libraries/zlib/mingw-shared.patch
deleted file mode 100644
index 9f08476a3a..0000000000
--- a/pkgs/development/libraries/zlib/mingw-shared.patch
+++ /dev/null
@@ -1,13 +0,0 @@ diff --git a/configure b/configure
-diff --git a/configure b/configure
-index c55098a..07f7c08 100755
---- a/configure
-+++ b/configure
-@@ -243,6 +243,8 @@ if test "$gcc" -eq 1 && ($cc -c $test.c) >> configure.log 2>&1; then
-         echo "If this doesn't work for you, try win32/Makefile.gcc." | tee -a configure.log
-         LDSHARED=${LDSHARED-"$cc -shared"}
-         LDSHAREDLIBC=""
-+        shared_ext='.dll'
-+        SHAREDLIB='libz.dll'
-         EXE='.exe' ;;
-   QNX*) # This is for QNX6. I suppose that the QNX rule below is for QNX2,QNX4
-         # (alain.bonnefoy@icbt.com)
diff --git a/pkgs/stdenv/darwin/default.nix b/pkgs/stdenv/darwin/default.nix
index 80a4e9217a..6827c28bac 100644
--- a/pkgs/stdenv/darwin/default.nix
+++ b/pkgs/stdenv/darwin/default.nix
@@ -550,6 +550,8 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
         # Use this stage’s CF to build CMake. It’s required but can’t be included in the stdenv.
         cmake = self.cmakeMinimal;
 
+        file = super.file.override { withZlib = false; };
+
         # Use libiconvReal with gettext to break an infinite recursion.
         gettext = super.gettext.override { libiconv = super.libiconvReal; };
 
@@ -569,6 +571,13 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
 
         ninja = super.ninja.override { buildDocs = false; };
 
+        perl = super.perl.override { enableZlib = false; };
+        perlPackages = super.perlPackages.overrideScope (
+          final: prev: {
+            perl = self.perl;
+          }
+        );
+
         # pkg-config builds glib, which checks for `arpa/nameser.h` and fails to build if it can’t find it.
         # libresolv is normally propagated by the SDK, but propagation is disabled early in the bootstrap.
         # Trying to add libresolv as a dependency causes an infinite recursion. Use pkgconf instead.
@@ -594,10 +603,13 @@ assert bootstrapTools.passthru.isFromBootstrapFiles or false; # sanity check
           pythonAttr = "python3-bootstrap";
           zstd = null; # Avoid infinite recursion due to zstd depending on libiconv, which depends on Python via Meson.
           enableLTO = false;
+          withZlib = false;
         };
 
         scons = super.scons.override { python3Packages = self.python3.pkgs; };
 
+        sqlite = super.sqlite.override { withZlib = false; };
+
         xar = super.xarMinimal;
 
         darwin = super.darwin.overrideScope (
diff --git a/pkgs/stdenv/linux/default.nix b/pkgs/stdenv/linux/default.nix
index f0d8ff0ea6..adfabf02a6 100644
--- a/pkgs/stdenv/linux/default.nix
+++ b/pkgs/stdenv/linux/default.nix
@@ -297,6 +297,7 @@ in
         perl = super.perl.override {
           enableThreading = false;
           enableCrypt = false;
+          enableZlib = false;
         };
 
         # Let gettext "checking for working iconv" success without trying
diff --git a/pkgs/tools/text/patchutils/generic.nix b/pkgs/tools/text/patchutils/generic.nix
index 0cbe124648..5737f7f78e 100644
--- a/pkgs/tools/text/patchutils/generic.nix
+++ b/pkgs/tools/text/patchutils/generic.nix
@@ -20,7 +20,10 @@ stdenv.mkDerivation (finalAttrs: {
     inherit sha256;
   };
 
-  nativeBuildInputs = [ makeWrapper ];
+  nativeBuildInputs = [
+    makeWrapper
+    perl
+  ];
   buildInputs = [
     perl
     bashNonInteractive
@@ -28,10 +31,6 @@ stdenv.mkDerivation (finalAttrs: {
   ++ extraBuildInputs;
   hardeningDisable = [ "format" ];
 
-  preConfigure = ''
-    export PERL=${perl.interpreter}
-  '';
-
   postInstall = ''
     for bin in $out/bin/*; do
       if [[ ! -h "$bin" ]]; then

```
