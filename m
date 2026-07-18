From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] R: move to pkgs/by-name
Date: Sat, 18 Jul 2026 07:10:52 +0000
Message-ID: <543145.patch.af81cef5085f@nixpkgs.nixlore.dev>
In-Reply-To: <543145@nixpkgs.nixlore.dev>
References: <543145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/543145/commits/af81cef5085f38ef36b75051d8920c35876dfac8
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   2 +-
 pkgs/applications/science/math/R/default.nix  | 256 ------------------
 .../math/R/no-usr-local-search-paths.patch    |  24 --
 .../applications/science/math/R/setup-hook.sh |   7 -
 .../r/R/no-usr-local-search-paths.patch       |  24 ++
 pkgs/by-name/r/R/package.nix                  | 256 ++++++++++++++++++
 pkgs/by-name/r/R/setup-hook.sh                |   7 +
 pkgs/top-level/all-packages.nix               |   2 -
 8 files changed, 288 insertions(+), 290 deletions(-)
 delete mode 100644 pkgs/applications/science/math/R/default.nix
 delete mode 100644 pkgs/applications/science/math/R/no-usr-local-search-paths.patch
 delete mode 100644 pkgs/applications/science/math/R/setup-hook.sh
 create mode 100644 pkgs/by-name/r/R/no-usr-local-search-paths.patch
 create mode 100644 pkgs/by-name/r/R/package.nix
 create mode 100644 pkgs/by-name/r/R/setup-hook.sh

diff --git a/ci/OWNERS b/ci/OWNERS
index 2d1a46e2ccff..65983ab9938d 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -211,7 +211,7 @@ nixos/modules/installer/tools/nix-fallback-paths.nix  @Artturin @Ericson2314 @lo
 /pkgs/development/perl-modules      @stigtsp @marcusramberg
 
 # R
-/pkgs/applications/science/math/R   @jbedo
+/pkgs/by-name/r/R   @jbedo
 /pkgs/development/r-modules         @jbedo
 
 # Rust
diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
deleted file mode 100644
index 64099defb95b..000000000000
--- a/pkgs/applications/science/math/R/default.nix
+++ /dev/null
@@ -1,256 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  bzip2,
-  gfortran,
-  libx11,
-  libxmu,
-  libxt,
-  libjpeg,
-  libpng,
-  libtiff,
-  ncurses,
-  pango,
-  pcre2,
-  perl,
-  readline,
-  tcl,
-  texliveSmall,
-  tk,
-  xz,
-  zlib,
-  less,
-  texinfo,
-  graphviz,
-  icu,
-  pkg-config,
-  bison,
-  which,
-  llvmPackages,
-  jdk,
-  blas,
-  lapack,
-  curl,
-  tzdata,
-  withRecommendedPackages ? false,
-  enableStrictBarrier ? false,
-  enableMemoryProfiling ? false,
-  # R as of writing does not support outputting both .so and .a files; it outputs:
-  #     --enable-R-static-lib conflicts with --enable-R-shlib and will be ignored
-  static ? false,
-  testers,
-}:
-
-assert (!blas.isILP64) && (!lapack.isILP64);
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "R";
-  version = "4.6.1";
-
-  src =
-    let
-      inherit (finalAttrs) pname version;
-    in
-    fetchurl {
-      url = "https://cran.r-project.org/src/base/R-${lib.versions.major version}/${pname}-${version}.tar.gz";
-      hash = "sha256-TabmHSwKrF8UoufkMstfzCae/oPaQpMFC6fwPf9OLPQ=";
-    };
-
-  outputs = [
-    "out"
-    "man"
-    "tex"
-  ];
-
-  nativeBuildInputs = [
-    bison
-    perl
-    pkg-config
-    tzdata
-    which
-  ]
-  # TODO: Remove once #536365 reaches this branch
-  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.lld;
-
-  buildInputs = [
-    bzip2
-    gfortran
-    libx11
-    libxmu
-    libxt
-    libxt
-    libjpeg
-    libpng
-    libtiff
-    ncurses
-    pango
-    pcre2
-    readline
-    (texliveSmall.withPackages (
-      ps: with ps; [
-        inconsolata
-        helvetic
-        ps.texinfo
-        fancyvrb
-        cm-super
-        rsfs
-      ]
-    ))
-    xz
-    zlib
-    less
-    texinfo
-    graphviz
-    icu
-    which
-    blas
-    lapack
-    curl
-    tcl
-    tk
-    jdk
-  ];
-  strictDeps = true;
-
-  patches = [
-    ./no-usr-local-search-paths.patch
-  ];
-
-  # Test of the examples for package 'tcltk' fails in Darwin sandbox. See:
-  # https://github.com/NixOS/nixpkgs/issues/146131
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace configure \
-      --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib" \
-      --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib" \
-      --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
-    substituteInPlace tests/Examples/Makefile.in \
-      --replace "test-Examples: test-Examples-Base" "test-Examples:" # do not test the examples
-  '';
-
-  dontDisableStatic = static;
-
-  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
-    # TODO: Remove once #536365 reaches this branch
-    NIX_CFLAGS_LINK = "-fuse-ld=lld";
-  };
-
-  preConfigure = ''
-    configureFlagsArray=(
-      --disable-lto
-      --with${lib.optionalString (!withRecommendedPackages) "out"}-recommended-packages
-      --with-blas="-L${blas}/lib -lblas"
-      --with-lapack="-L${lapack}/lib -llapack"
-      --with-readline
-      --with-tcltk --with-tcl-config="${tcl}/lib/tclConfig.sh" --with-tk-config="${tk}/lib/tkConfig.sh"
-      --with-cairo
-      --with-libpng
-      --with-jpeglib
-      --with-libtiff
-      --with-ICU
-      ${lib.optionalString enableStrictBarrier "--enable-strict-barrier"}
-      ${lib.optionalString enableMemoryProfiling "--enable-memory-profiling"}
-      ${if static then "--enable-R-static-lib" else "--enable-R-shlib"}
-      AR=$(type -p ar)
-      AWK=$(type -p gawk)
-      CC=$(type -p cc)
-      CXX=$(type -p c++)
-      FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
-      JAVA_HOME="${jdk}"
-      RANLIB=$(type -p ranlib)
-      CURL_CONFIG="${lib.getExe' (lib.getDev curl) "curl-config"}"
-      r_cv_have_curl728=yes
-      R_SHELL="${stdenv.shell}"
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    --disable-R-framework
-    --without-x
-    --without-static-cairo
-    OBJC="clang"
-    CPPFLAGS="-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
-    LDFLAGS="-L${lib.getLib stdenv.cc.libcxx}/lib"
-  ''
-  + ''
-    )
-    echo >>etc/Renviron.in "TCLLIBPATH=${tk}/lib"
-    echo >>etc/Renviron.in "TZDIR=${tzdata}/share/zoneinfo"
-  '';
-
-  installTargets = [
-    "install"
-    "install-info"
-    "install-pdf"
-  ];
-
-  # move tex files to $tex for use with texlive.combine
-  # add link in $out since ${R_SHARE_DIR}/texmf is hardcoded in several places
-  postInstall = ''
-    mv -T "$out/lib/R/share/texmf" "$tex"
-    ln -s "$tex" "$out/lib/R/share/texmf"
-  '';
-
-  # The store path to "which" is baked into src/library/base/R/unix/system.unix.R,
-  # but Nix cannot detect it as a run-time dependency because the installed file
-  # is compiled and compressed, which hides the store path.
-  postFixup = ''
-    echo ${which} > $out/nix-support/undetected-runtime-dependencies
-    ${lib.optionalString stdenv.hostPlatform.isLinux ''find $out -name "*.so" -exec patchelf {} --add-rpath $out/lib/R/lib \;''}
-  '';
-
-  doCheck = true;
-  preCheck = "export HOME=$TMPDIR; export TZ=CET; bin/Rscript -e 'sessionInfo()'";
-
-  enableParallelBuilding = true;
-
-  setupHook = ./setup-hook.sh;
-
-  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-  # dependencies (based on \RequirePackage in jss.cls, Rd.sty, Sweave.sty)
-  passthru.tlDeps = ps: [
-    ps.amsfonts
-    ps.amsmath
-    ps.fancyvrb
-    ps.graphics
-    ps.hyperref
-    ps.iftex
-    ps.jknapltx
-    ps.latex
-    ps.lm
-    ps.tools
-    ps.upquote
-    ps.url
-  ];
-
-  meta = {
-    homepage = "http://www.r-project.org/";
-    description = "Free software environment for statistical computing and graphics";
-    mainProgram = "R";
-    license = lib.licenses.gpl2Plus;
-
-    longDescription = ''
-      GNU R is a language and environment for statistical computing and
-      graphics that provides a wide variety of statistical (linear and
-      nonlinear modelling, classical statistical tests, time-series
-      analysis, classification, clustering, ...) and graphical
-      techniques, and is highly extensible. One of R's strengths is the
-      ease with which well-designed publication-quality plots can be
-      produced, including mathematical symbols and formulae where
-      needed. R is an integrated suite of software facilities for data
-      manipulation, calculation and graphical display. It includes an
-      effective data handling and storage facility, a suite of operators
-      for calculations on arrays, in particular matrices, a large,
-      coherent, integrated collection of intermediate tools for data
-      analysis, graphical facilities for data analysis and display
-      either on-screen or on hardcopy, and a well-developed, simple and
-      effective programming language which includes conditionals, loops,
-      user-defined recursive functions and input and output facilities.
-    '';
-
-    pkgConfigModules = [ "libR" ];
-    platforms = lib.platforms.all;
-
-    maintainers = with lib.maintainers; [ jbedo ];
-    teams = [ lib.teams.sage ];
-  };
-})
diff --git a/pkgs/applications/science/math/R/no-usr-local-search-paths.patch b/pkgs/applications/science/math/R/no-usr-local-search-paths.patch
deleted file mode 100644
index 6c7f6d4ee02a..000000000000
--- a/pkgs/applications/science/math/R/no-usr-local-search-paths.patch
+++ /dev/null
@@ -1,24 +0,0 @@
-diff -ubr R-3.0.1-orig/configure R-3.0.1/configure
---- R-3.0.1-orig/configure	2013-07-04 10:46:42.336133947 +0200
-+++ R-3.0.1/configure	2013-07-04 10:46:17.181919960 +0200
-@@ -3800,13 +3800,13 @@
- : ${LIBnn=$libnn}
- ## We provide these defaults so that headers and libraries in
- ## '/usr/local' are found (by the native tools, mostly).
--if test -f "/sw/etc/fink.conf"; then
--  : ${CPPFLAGS="-I/sw/include -I/usr/local/include"}
--  : ${LDFLAGS="-L/sw/lib -L/usr/local/lib"}
--else
--  : ${CPPFLAGS="-I/usr/local/include"}
--  : ${LDFLAGS="-L/usr/local/${LIBnn}"}
--fi
-+# if test -f "/sw/etc/fink.conf"; then
-+#   : ${CPPFLAGS="-I/sw/include -I/usr/local/include"}
-+#   : ${LDFLAGS="-L/sw/lib -L/usr/local/lib"}
-+# else
-+#   : ${CPPFLAGS="-I/usr/local/include"}
-+#   : ${LDFLAGS="-L/usr/local/${LIBnn}"}
-+# fi
- 
- ## take care not to  override the command-line setting
- if test "${libdir}" = '${exec_prefix}/lib'; then
diff --git a/pkgs/applications/science/math/R/setup-hook.sh b/pkgs/applications/science/math/R/setup-hook.sh
deleted file mode 100644
index 6951e2a4b61b..000000000000
--- a/pkgs/applications/science/math/R/setup-hook.sh
+++ /dev/null
@@ -1,7 +0,0 @@
-addRLibPath () {
-    if [[ -d "$1/library" ]]; then
-        addToSearchPath R_LIBS_SITE "$1/library"
-    fi
-}
-
-addEnvHooks "$targetOffset" addRLibPath
diff --git a/pkgs/by-name/r/R/no-usr-local-search-paths.patch b/pkgs/by-name/r/R/no-usr-local-search-paths.patch
new file mode 100644
index 000000000000..6c7f6d4ee02a
--- /dev/null
+++ b/pkgs/by-name/r/R/no-usr-local-search-paths.patch
@@ -0,0 +1,24 @@
+diff -ubr R-3.0.1-orig/configure R-3.0.1/configure
+--- R-3.0.1-orig/configure	2013-07-04 10:46:42.336133947 +0200
++++ R-3.0.1/configure	2013-07-04 10:46:17.181919960 +0200
+@@ -3800,13 +3800,13 @@
+ : ${LIBnn=$libnn}
+ ## We provide these defaults so that headers and libraries in
+ ## '/usr/local' are found (by the native tools, mostly).
+-if test -f "/sw/etc/fink.conf"; then
+-  : ${CPPFLAGS="-I/sw/include -I/usr/local/include"}
+-  : ${LDFLAGS="-L/sw/lib -L/usr/local/lib"}
+-else
+-  : ${CPPFLAGS="-I/usr/local/include"}
+-  : ${LDFLAGS="-L/usr/local/${LIBnn}"}
+-fi
++# if test -f "/sw/etc/fink.conf"; then
++#   : ${CPPFLAGS="-I/sw/include -I/usr/local/include"}
++#   : ${LDFLAGS="-L/sw/lib -L/usr/local/lib"}
++# else
++#   : ${CPPFLAGS="-I/usr/local/include"}
++#   : ${LDFLAGS="-L/usr/local/${LIBnn}"}
++# fi
+ 
+ ## take care not to  override the command-line setting
+ if test "${libdir}" = '${exec_prefix}/lib'; then
diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
new file mode 100644
index 000000000000..64099defb95b
--- /dev/null
+++ b/pkgs/by-name/r/R/package.nix
@@ -0,0 +1,256 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  bzip2,
+  gfortran,
+  libx11,
+  libxmu,
+  libxt,
+  libjpeg,
+  libpng,
+  libtiff,
+  ncurses,
+  pango,
+  pcre2,
+  perl,
+  readline,
+  tcl,
+  texliveSmall,
+  tk,
+  xz,
+  zlib,
+  less,
+  texinfo,
+  graphviz,
+  icu,
+  pkg-config,
+  bison,
+  which,
+  llvmPackages,
+  jdk,
+  blas,
+  lapack,
+  curl,
+  tzdata,
+  withRecommendedPackages ? false,
+  enableStrictBarrier ? false,
+  enableMemoryProfiling ? false,
+  # R as of writing does not support outputting both .so and .a files; it outputs:
+  #     --enable-R-static-lib conflicts with --enable-R-shlib and will be ignored
+  static ? false,
+  testers,
+}:
+
+assert (!blas.isILP64) && (!lapack.isILP64);
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "R";
+  version = "4.6.1";
+
+  src =
+    let
+      inherit (finalAttrs) pname version;
+    in
+    fetchurl {
+      url = "https://cran.r-project.org/src/base/R-${lib.versions.major version}/${pname}-${version}.tar.gz";
+      hash = "sha256-TabmHSwKrF8UoufkMstfzCae/oPaQpMFC6fwPf9OLPQ=";
+    };
+
+  outputs = [
+    "out"
+    "man"
+    "tex"
+  ];
+
+  nativeBuildInputs = [
+    bison
+    perl
+    pkg-config
+    tzdata
+    which
+  ]
+  # TODO: Remove once #536365 reaches this branch
+  ++ lib.optional stdenv.hostPlatform.isDarwin llvmPackages.lld;
+
+  buildInputs = [
+    bzip2
+    gfortran
+    libx11
+    libxmu
+    libxt
+    libxt
+    libjpeg
+    libpng
+    libtiff
+    ncurses
+    pango
+    pcre2
+    readline
+    (texliveSmall.withPackages (
+      ps: with ps; [
+        inconsolata
+        helvetic
+        ps.texinfo
+        fancyvrb
+        cm-super
+        rsfs
+      ]
+    ))
+    xz
+    zlib
+    less
+    texinfo
+    graphviz
+    icu
+    which
+    blas
+    lapack
+    curl
+    tcl
+    tk
+    jdk
+  ];
+  strictDeps = true;
+
+  patches = [
+    ./no-usr-local-search-paths.patch
+  ];
+
+  # Test of the examples for package 'tcltk' fails in Darwin sandbox. See:
+  # https://github.com/NixOS/nixpkgs/issues/146131
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace configure \
+      --replace "-install_name libRblas.dylib" "-install_name $out/lib/R/lib/libRblas.dylib" \
+      --replace "-install_name libRlapack.dylib" "-install_name $out/lib/R/lib/libRlapack.dylib" \
+      --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
+    substituteInPlace tests/Examples/Makefile.in \
+      --replace "test-Examples: test-Examples-Base" "test-Examples:" # do not test the examples
+  '';
+
+  dontDisableStatic = static;
+
+  env = lib.optionalAttrs stdenv.hostPlatform.isDarwin {
+    # TODO: Remove once #536365 reaches this branch
+    NIX_CFLAGS_LINK = "-fuse-ld=lld";
+  };
+
+  preConfigure = ''
+    configureFlagsArray=(
+      --disable-lto
+      --with${lib.optionalString (!withRecommendedPackages) "out"}-recommended-packages
+      --with-blas="-L${blas}/lib -lblas"
+      --with-lapack="-L${lapack}/lib -llapack"
+      --with-readline
+      --with-tcltk --with-tcl-config="${tcl}/lib/tclConfig.sh" --with-tk-config="${tk}/lib/tkConfig.sh"
+      --with-cairo
+      --with-libpng
+      --with-jpeglib
+      --with-libtiff
+      --with-ICU
+      ${lib.optionalString enableStrictBarrier "--enable-strict-barrier"}
+      ${lib.optionalString enableMemoryProfiling "--enable-memory-profiling"}
+      ${if static then "--enable-R-static-lib" else "--enable-R-shlib"}
+      AR=$(type -p ar)
+      AWK=$(type -p gawk)
+      CC=$(type -p cc)
+      CXX=$(type -p c++)
+      FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
+      JAVA_HOME="${jdk}"
+      RANLIB=$(type -p ranlib)
+      CURL_CONFIG="${lib.getExe' (lib.getDev curl) "curl-config"}"
+      r_cv_have_curl728=yes
+      R_SHELL="${stdenv.shell}"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    --disable-R-framework
+    --without-x
+    --without-static-cairo
+    OBJC="clang"
+    CPPFLAGS="-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+    LDFLAGS="-L${lib.getLib stdenv.cc.libcxx}/lib"
+  ''
+  + ''
+    )
+    echo >>etc/Renviron.in "TCLLIBPATH=${tk}/lib"
+    echo >>etc/Renviron.in "TZDIR=${tzdata}/share/zoneinfo"
+  '';
+
+  installTargets = [
+    "install"
+    "install-info"
+    "install-pdf"
+  ];
+
+  # move tex files to $tex for use with texlive.combine
+  # add link in $out since ${R_SHARE_DIR}/texmf is hardcoded in several places
+  postInstall = ''
+    mv -T "$out/lib/R/share/texmf" "$tex"
+    ln -s "$tex" "$out/lib/R/share/texmf"
+  '';
+
+  # The store path to "which" is baked into src/library/base/R/unix/system.unix.R,
+  # but Nix cannot detect it as a run-time dependency because the installed file
+  # is compiled and compressed, which hides the store path.
+  postFixup = ''
+    echo ${which} > $out/nix-support/undetected-runtime-dependencies
+    ${lib.optionalString stdenv.hostPlatform.isLinux ''find $out -name "*.so" -exec patchelf {} --add-rpath $out/lib/R/lib \;''}
+  '';
+
+  doCheck = true;
+  preCheck = "export HOME=$TMPDIR; export TZ=CET; bin/Rscript -e 'sessionInfo()'";
+
+  enableParallelBuilding = true;
+
+  setupHook = ./setup-hook.sh;
+
+  passthru.tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+  # dependencies (based on \RequirePackage in jss.cls, Rd.sty, Sweave.sty)
+  passthru.tlDeps = ps: [
+    ps.amsfonts
+    ps.amsmath
+    ps.fancyvrb
+    ps.graphics
+    ps.hyperref
+    ps.iftex
+    ps.jknapltx
+    ps.latex
+    ps.lm
+    ps.tools
+    ps.upquote
+    ps.url
+  ];
+
+  meta = {
+    homepage = "http://www.r-project.org/";
+    description = "Free software environment for statistical computing and graphics";
+    mainProgram = "R";
+    license = lib.licenses.gpl2Plus;
+
+    longDescription = ''
+      GNU R is a language and environment for statistical computing and
+      graphics that provides a wide variety of statistical (linear and
+      nonlinear modelling, classical statistical tests, time-series
+      analysis, classification, clustering, ...) and graphical
+      techniques, and is highly extensible. One of R's strengths is the
+      ease with which well-designed publication-quality plots can be
+      produced, including mathematical symbols and formulae where
+      needed. R is an integrated suite of software facilities for data
+      manipulation, calculation and graphical display. It includes an
+      effective data handling and storage facility, a suite of operators
+      for calculations on arrays, in particular matrices, a large,
+      coherent, integrated collection of intermediate tools for data
+      analysis, graphical facilities for data analysis and display
+      either on-screen or on hardcopy, and a well-developed, simple and
+      effective programming language which includes conditionals, loops,
+      user-defined recursive functions and input and output facilities.
+    '';
+
+    pkgConfigModules = [ "libR" ];
+    platforms = lib.platforms.all;
+
+    maintainers = with lib.maintainers; [ jbedo ];
+    teams = [ lib.teams.sage ];
+  };
+})
diff --git a/pkgs/by-name/r/R/setup-hook.sh b/pkgs/by-name/r/R/setup-hook.sh
new file mode 100644
index 000000000000..6951e2a4b61b
--- /dev/null
+++ b/pkgs/by-name/r/R/setup-hook.sh
@@ -0,0 +1,7 @@
+addRLibPath () {
+    if [[ -d "$1/library" ]]; then
+        addToSearchPath R_LIBS_SITE "$1/library"
+    fi
+}
+
+addEnvHooks "$targetOffset" addRLibPath
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index e6a328326105..2b1f0cd9a373 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7129,8 +7129,6 @@ with pkgs;
 
   ### DEVELOPMENT / R MODULES
 
-  R = callPackage ../applications/science/math/R { };
-
   rWrapper = callPackage ../development/r-modules/wrapper.nix {
     recommendedPackages = with rPackages; [
       boot
