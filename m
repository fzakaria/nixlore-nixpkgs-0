From: =?utf-8?q?L=C3=A1szl=C3=B3_Kupcsik?= <dev@biobits.be>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/47] rPackages: Remove explicit references to split outputs
Date: Tue, 07 Jul 2026 15:56:35 +0000
Message-ID: <539315.patch.9a18c354882b@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/9a18c354882b71eacb6ae3081f6953a8580653fd
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Clean up
---
 pkgs/development/r-modules/default.nix | 380 ++++++++++++-------------
 1 file changed, 190 insertions(+), 190 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 3c6c1ce9d34e..a83b5a5fc253 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -930,8 +930,8 @@ let
       mpfr
     ];
     ArrayExpressHTS = with pkgs; [
-      zlib.dev
-      curl.dev
+      zlib
+      curl
       which
     ];
     BNSP = [ pkgs.gsl ];
@@ -946,7 +946,7 @@ let
     ChemmineOB = with pkgs; [
       eigen
       openbabel
-      zlib.dev
+      zlib
     ];
     DEploid = [ pkgs.zlib ];
     DEploid_utils = [ pkgs.zlib ];
@@ -959,43 +959,43 @@ let
       xz
       bzip2
     ];
-    DropletUtils = [ pkgs.zlib.dev ];
-    EHRmuse = [ pkgs.gsl.dev ];
+    DropletUtils = [ pkgs.zlib ];
+    EHRmuse = [ pkgs.gsl ];
     FLAMES = with pkgs; [
-      zlib.dev
-      bzip2.dev
-      xz.dev
+      zlib
+      bzip2
+      xz
     ];
     GLAD = [ pkgs.gsl ];
     GMMAT = with pkgs; [
-      zlib.dev
-      bzip2.dev
+      zlib
+      bzip2
     ];
-    GRAB = [ pkgs.zlib.dev ];
+    GRAB = [ pkgs.zlib ];
     GeneralizedWendland = [ pkgs.gsl ];
     GeoFIS = with pkgs; [
-      mpfr.dev
-      gmp.dev
+      mpfr
+      gmp
     ];
     GrafGen = [ pkgs.zlib ];
-    HDF5Array = [ pkgs.zlib.dev ];
-    HiCDCPlus = [ pkgs.zlib.dev ];
+    HDF5Array = [ pkgs.zlib ];
+    HiCDCPlus = [ pkgs.zlib ];
     HiCParser = [ pkgs.zlib ];
     HiCseg = [ pkgs.gsl ];
     HiSpaR = [ pkgs.armadillo ];
-    HilbertVisGUI = [ pkgs.gtkmm2.dev ];
+    HilbertVisGUI = [ pkgs.gtkmm2 ];
     KFKSDS = [ pkgs.gsl ];
-    KSgeneral = [ pkgs.fftw.dev ];
+    KSgeneral = [ pkgs.fftw ];
     LOMAR = [ pkgs.gmp ];
     Libra = [ pkgs.gsl ];
     MAGEE = with pkgs; [
       zlib
       bzip2
     ];
-    MedianaDesigner = [ pkgs.zlib.dev ];
+    MedianaDesigner = [ pkgs.zlib ];
     MethScope = with pkgs; [
       ncurses
-      zlib.dev
+      zlib
     ];
     NanoMethViz = [ pkgs.zlib ];
     OpenCL = with pkgs; [
@@ -1004,14 +1004,14 @@ let
     ];
     PING = [ pkgs.gsl ];
     PKI = [ pkgs.openssl ];
-    PROJ = [ pkgs.proj.dev ];
-    PoissonBinomial = [ pkgs.fftw.dev ];
-    PoissonMultinomial = [ pkgs.fftw.dev ];
-    PopGenome = [ pkgs.zlib.dev ];
+    PROJ = [ pkgs.proj ];
+    PoissonBinomial = [ pkgs.fftw ];
+    PoissonMultinomial = [ pkgs.fftw ];
+    PopGenome = [ pkgs.zlib ];
     QuasR = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
