From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/47] rPackages: fix strictDeps build for several packages (part 6)
Date: Tue, 07 Jul 2026 15:56:19 +0000
Message-ID: <539315.patch.97b1439fc98c@nixpkgs.nixlore.dev>
In-Reply-To: <539315@nixpkgs.nixlore.dev>
References: <539315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539315/commits/97b1439fc98c2fd350452fc7172f78c890b8d37b
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 175 ++++++++++++-------------
 1 file changed, 84 insertions(+), 91 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 734b01531fef..202a3752672a 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -419,10 +419,13 @@ let
     BayesXsrc = [ pkgs.gsl ]; # for gsl-config
     BigDataStatMeth = [ pkgs.pkg-config ];
     BiocCheck = [ pkgs.which ];
+    CBN2Path = [ pkgs.gsl ]; # for gsl-config
+    CLVTools = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     Cairo = [ pkgs.pkg-config ];
     Cardinal = [ pkgs.which ];
     ChemmineOB = [ pkgs.pkg-config ];
     CytoML = [ pkgs.libxml2 ]; # for xml2-config
+    DirichletMultinomial = [ pkgs.gsl ]; # for gsl-config
     GLAD = [ pkgs.gsl ]; # for gsl-config
     GPBayes = [ pkgs.gsl ]; # for gsl-config
     HilbertVisGUI = with pkgs; [
@@ -430,6 +433,7 @@ let
       which
     ];
     KSgeneral = with pkgs; [ pkg-config ];
+    LCMCR = [ pkgs.gsl ]; # for gsl-config
     ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
     PEPBVS = [ pkgs.gsl ]; # for gsl-config
     PICS = [ pkgs.gsl ];
@@ -440,6 +444,7 @@ let
     RDieHarder = [ pkgs.gsl ]; # for gsl-config
     RGtk2 = [ pkgs.pkg-config ];
     RJMCMCNucleosomes = [ pkgs.gsl ]; # for gsl-config
+    RMariaDB = [ pkgs.libmysqlclient ]; # for mysql_config
     RMySQL = [ pkgs.libmysqlclient ]; # for mysql_config
     RNetCDF = [ pkgs.pkg-config ];
     RPesto = with pkgs; [
@@ -448,6 +453,7 @@ let
     ];
     RPostgreSQL = with pkgs; [ libpq.pg_config ];
     RProtoBuf = [ pkgs.pkg-config ];
+    RQuantLib = [ pkgs.quantlib ]; # for quantlib-config
     RationalMatrix = [ pkgs.pkg-config ];
     RcppCWB = with pkgs; [
       pkg-config
@@ -455,7 +461,7 @@ let
     ];
     RcppDPR = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     RcppGSL = [ pkgs.gsl ]; # for gsl-config
-    RcppMeCab = [ pkgs.pkg-config ];
+    RcppMeCab = [ pkgs.mecab ]; # for mecab-config
     RcppPlanc = with pkgs; [
       which
       cmake
@@ -479,7 +485,10 @@ let
     ];
     Rigraphlib = [ pkgs.cmake ];
     Rlibeemd = [ pkgs.gsl ]; # for gsl-config
+    RmecabKo = [ pkgs.mecab ]; # for mecab-config
     Rmpi = [ pkgs.prrte ];
+    RoBMA = [ pkgs.pkg-config ];
+    RoBSA = [ pkgs.pkg-config ];
     Rpoppler = [ pkgs.pkg-config ];
     Rsubbotools = [ pkgs.gsl ]; # for gsl-config
     Rsymphony = [ pkgs.pkg-config ];
@@ -515,6 +524,7 @@ let
     ];
     animation = [ pkgs.which ];
     apcf = [ pkgs.geos ]; # for geos-config
+    apsimx = [ pkgs.which ];
     arcgisgeocode = with pkgs; [
       cargo
       rustc
@@ -551,6 +561,10 @@ let
       cargo
       rustc
     ];
