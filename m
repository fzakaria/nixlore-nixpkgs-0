From: "Elliot Cameron" <camerone@deshaw.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] R: use __structuredAttrs
Date: Sat, 14 Nov 2026 02:15:45 +0000
Message-ID: <587936.patch.356c10e32f7f@nixpkgs.nixlore.dev>
In-Reply-To: <587936@nixpkgs.nixlore.dev>
References: <587936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587936/commits/356c10e32f7fa55a7882af13682ebcb8c1e7bd61
X-GitHub-Login: de11n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Use __structuredAttrs and convert the configure flags to a Nix list.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/r/R/package.nix | 68 ++++++++++++++++++++----------------
 1 file changed, 37 insertions(+), 31 deletions(-)

diff --git a/pkgs/by-name/r/R/package.nix b/pkgs/by-name/r/R/package.nix
index 7310f114d555..05c1a26e006c 100644
--- a/pkgs/by-name/r/R/package.nix
+++ b/pkgs/by-name/r/R/package.nix
@@ -129,42 +129,48 @@ stdenv.mkDerivation (finalAttrs: {
 
   dontDisableStatic = static;
 
+  __structuredAttrs = true;
+
+  configureFlags = [
+    "--disable-lto"
+    "--with${lib.optionalString (!withRecommendedPackages) "out"}-recommended-packages"
+    "--with-blas=-L${blas}/lib -lblas"
+    "--with-lapack=-L${lapack}/lib -llapack"
+    "--with-readline"
+    "--with-tcltk"
+    "--with-tcl-config=${tcl}/lib/tclConfig.sh"
+    "--with-tk-config=${tk}/lib/tkConfig.sh"
+    "--with-cairo"
+    "--with-libpng"
+    "--with-jpeglib"
+    "--with-libtiff"
+    "--with-ICU"
+    (if static then "--enable-R-static-lib" else "--enable-R-shlib")
+    "FC=${gfortran}/bin/gfortran"
+    "F77=${gfortran}/bin/gfortran"
+    "CURL_CONFIG=${lib.getExe' (lib.getDev curl) "curl-config"}"
+    "r_cv_have_curl728=yes"
+    "R_SHELL=${stdenv.shell}"
+  ]
+  ++ lib.optional enableStrictBarrier "--enable-strict-barrier"
+  ++ lib.optional enableMemoryProfiling "--enable-memory-profiling"
+  ++ (if enableJava then [ "JAVA_HOME=${jdk}" ] else [ "--disable-java" ])
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    "--disable-R-framework"
+    "--without-x"
+    "--without-static-cairo"
+    "OBJC=clang"
+    "CPPFLAGS=-isystem ${lib.getInclude stdenv.cc.libcxx}/include/c++/v1"
+    "LDFLAGS=-L${lib.getLib stdenv.cc.libcxx}/lib"
+  ];
+
+  # Absolute paths, so that R CMD INSTALL finds these tools in R's closure at run time.
   preConfigure = ''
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
+    configureFlags+=(
       AR=$(type -p ar)
-      AWK=$(type -p gawk)
       CC=$(type -p cc)
       CXX=$(type -p c++)
-      FC="${gfortran}/bin/gfortran" F77="${gfortran}/bin/gfortran"
-      ${if enableJava then "JAVA_HOME='${jdk}'" else "--disable-java"}
       RANLIB=$(type -p ranlib)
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
     )
     echo >>etc/Renviron.in 'TCLLIBPATH="${tk}/lib ''${TCLLIBPATH}"'
     echo >>etc/Renviron.in 'TZDIR=${tzdata}/share/zoneinfo'