+      zlib
+      xz
+      bzip2
     ];
     R2SWF = with pkgs; [
       zlib
@@ -1020,7 +1020,7 @@ let
     ];
     RAppArmor = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libapparmor ];
     RGtk2 = [ pkgs.gtk2 ];
-    RITCH = [ pkgs.zlib.dev ];
+    RITCH = [ pkgs.zlib ];
     RKHSMetaMod = [ pkgs.gsl ];
     RMark = [ pkgs.which ];
     RNetCDF = with pkgs; [
@@ -1045,13 +1045,13 @@ let
       boost
       zlib
     ];
-    Rarr = [ pkgs.zlib.dev ];
+    Rarr = [ pkgs.zlib ];
     RationalMatrix = [ pkgs.gmp ];
-    Rbowtie = with pkgs; [ zlib.dev ];
-    Rbowtie2 = [ pkgs.zlib.dev ];
+    Rbowtie = with pkgs; [ zlib ];
+    Rbowtie2 = [ pkgs.zlib ];
     Rbwa = [ pkgs.zlib ];
-    RcppAlgos = [ pkgs.gmp.dev ];
-    RcppBigIntAlgos = [ pkgs.gmp.dev ];
+    RcppAlgos = [ pkgs.gmp ];
+    RcppBigIntAlgos = [ pkgs.gmp ];
     RcppCNPy = [ pkgs.zlib ];
     RcppCWB = with pkgs; [
       pcre2
@@ -1059,18 +1059,18 @@ let
     ];
     RcppPlanc = with pkgs; [
       hwloc
-      hdf5.dev
+      hdf5
     ];
     RcppZiggurat = [ pkgs.gsl ];
     Rfastp = with pkgs; [
-      xz.dev
-      bzip2.dev
-      zlib.dev
+      xz
+      bzip2
+      zlib
     ];
     Rglpk = [ pkgs.glpk ];
     Rhdf5lib = with pkgs; [
       curl
-      zlib.dev
+      zlib
     ];
     Rhtslib = with pkgs; [
       bzip2
@@ -1079,7 +1079,7 @@ let
       zlib
     ];
     Rlibeemd = [ pkgs.gsl ];
-    Rmmquant = [ pkgs.zlib.dev ];
+    Rmmquant = [ pkgs.zlib ];
     Rmpfr = with pkgs; [
       gmp
       mpfr
@@ -1104,24 +1104,24 @@ let
       cgl
       clp
     ];
-    Rwbo = [ pkgs.zlib.dev ];
+    Rwbo = [ pkgs.zlib ];
     SICtools = with pkgs; [
-      zlib.dev
-      ncurses.dev
+      zlib
+      ncurses
     ];
-    SLmetrics = [ pkgs.zlib.dev ];
+    SLmetrics = [ pkgs.zlib ];
     SPARSEMODr = [ pkgs.gsl ];
     SemiCompRisks = [ pkgs.gsl ];
     ShortRead = [ pkgs.zlib ];
-    Signac = [ pkgs.zlib.dev ];
+    Signac = [ pkgs.zlib ];
     SuperGauss = [ pkgs.fftw ];