+    b64 = with pkgs; [
+      cargo
+      rustc
+    ];
     bigGP = [ pkgs.mpi ];
     bigrquerystorage = with pkgs; [
       grpc
@@ -561,6 +575,7 @@ let
     blosc = [ pkgs.pkg-config ];
     cairoDevice = [ pkgs.pkg-config ];
     cartogramR = [ pkgs.pkg-config ];
+    catSurv = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     caugi = with pkgs; [
       cargo
       rustc
@@ -578,6 +593,7 @@ let
     clarabel = [ pkgs.cargo ];
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.pkg-config ];
+    coga = [ pkgs.gsl ]; # for gsl-config
     cpp11bigwig = [ pkgs.curl ]; # for curl-config
     crc32c = [
       pkgs.which
@@ -598,7 +614,12 @@ let
     diversitree = [ pkgs.gsl ]; # for gsl-config
     dynr = [ pkgs.gsl ]; # for gsl-config
     eaf = [ pkgs.gsl ]; # for gsl-config
+    enderecobr = with pkgs; [
+      cargo
+      rustc
+    ];
     exactextractr = [ pkgs.geos ]; # for geos-config
+    excursions = [ pkgs.gsl ]; # for gsl-config
     fRLR = [ pkgs.gsl ]; # for gsl-config
     fangs = with pkgs; [
       cargo
@@ -619,6 +640,7 @@ let
       cargo
       rustc
     ];
+    flan = [ pkgs.gsl ]; # for gsl-config
     flint = [ pkgs.pkg-config ];
     flowPeaks = [ pkgs.gsl ]; # for gsl-config
     frailtyMMpen = [ pkgs.gsl ]; # for gsl-config
@@ -630,11 +652,22 @@ let
       cargo
       rustc
     ];
-    gdalcubes = [ pkgs.pkg-config ];
-    gdalraster = [ pkgs.pkg-config ];
+    gdalcubes = with pkgs; [
+      pkg-config
+      gdal # for gdal-config
+      netcdf # for nc-config
+    ];
+    gdalraster = with pkgs; [
+      pkg-config
+      gdal # for gdal-config
+    ];
     gdtools = [ pkgs.pkg-config ];
     gert = [ pkgs.pkg-config ];
     gglinedensity = [ pkgs.cargo ];
+    gifski = with pkgs; [
+      cargo
+      rustc
+    ];
     git2r = [ pkgs.pkg-config ];
     glpkAPI = with pkgs; [
       gmp
@@ -668,6 +701,7 @@ let
       pkg-config
       which
     ];
+    island = [ pkgs.gsl ]; # for gsl-config
     jSDM = [ pkgs.gsl ]; # for gsl-config
     jack = [ pkgs.pkg-config ];
     kza = [ pkgs.pkg-config ];
@@ -675,6 +709,7 @@ let
       cmake
       pkg-config
     ];
+    lnmixsurv = [ pkgs.gsl ]; # for gsl-config
     lpsymphony = with pkgs; [
       pkg-config
       gfortran
@@ -685,6 +720,8 @@ let
       geos # for geos-config
     ];
     magick = [ pkgs.pkg-config ];
+    markets = [ pkgs.gsl ]; # for gsl-config
+    mashr = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     mcrPioda = [ pkgs.gsl ]; # for gsl-config
     mixlink = [ pkgs.gsl ]; # for gsl-config
     mixture = [ pkgs.gsl ]; # for gsl-config
@@ -700,6 +737,10 @@ let
     nloptr = [ pkgs.pkg-config ];
     odbc = [ pkgs.pkg-config ];
     opencv = [ pkgs.pkg-config ];
+    orbweaver = with pkgs; [
+      cargo
+      rustc
+    ];
     otelsdk = with pkgs; [
       cmake
       which
@@ -713,6 +754,7 @@ let
     pbdZMQ = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.which ];
     pcaL1 = [ pkgs.pkg-config ];
     pdftools = [ pkgs.pkg-config ];
+    pexm = [ pkgs.jags ];
     phytools = [ pkgs.which ];
     png = [ pkgs.libpng ]; # for libpng-config
     protolite = [ pkgs.protobuf ];
@@ -758,6 +800,10 @@ let
       rustc
     ];
     rsbml = [ pkgs.pkg-config ];
+    rsgeo = with pkgs; [
+      cargo
+      rustc
+    ];
     rshift = with pkgs; [
       cargo
       rustc
@@ -767,6 +813,10 @@ let
       cmake
       pkg-config
     ];