-    SynExtend = [ pkgs.zlib.dev ];
+    SynExtend = [ pkgs.zlib ];
     TAQMNGR = [ pkgs.zlib ];
     TDA = [ pkgs.gmp ];
     TransView = with pkgs; [
-      xz.dev
-      bzip2.dev
-      zlib.dev
+      xz
+      bzip2
+      zlib
     ];
     V8 = with pkgs; [
       nodejs-slim_22.libv8
@@ -1130,10 +1130,10 @@ let
       icu
     ];
     VariantAnnotation = with pkgs; [
-      zlib.dev
-      curl.dev
-      bzip2.dev
-      xz.dev
+      zlib
+      curl
+      bzip2
+      xz
     ];
     XML = with pkgs; [
       libtool
@@ -1144,10 +1144,10 @@ let
     XVector = [ pkgs.zlib ];
     XYomics = [ pkgs.boost ];
     adbcpostgresql = with pkgs; [
-      readline.dev
-      zlib.dev
-      openssl.dev
-      libkrb5.dev
+      readline
+      zlib
+      openssl
+      libkrb5
       openpam
       libpq
     ];
@@ -1159,7 +1159,7 @@ let
     affyio = [ pkgs.zlib ];
     arcgisplaces = [ pkgs.openssl ];
     archive = [ pkgs.libarchive ];
-    arrangements = with pkgs; [ gmp.dev ];
+    arrangements = with pkgs; [ gmp ];
     asciicast = with pkgs; [
       # deps for `R CMD config --ldflags`
       bzip2
@@ -1171,20 +1171,20 @@ let
     ];
     audio = [ pkgs.portaudio ];
     bamsignals = with pkgs; [
-      zlib.dev
-      xz.dev
+      zlib
+      xz
       bzip2
     ];
     baseline = [ pkgs.lapack ];
-    bayesWatch = [ pkgs.boost.dev ];
+    bayesWatch = [ pkgs.boost ];
     bbl = with pkgs; [ gsl ];
     bgx = [ pkgs.boost ];
-    bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
+    bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid ];
     bigrquerystorage = with pkgs; [
       grpc
       protobuf
     ];
-    bigsnpr = [ pkgs.zlib.dev ];
+    bigsnpr = [ pkgs.zlib ];
     bio3d = [ pkgs.zlib ];
     bioacoustics = [ pkgs.fftw ];
     blosc = [ pkgs.c-blosc ];
@@ -1207,31 +1207,31 @@ let
     ];
     crandep = [ pkgs.gsl ];
     csaw = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
+      zlib
+      xz
+      bzip2
       curl
     ];
     curl = [ pkgs.curl ];
     data_table = [ pkgs.zlib ];
     deepSNV = with pkgs; [
-      xz.dev
-      bzip2.dev
-      zlib.dev
+      xz
+      bzip2
+      zlib
     ];
     devEMF = [ pkgs.zlib ];
     diffHic = with pkgs; [
-      xz.dev
-      bzip2.dev
+      xz
+      bzip2
     ];
     diversitree = [ pkgs.fftw ];
-    divest = [ pkgs.zlib.dev ];
+    divest = [ pkgs.zlib ];
     econetwork = [ pkgs.gsl ];
-    eds = [ pkgs.zlib.dev ];
+    eds = [ pkgs.zlib ];
     epialleleR = with pkgs; [
-      xz.dev
-      bzip2.dev
-      zlib.dev
+      xz
+      bzip2
+      zlib
     ];
     fastpng = [ pkgs.zlib ];
     fftw = [ pkgs.fftw ];
@@ -1243,7 +1243,7 @@ let
       mpfr
       flint
     ];
-    flowWorkspace = [ pkgs.zlib.dev ];
+    flowWorkspace = [ pkgs.zlib ];
     frailtyMMpen = [ pkgs.gsl ];
     fraq = with pkgs; [
       zlib
@@ -1251,17 +1251,17 @@ let
     ];
     fs = [ pkgs.libuv ];
     gamstransfer = [ pkgs.zlib ];
-    gaston = with pkgs; [ zlib.dev ];
+    gaston = with pkgs; [ zlib ];
     gdalcubes = with pkgs; [
-      proj.dev
-      sqlite.dev
+      proj
+      sqlite
     ];
     gdalraster = [ pkgs.proj ];
     gdtools =
       with pkgs;
       [
         cairo
-        fontconfig.lib
+        fontconfig
         freetype
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
@@ -1269,7 +1269,7 @@ let
         libxdmcp
       ];
     gert = [ pkgs.libgit2 ];
-    gfilogisreg = [ pkgs.gmp.dev ];
+    gfilogisreg = [ pkgs.gmp ];
     ggiraph = [ pkgs.libpng ];
     git2r = [ pkgs.libgit2 ];
     glpkAPI = [ pkgs.gmp ];
@@ -1285,7 +1285,7 @@ let
     ];
     hadron = [ pkgs.gsl ];
     haven = [ pkgs.zlib ];
-    hipread = [ pkgs.zlib.dev ];
+    hipread = [ pkgs.zlib ];
     httpuv = [ pkgs.zlib ];
     hypergeo2 = with pkgs; [
       gmp
@@ -1294,7 +1294,7 @@ let
     iBMQ = [ pkgs.gsl ];
     igraph = with pkgs; [
       gmp
-      libxml2.dev
+      libxml2
       glpk
     ];
     ijtiff = with pkgs; [
@@ -1319,28 +1319,28 @@ let
       mpfr
     ];
     iscream = with pkgs; [
-      bzip2.dev
-      xz.dev
-      zlib.dev
+      bzip2
+      xz
+      zlib
     ];
     jack = with pkgs; [
-      gmp.dev
-      mpfr.dev
+      gmp
+      mpfr
     ];
     jackalope = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
+      zlib
+      xz
+      bzip2
     ];
     jpeg = [ pkgs.libjpeg ];
     jqr = [ pkgs.jq ];
     knowYourCG = with pkgs; [
-      zlib.dev
-      ncurses.dev
+      zlib
+      ncurses
     ];
     kza = [ pkgs.fftw ];
     landsepi = [ pkgs.gsl ];
-    largeList = [ pkgs.zlib.dev ];
+    largeList = [ pkgs.zlib ];
     leidenAlg = [ pkgs.gmp ];
     libdeflate = [ pkgs.libdeflate ];
     libstable4u = [ pkgs.gsl ];
@@ -1360,30 +1360,30 @@ let
       clp
     ];
     lwgeom = [ pkgs.proj ];
-    mBvs = [ pkgs.gsl.dev ];
+    mBvs = [ pkgs.gsl ];
     maftools = with pkgs; [
-      zlib.dev
+      zlib
       bzip2
-      xz.dev
+      xz
     ];
     magick = [ pkgs.imagemagick ];
-    mappoly = [ pkgs.zlib.dev ];
+    mappoly = [ pkgs.zlib ];
     markets = [ pkgs.gsl ];
-    matchingMarkets = [ pkgs.zlib.dev ];
+    matchingMarkets = [ pkgs.zlib ];
     methylKit = with pkgs; [
-      zlib.dev
-      bzip2.dev
-      xz.dev
+      zlib
+      bzip2
+      xz
     ];
-    milorGWAS = [ pkgs.zlib.dev ];
+    milorGWAS = [ pkgs.zlib ];
     mitoClone2 = with pkgs; [
-      xz.dev
-      bzip2.dev
-      zlib.dev
+      xz
+      bzip2
+      zlib
     ];
     mixcat = [ pkgs.gsl ];
     multibridge = [ pkgs.mpfr ];
-    mutscan = [ pkgs.zlib.dev ];
+    mutscan = [ pkgs.zlib ];
     mvabund = [ pkgs.gsl ];
     mwaved = [ pkgs.fftw ];
     nanonext = with pkgs; [
@@ -1392,8 +1392,8 @@ let
     ];
     nat = [ pkgs.which ];
     nat_templatebrains = [ pkgs.which ];
-    ncdfFlow = [ pkgs.zlib.dev ];
-    ndjson = [ pkgs.zlib.dev ];
+    ncdfFlow = [ pkgs.zlib ];
+    ndjson = [ pkgs.zlib ];
     neojags = [ pkgs.jags ];
     nloptr = [ pkgs.nlopt ];
     odbc = [ pkgs.unixodbc ];