+    rtiktoken = with pkgs; [
+      cargo
+      rustc
+    ];
     rtracklayer = [ pkgs.pkg-config ];
     runjags = [ pkgs.pkg-config ];
     rzmq = [ pkgs.pkg-config ];
@@ -775,6 +825,7 @@ let
       cargo
       rustc
     ];
+    sbrl = [ pkgs.gsl ]; # for gsl-config
     scorematchingad = [ pkgs.cmake ];
     sf = with pkgs; [
       pkg-config
@@ -782,6 +833,7 @@ let
       geos # for geos-config
     ];
     showtext = [ pkgs.pkg-config ];
+    shrinkTVP = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     smam = [ pkgs.gsl ]; # for gsl-config
     smcryptoR = with pkgs; [
       cargo
@@ -795,6 +847,7 @@ let
     sodium = [ pkgs.pkg-config ];
     spate = [ pkgs.pkg-config ];
     sphereTessellation = [ pkgs.pkg-config ];
+    stpphawkes = [ pkgs.gsl ]; # for gsl-config via RcppGSL
     string2path = [ pkgs.cargo ];
     stringi = [ pkgs.pkg-config ];
     survSNP = [ pkgs.gsl ]; # for gsl-config
@@ -813,6 +866,7 @@ let
     ];
     tesseract = [ pkgs.pkg-config ];
     textshaping = [ pkgs.pkg-config ];
+    tfevents = [ pkgs.protobuf ];
     tinyimg = with pkgs; [
       cargo
       rustc
@@ -825,10 +879,6 @@ let
       cargo
       rustc
     ];
-    udunits2 = with pkgs; [
-      udunits
-      expat
-    ];
     unigd = [ pkgs.pkg-config ];
     unix = [ pkgs.pkg-config ];
     unsum = with pkgs; [
@@ -839,13 +889,6 @@ let
       pkg-config
       gdal # for gdal-config
     ];
-    vcfppR = [
-      pkgs.curl.dev
-      pkgs.bzip2
-      pkgs.zlib.dev
-      pkgs.xz
-    ];
-    vdiffr = [ pkgs.libpng.dev ];
     watcher = with pkgs; [
       cmake
       which
@@ -859,13 +902,20 @@ let
       cargo
       rustc
     ];
-    xdvir = [ pkgs.freetype.dev ];
-    xml2 = [ pkgs.libxml2.dev ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
+    xml2 = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
     xslt = [ pkgs.pkg-config ];
+    yaml12 = with pkgs; [
+      cargo
+      rustc
+    ];
     ymd = with pkgs; [
       cargo
       rustc
     ];
+    zoomerjoin = with pkgs; [
+      cargo
+      rustc
+    ];
     # keep-sorted end
   };
 
@@ -887,8 +937,6 @@ let
     BayesVarSel = [ pkgs.gsl ];
     BigDataStatMeth = [ pkgs.zlib ];
     BitSeq = [ pkgs.zlib ];
-    CBN2Path = [ pkgs.gsl ];
-    CLVTools = [ pkgs.gsl ];
     CNEr = with pkgs; [ zlib ];
     Cairo = [ pkgs.cairo ];
     CellBarcode = [ pkgs.zlib ];
@@ -908,7 +956,6 @@ let
       xz
       bzip2
     ];