@@ -1408,41 +1408,41 @@ let
     pbdZMQ = [ pkgs.zeromq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.darwin.binutils ];
     pcaL1 = [ pkgs.clp ];
     pdftools = [ pkgs.poppler ];
-    pgenlibr = [ pkgs.zlib.dev ];
+    pgenlibr = [ pkgs.zlib ];
     pliman = with pkgs; [
-      fftw.dev
-      libpng.dev
+      fftw
+      libpng
     ];
     png = [ pkgs.libpng ];
     podkat = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
+      zlib
+      xz
+      bzip2
     ];
-    poisbinom = [ pkgs.fftw.dev ];
+    poisbinom = [ pkgs.fftw ];
     pqsfinder = [ pkgs.boost ];
-    proj4 = [ pkgs.proj.dev ];
+    proj4 = [ pkgs.proj ];
     protolite = [ pkgs.protobuf ];
-    psbcGroup = [ pkgs.gsl.dev ];
-    qckitfastq = [ pkgs.zlib.dev ];
+    psbcGroup = [ pkgs.gsl ];
+    qckitfastq = [ pkgs.zlib ];
     qpdf = with pkgs; [
-      libjpeg.dev
-      zlib.dev
+      libjpeg
+      zlib
     ];
-    qqconf = [ pkgs.fftw.dev ];
-    qrqc = [ pkgs.zlib.dev ];
+    qqconf = [ pkgs.fftw ];
+    qrqc = [ pkgs.zlib ];
     qspray = with pkgs; [
-      gmp.dev
-      mpfr.dev
+      gmp
+      mpfr
     ];
     rDEA = [ pkgs.glpk ];
     rGEDI = with pkgs; [
-      libgeotiff.dev
+      libgeotiff
       libaec
-      zlib.dev
-      hdf5.dev
+      zlib
+      hdf5
     ];
-    rJPSGCS = [ pkgs.zlib.dev ];
+    rJPSGCS = [ pkgs.zlib ];
     rJava = with pkgs; [
       # deps for `R CMD config --ldflags`
       bzip2
@@ -1453,25 +1453,25 @@ let
       zlib
     ];
     raer = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
+      zlib
+      xz
+      bzip2
     ];
     ragg =
       with pkgs;
       [
-        freetype.dev
-        libpng.dev
-        libtiff.dev
-        zlib.dev
-        libjpeg.dev
-        bzip2.dev
+        freetype
+        libpng
+        libtiff
+        zlib
+        libjpeg
+        bzip2
         libwebp
       ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin lerc.dev;
+      ++ lib.optional stdenv.hostPlatform.isDarwin lerc;
     ratioOfQsprays = with pkgs; [
-      gmp.dev
-      mpfr.dev
+      gmp
+      mpfr
     ];
     ravetools = [ pkgs.fftw ];
     rawrr = [ pkgs.mono ];
@@ -1486,13 +1486,13 @@ let
     rgl = with pkgs; [
       libGLU
       libGL
-      libx11.dev
-      freetype.dev
-      libpng.dev
+      libx11
+      freetype
+      libpng
     ];
     rhdf5filters = with pkgs; [
-      zlib.dev
-      bzip2.dev
+      zlib
+      bzip2
     ];
     ridge = [ pkgs.gsl ];
     rjags = [ pkgs.jags ];
@@ -1501,16 +1501,16 @@ let
       sqlite
     ];
     rmatio = [ pkgs.zlib ];
-    rmumps = with pkgs; [ zlib.dev ];
+    rmumps = with pkgs; [ zlib ];
     rrd = [ pkgs.rrdtool ];
     rsbml = [ pkgs.libsbml ];
-    rsvg = [ pkgs.librsvg.dev ];
+    rsvg = [ pkgs.librsvg ];
     rswipl = with pkgs; [
-      ncurses.dev
+      ncurses
       libxcrypt
-      zlib.dev
+      zlib
     ];
-    rtk = [ pkgs.zlib.dev ];
+    rtk = [ pkgs.zlib ];
     rtmpt = [ pkgs.gsl ];
     rtracklayer = with pkgs; [
       zlib
@@ -1521,26 +1521,26 @@ let
     rzmq = [ pkgs.zeromq ];
     s2 = with pkgs; [
       abseil-cpp
-      openssl.dev
+      openssl
     ];
-    saeMSPE = [ pkgs.gsl.dev ];
+    saeMSPE = [ pkgs.gsl ];
     sbrl = [ pkgs.gmp ];
-    scModels = [ pkgs.mpfr.dev ];
+    scModels = [ pkgs.mpfr ];
     scPipe = with pkgs; [
-      bzip2.dev
-      xz.dev
-      zlib.dev
+      bzip2
+      xz
+      zlib
     ];
-    screenCounter = [ pkgs.zlib.dev ];
+    screenCounter = [ pkgs.zlib ];
     sdcTable = with pkgs; [
       gmp
       glpk
     ];
-    seqTools = [ pkgs.zlib.dev ];
+    seqTools = [ pkgs.zlib ];
     seqbias = with pkgs; [
-      zlib.dev
-      bzip2.dev
-      xz.dev
+      zlib
+      bzip2
+      xz
     ];
     seqinr = [ pkgs.zlib ];
     seqminer = with pkgs; [
@@ -1561,30 +1561,30 @@ let
     simplexreg = [ pkgs.gsl ];
     snpStats = [ pkgs.zlib ];
     sodium = [ pkgs.libsodium ];
-    spFW = [ pkgs.fftw.dev ];
+    spFW = [ pkgs.fftw ];
     spaMM = [ pkgs.gsl ];
-    sparkwarc = [ pkgs.zlib.dev ];
+    sparkwarc = [ pkgs.zlib ];
     spate = [ pkgs.fftw ];
-    specklestar = [ pkgs.fftw.dev ];
+    specklestar = [ pkgs.fftw ];
     sphereTessellation = with pkgs; [
-      gmp.dev
-      mpfr.dev
+      gmp
+      mpfr
     ];
-    spp = with pkgs; [ zlib.dev ];
+    spp = with pkgs; [ zlib ];
     ssh = with pkgs; [ libssh ];
     strawr = [ pkgs.curl ];
     stringfish = [ pkgs.pcre2 ];
     stringi = [ pkgs.icu74 ];
     stsm = [ pkgs.gsl ];
     surveyvoi = with pkgs; [
-      gmp.dev
-      mpfr.dev
+      gmp
+      mpfr
     ];
     svKomodo = [ pkgs.which ];
     svglite = [ pkgs.libpng ];
     symbolicQspray = with pkgs; [
-      gmp.dev
-      mpfr.dev
+      gmp
+      mpfr
     ];
     symengine = with pkgs; [
       mpfr
@@ -1613,14 +1613,14 @@ let
       leptonica
     ];
     textshaping = with pkgs; [
-      harfbuzz.dev
-      freetype.dev
+      harfbuzz
+      freetype
       fribidi
       libpng
     ];
     tfevents = [ pkgs.protobuf ];
     themetagenomics = [ pkgs.zlib ];
-    tidypopgen = [ pkgs.zlib.dev ];
+    tidypopgen = [ pkgs.zlib ];
     tiff = [ pkgs.libtiff ];
     tikzDevice = with pkgs; [
       which
@@ -1631,17 +1631,17 @@ let
       tk
     ];
     topicmodels = [ pkgs.gsl ];
-    transmogR = [ pkgs.zlib.dev ];
+    transmogR = [ pkgs.zlib ];
     udunits2 = with pkgs; [
       udunits
       expat
     ];
-    ulid = [ pkgs.zlib.dev ];
+    ulid = [ pkgs.zlib ];
     unigd =
       with pkgs;
       [
-        cairo.dev
-        libpng.dev
+        cairo
+        libpng
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [
         expat
@@ -1659,7 +1659,7 @@ let
       zstd
     ];
     vapour = [ pkgs.proj ];
-    vcfR = with pkgs; [ zlib.dev ];
+    vcfR = with pkgs; [ zlib ];
     vcfppR = with pkgs; [
       bzip2
       curl
@@ -1669,7 +1669,7 @@ let
     ];
     vdiffr = [ pkgs.libpng ];
     webp = [ pkgs.libwebp ];
-    writexl = with pkgs; [ zlib.dev ];
+    writexl = with pkgs; [ zlib ];
     xdvir = [ pkgs.freetype ];
     xml2 = [ pkgs.libxml2 ];
     xslt =
@@ -1680,7 +1680,7 @@ let
       ]
       ++ lib.optionals stdenv.hostPlatform.isDarwin [ xz ];
     yyjsonr = [ pkgs.zlib ];
-    zlib = [ pkgs.zlib.dev ];
+    zlib = [ pkgs.zlib ];
     # keep-sorted end
   };
 
@@ -2069,8 +2069,8 @@ let
 
     ROracle = old.ROracle.overrideAttrs (attrs: {
       configureFlags = [
-        "--with-oci-lib=${pkgs.oracle-instantclient.lib}/lib"
-        "--with-oci-inc=${pkgs.oracle-instantclient.dev}/include"
+        "--with-oci-lib=${lib.getLib pkgs.oracle-instantclient}/lib"
+        "--with-oci-inc=${lib.getDev pkgs.oracle-instantclient}/include"
       ];
     });
 
@@ -2088,8 +2088,8 @@ let
 
     RVowpalWabbit = old.RVowpalWabbit.overrideAttrs (attrs: {
       configureFlags = [
-        "--with-boost=${pkgs.boost.dev}"
-        "--with-boost-libdir=${pkgs.boost.out}/lib"
+        "--with-boost=${lib.getDev pkgs.boost}"
+        "--with-boost-libdir=${lib.getLib pkgs.boost}/lib"
       ];
     });
 
@@ -2130,7 +2130,7 @@ let
       let
         hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
           cmakeFlags = attrs.cmakeFlags ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
-          buildInputs = attrs.buildInputs ++ [ pkgs.curl.dev ];
+          buildInputs = attrs.buildInputs ++ [ pkgs.curl ];
           postInstall = attrs.postInstall or "" + ''
             cp src/libhdf5.settings $dev/lib
           '';
@@ -2138,7 +2138,7 @@ let
       in
       old.Rhdf5lib.overrideAttrs (attrs: {
         propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
-          hdf5.dev
+          hdf5
           pkgs.libaec
         ];
         patches = [ ./patches/Rhdf5lib.patch ];
@@ -2688,7 +2688,7 @@ let
         patchShebangs configure
       '';
       env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include -I${pkgs.cyrus_sasl.dev}/include -I${pkgs.zlib.dev}/include";
+        PKGCONFIG_CFLAGS = "-I${lib.getDev pkgs.openssl}/include -I${lib.getDev pkgs.cyrus_sasl}/include -I${lib.getDev pkgs.zlib}/include";
         PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -L${pkgs.cyrus_sasl.out}/lib -L${pkgs.zlib.out}/lib -lssl -lcrypto -lsasl2 -lz";
       };
     });
@@ -2753,7 +2753,7 @@ let
 
     openssl = old.openssl.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
+        PKGCONFIG_CFLAGS = "-I${lib.getDev pkgs.openssl}/include";
         PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
       };
     });
@@ -3160,7 +3160,7 @@ let
 
     websocket = old.websocket.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
+        PKGCONFIG_CFLAGS = "-I${lib.getDev pkgs.openssl}/include";
         PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
       };
     });