-    DirichletMultinomial = with pkgs; [ gsl ];
     DropletUtils = [ pkgs.zlib.dev ];
     EHRmuse = [ pkgs.gsl.dev ];
     FLAMES = with pkgs; [
@@ -936,7 +983,6 @@ let
     JMcmprsk = [ pkgs.gsl ];
     KFKSDS = [ pkgs.gsl ];
     KSgeneral = [ pkgs.fftw.dev ];
-    LCMCR = [ pkgs.gsl ];
     LOMAR = [ pkgs.gmp ];
     Libra = [ pkgs.gsl ];
     MAGEE = with pkgs; [
@@ -973,7 +1019,6 @@ let
     RGtk2 = [ pkgs.gtk2 ];
     RITCH = [ pkgs.zlib.dev ];
     RKHSMetaMod = [ pkgs.gsl ];
-    RMariaDB = [ pkgs.libmysqlclient.dev ];
     RMark = [ pkgs.which ];
     RNetCDF = with pkgs; [
       netcdf
@@ -989,8 +1034,8 @@ let
     ];
     RPushbullet = [ pkgs.which ];
     RQuantLib = with pkgs; [
-      quantlib.dev
-      boost.dev
+      boost
+      quantlib
     ];
     RSclient = [ pkgs.openssl ];
     RVowpalWabbit = with pkgs; [
@@ -1009,7 +1054,6 @@ let
       pcre2
       glib
     ];
-    RcppMeCab = [ pkgs.mecab ];
     RcppPlanc = with pkgs; [
       hwloc
       hdf5.dev
@@ -1032,7 +1076,6 @@ let
       zlib
     ];
     Rlibeemd = [ pkgs.gsl ];
-    RmecabKo = [ pkgs.mecab ];
     Rmmquant = [ pkgs.zlib.dev ];
     Rmpfr = with pkgs; [
       gmp
@@ -1109,7 +1152,6 @@ let
     ];
     affyPLM = [ pkgs.zlib ];
     affyio = [ pkgs.zlib ];
-    apsimx = [ pkgs.which ];
     arcgisplaces = [ pkgs.openssl ];
     archive = [ pkgs.libarchive ];
     arrangements = with pkgs; [ gmp.dev ];
@@ -1152,7 +1194,6 @@ let
     cit = [ pkgs.gsl ];
     cld3 = [ pkgs.protobuf ];
     clustermq = [ pkgs.zeromq ];
-    coga = [ pkgs.gsl.dev ];
     cpp11bigwig = [ pkgs.zlib ];
     cpp11qpdf = with pkgs; [
       libjpeg
@@ -1186,7 +1227,6 @@ let
       bzip2.dev
       zlib.dev
     ];
-    excursions = [ pkgs.gsl ];
     fastpng = [ pkgs.zlib ];
     fftw = [ pkgs.fftw ];
     fftwtools = [ pkgs.fftw ];
@@ -1203,16 +1243,10 @@ let
     gamstransfer = [ pkgs.zlib ];
     gaston = with pkgs; [ zlib.dev ];
     gdalcubes = with pkgs; [
-      proj.dev
-      gdal
-      sqlite.dev
-      netcdf
-    ];
-    gdalraster = with pkgs; [
-      gdal
       proj.dev
       sqlite.dev
     ];
+    gdalraster = [ pkgs.proj ];
     gdtools =
       with pkgs;
       [
@@ -1278,7 +1312,6 @@ let
       xz.dev
       zlib.dev
     ];
-    island = [ pkgs.gsl.dev ];
     jack = with pkgs; [
       gmp.dev
       mpfr.dev
@@ -1308,7 +1341,6 @@ let
       zstd
       icu
     ];
-    lnmixsurv = [ pkgs.gsl.dev ];
     lpsymphony = with pkgs; [
       symphony
       cgl
@@ -1324,7 +1356,6 @@ let
     magick = [ pkgs.imagemagick ];
     mappoly = [ pkgs.zlib.dev ];
     markets = [ pkgs.gsl ];
-    mashr = [ pkgs.gsl ];
     matchingMarkets = [ pkgs.zlib.dev ];
     methylKit = with pkgs; [
       zlib.dev
@@ -1364,7 +1395,6 @@ let
     pbdZMQ = [ pkgs.zeromq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.darwin.binutils ];
     pcaL1 = [ pkgs.clp ];
     pdftools = [ pkgs.poppler ];
-    pexm = [ pkgs.jags ];
     pgenlibr = [ pkgs.zlib.dev ];
     pliman = with pkgs; [
       fftw.dev
@@ -1491,10 +1521,7 @@ let
       openssl.dev
     ];
     saeMSPE = [ pkgs.gsl.dev ];
-    sbrl = with pkgs; [
-      gsl
-      gmp.dev
-    ];
+    sbrl = [ pkgs.gmp ];
     scModels = [ pkgs.mpfr.dev ];
     scPipe = with pkgs; [
       bzip2.dev
@@ -1528,7 +1555,6 @@ let
       libpng
       freetype
     ];
-    shrinkTVP = [ pkgs.gsl ];
     simplexreg = [ pkgs.gsl ];
     snpStats = [ pkgs.zlib ];
     sodium = [ pkgs.libsodium ];
@@ -1543,7 +1569,6 @@ let
     ];
     spp = with pkgs; [ zlib.dev ];
     ssh = with pkgs; [ libssh ];
-    stpphawkes = [ pkgs.gsl ];
     strawr = [ pkgs.curl ];
     stringi = [ pkgs.icu74 ];
     stsm = [ pkgs.gsl ];
@@ -1603,6 +1628,10 @@ let
     ];
     topicmodels = [ pkgs.gsl ];
     transmogR = [ pkgs.zlib.dev ];
+    udunits2 = with pkgs; [
+      udunits
+      expat
+    ];
     ulid = [ pkgs.zlib.dev ];
     unigd =
       with pkgs;
@@ -1626,8 +1655,18 @@ let
     ];
     vapour = [ pkgs.proj ];
     vcfR = with pkgs; [ zlib.dev ];
+    vcfppR = with pkgs; [
+      bzip2
+      curl
+      libdeflate
+      xz
+      zlib
+    ];
+    vdiffr = [ pkgs.libpng ];
     webp = [ pkgs.libwebp ];
     writexl = with pkgs; [ zlib.dev ];
+    xdvir = [ pkgs.freetype ];
+    xml2 = [ pkgs.libxml2 ];
     xslt =
       with pkgs;
       [
@@ -2321,13 +2360,6 @@ let
     });
 
     b64 = old.b64.overrideAttrs (attrs: {
-      nativeBuildInputs =
-        with pkgs;
-        [
-          cargo
-          rustc
-        ]
-        ++ attrs.nativeBuildInputs;
       postPatch = "patchShebangs configure";
     });
 
@@ -2397,10 +2429,6 @@ let
 
     enderecobr = old.enderecobr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
     });
 
     exifr = old.exifr.overrideAttrs (attrs: {
@@ -2477,22 +2505,6 @@ let
       };
     });
 
-    gifski = old.gifski.overrideAttrs (attrs: {
-      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
-        src = attrs.src;
-        sourceRoot = "gifski/src/myrustlib";
-        hash = "sha256-yz6M3qDQPfT0HJHyK2wgzgl5sBh7EmdJ5zW8SJkk+wY=";
-      };
-
-      cargoRoot = "src/myrustlib";
-
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.rustPlatform.cargoSetupHook
-        pkgs.cargo
-        pkgs.rustc
-      ];
-    });
-
     gmailr = old.gmailr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
@@ -2749,10 +2761,6 @@ let
 
     orbweaver = old.orbweaver.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
     });
 
     otelsdk = old.otelsdk.overrideAttrs (attrs: {
@@ -2944,7 +2952,6 @@ let
     });
 
     rsgeo = old.rsgeo.overrideAttrs (attrs: {
-      nativeBuildInputs = [ pkgs.cargo ] ++ attrs.nativeBuildInputs;
       postPatch = "patchShebangs configure";
     });
 
@@ -2960,10 +2967,6 @@ let
 
     rtiktoken = old.rtiktoken.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
     });
 
     rvisidata = old.rvisidata.overrideAttrs (attrs: {
@@ -3144,7 +3147,6 @@ let
 
     xml2 = old.xml2.overrideAttrs (attrs: {
       preConfigure = ''
-        export LIBXML_INCDIR=${pkgs.libxml2.dev}/include/libxml2
         patchShebangs configure
       '';
     });
@@ -3157,10 +3159,6 @@ let
 
     yaml12 = old.yaml12.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
     });
 
     ymd = old.ymd.overrideAttrs (attrs: {
@@ -3168,11 +3166,6 @@ let
     });
 
     zoomerjoin = old.zoomerjoin.overrideAttrs (attrs: {
-      nativeBuildInputs = [
-        pkgs.cargo
-        pkgs.rustc
-      ]
-      ++ attrs.nativeBuildInputs;
       postPatch = "patchShebangs configure";
     });
     # keep-sorted end
