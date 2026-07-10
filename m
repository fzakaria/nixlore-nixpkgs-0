From: "TomaSajt" <62384384+TomaSajt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rPackages: apply keep-sorted directives
Date: Fri, 10 Jul 2026 15:27:09 +0000
Message-ID: <540404.patch.48b4babeb083@nixpkgs.nixlore.dev>
In-Reply-To: <540404@nixpkgs.nixlore.dev>
References: <540404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/540404/commits/48b4babeb083762feebc833bc4308d13b67cd5f4
X-GitHub-Login: TomaSajt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/r-modules/default.nix | 3813 ++++++++++++------------
 1 file changed, 1906 insertions(+), 1907 deletions(-)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index 71c9efea8eb9..cd2be5fac511 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -383,73 +383,39 @@ let
 
   packagesWithMaintainers = with lib.maintainers; {
     # keep-sorted start block=yes
-    data_table = [ jbedo ];
     BiocManager = [ jbedo ];
+    RQuantLib = [ kupac ];
+    StructuralVariantAnnotation = [ jbedo ];
+    XLConnect = [ b-rodrigues ];
+    data_table = [ jbedo ];
     ggplot2 = [ jbedo ];
     iscream = [ jamespeapen ];
     svaNUMT = [ jbedo ];
     svaRetro = [ jbedo ];
-    StructuralVariantAnnotation = [ jbedo ];
-    RQuantLib = [ kupac ];
-    XLConnect = [ b-rodrigues ];
     # keep-sorted end
   };
 
   packagesWithRDepends = {
     # keep-sorted start block=yes
-    bayesdfa = [ self.rstantools ];
-    spectralGraphTopology = [ self.CVXR ];
     FactoMineR = [ self.car ];
+    TriDimRegression = [ self.rstantools ];
+    bayesdfa = [ self.rstantools ];
+    bbmix = [ self.rstantools ];
+    disbayes = [ self.rstantools ];
+    gastempt = [ self.rstantools ];
+    interactiveDisplay = [ self.BiocManager ];
     pander = [ self.codetools ];
     pliman = [ self.EBImage ];
     rmsb = [ self.rstantools ];
-    gastempt = [ self.rstantools ];
-    interactiveDisplay = [ self.BiocManager ];
-    disbayes = [ self.rstantools ];
+    spectralGraphTopology = [ self.CVXR ];
     survextrap = [ self.rstantools ];
     tipsae = [ self.rstantools ];
-    TriDimRegression = [ self.rstantools ];
-    bbmix = [ self.rstantools ];
     # keep-sorted end
   };
 
   packagesWithNativeBuildInputs = {
     # keep-sorted start block=yes
-    adimpro = [ pkgs.imagemagick ];
-    animation = [ pkgs.which ];
     Apollonius = [ pkgs.pkg-config ];
-    arrow =
-      with pkgs;
-      [
-        pkg-config
-        cmake
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ intltool ];
-    alcyon = with pkgs; [
-      cmake
-      which
-    ];
-    astgrepr = with pkgs; [
-      cargo
-      rustc
-    ];
-    b32 = with pkgs; [
-      cargo
-      rustc
-    ];
-    RPesto = with pkgs; [
-      cargo
-      rustc
-    ];
-    fru = with pkgs; [
-      cargo
-      rustc
-    ];
-    fastgeojson = with pkgs; [
-      cargo
-      rustc
-    ];
-    audio = [ pkgs.portaudio ];
     BayesChange = [ pkgs.gsl ];
     BayesSAE = [ pkgs.gsl ];
     BayesVarSel = [ pkgs.gsl ];
@@ -458,487 +424,610 @@ let
       ncurses
       gsl
     ];
-    bioacoustics = [ pkgs.cmake ];
-    bigGP = [ pkgs.mpi ];
-    bigrquerystorage = with pkgs; [
-      grpc
-      protobuf
-      which
-    ];
-    bio3d = [ pkgs.zlib ];
     BigDataStatMeth = [ pkgs.pkg-config ];
     BiocCheck = [ pkgs.which ];
     Biostrings = [ pkgs.zlib ];
-    blosc = [ pkgs.pkg-config ];
-    CellBarcode = [ pkgs.zlib ];
-    cld3 = [ pkgs.protobuf ];
-    cpp11qpdf = with pkgs; [
-      zlib.dev
-      libjpeg
-    ];
-    bnpmr = [ pkgs.gsl ];
-    caviarpd = with pkgs; [
-      cargo
-      rustc
-    ];
-    cairoDevice = [ pkgs.pkg-config ];
+    BitSeq = [ pkgs.zlib.dev ];
     Cairo = [ pkgs.pkg-config ];
     Cardinal = [ pkgs.which ];
-    chebpol = [ pkgs.pkg-config ];
+    CellBarcode = [ pkgs.zlib ];
     ChemmineOB = [ pkgs.pkg-config ];
-    ciflyr = with pkgs; [
-      cargo
-      rustc
-    ];
-    interpolation = [ pkgs.pkg-config ];
-    image_textlinedetector = [ pkgs.pkg-config ];
-    clarabel = [ pkgs.cargo ];
     CytoML = [ pkgs.libxml2.dev ];
-    data_table =
-      with pkgs;
-      [
-        pkg-config
-        zlib.dev
-      ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
-    datefixR = with pkgs; [
-      cargo
-      rustc
-    ];
-    devEMF = with pkgs; [ libxft.dev ];
     DEploid = [ pkgs.zlib.dev ];
     DEploid_utils = [ pkgs.zlib.dev ];
-    diversitree = with pkgs; [
-      gsl
-      fftw
+    DiffBind = with pkgs; [
+      zlib.dev
+      xz.dev
+      bzip2.dev
     ];
-    exactextractr = [ pkgs.geos ];
     EMCluster = [ pkgs.lapack ];
-    fangs = with pkgs; [
-      cargo
-      rustc
-    ];
-    fastpng = [ pkgs.zlib.dev ];
-    fcl = with pkgs; [
-      cargo
-      rustc
+    Formula = [ pkgs.gmp ];
+    GLAD = [ pkgs.gsl ];
+    GPBayes = [ pkgs.gsl ];
+    GeneralizedWendland = [ pkgs.gsl ];
+    HiCParser = [ pkgs.zlib ];
+    HiCseg = [ pkgs.gsl ];
+    HilbertVisGUI = with pkgs; [
+      pkg-config
+      which
     ];
-    waysign = with pkgs; [
-      cargo
-      rustc
+    JavaGD = [ pkgs.jdk ];
+    KFKSDS = [ pkgs.gsl ];
+    KSgeneral = with pkgs; [ pkg-config ];
+    LOMAR = [ pkgs.gmp.dev ];
+    Libra = [ pkgs.gsl ];
+    MAGEE = [
+      pkgs.zlib.dev
+      pkgs.bzip2.dev
     ];
-    fftw = [ pkgs.pkg-config ];
-    fftwtools = with pkgs; [
-      fftw.dev
-      pkg-config
+    ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
+    NanoMethViz = [ pkgs.zlib.dev ];
+    PEPBVS = [ pkgs.gsl ];
+    PICS = [ pkgs.gsl ];
+    PKI = [ pkgs.openssl.dev ];
+    QF = [ pkgs.gsl ];
+    R2SWF = [ pkgs.pkg-config ];
+    RAppArmor = [ pkgs.libapparmor ];
+    RDieHarder = [ pkgs.gsl ];
+    RGtk2 = [ pkgs.pkg-config ];
+    RJMCMCNucleosomes = [ pkgs.gsl ];
+    RMySQL = with pkgs; [
+      zlib
+      libmysqlclient
+      openssl.dev
     ];
-    flint = with pkgs; [
-      pkg-config
-      gmp.dev
-      mpfr.dev
-      flint
+    RNetCDF = with pkgs; [
+      netcdf
+      udunits
     ];
-    fingerPro = [ pkgs.gsl ];
-    Formula = [ pkgs.gmp ];
-    frailtyMMpen = [ pkgs.gsl ];
-    gadjid = with pkgs; [
+    RODBC = [ pkgs.libiodbc ];
+    RPesto = with pkgs; [
       cargo
       rustc
     ];
-    gamstransfer = [ pkgs.zlib ];
-    gdalraster = [ pkgs.pkg-config ];
-    gdtools = [ pkgs.pkg-config ];
-    GeneralizedWendland = [ pkgs.gsl ];
-    ggiraph = [ pkgs.libpng.dev ];
-    git2r = with pkgs; [
+    RPostgreSQL = with pkgs; [ libpq.pg_config ];
+    RProtoBuf = [ pkgs.pkg-config ];
+    RSclient = [ pkgs.openssl.dev ];
+    RVowpalWabbit = with pkgs; [
       zlib.dev
-      openssl.dev
-      libssh2.dev
-      libgit2
+      boost
+    ];
+    RationalMatrix = [
+      pkgs.pkg-config
+      pkgs.gmp.dev
+    ];
+    Rbwa = [ pkgs.zlib.dev ];
+    RcppCNPy = [ pkgs.zlib.dev ];
+    RcppCWB = [
+      pkgs.pkg-config
+      pkgs.pcre2
+    ];
+    RcppDPR = [ pkgs.gsl ];
+    RcppGSL = [ pkgs.gsl ];
+    RcppMeCab = [ pkgs.pkg-config ];
+    RcppPlanc = with pkgs; [
+      which
+      cmake
       pkg-config
     ];
-    GLAD = [ pkgs.gsl ];
-    glpkAPI = with pkgs; [
-      gmp
-      glpk
+    RcppZiggurat = [ pkgs.gsl ];
+    Rglpk = [ pkgs.glpk ];
+    Rhdf5lib = with pkgs; [
+      cmake
     ];
-    gmp = [ pkgs.gmp.dev ];
-    GPBayes = [ pkgs.gsl ];
-    graphscan = [ pkgs.gsl ];
-    gsl = [ pkgs.gsl ];
-    gslnls = [ pkgs.gsl ];
-    gert = [ pkgs.libgit2 ];
-    h3o = with pkgs; [
-      cargo
-      rustc
+    Rhisat2 = [
+      pkgs.which
+      pkgs.hostname
     ];
-    harbinger = [ pkgs.glibcLocales ];
-    haven = with pkgs; [ zlib.dev ];
-    hellorust = [ pkgs.cargo ];
-    hgwrr = [ pkgs.gsl ];
-    h5vc = with pkgs; [
+    Rhpc = with pkgs; [
+      zlib
+      bzip2.dev
+      icu
+      xz.dev
+      mpi
+      pcre.dev
+    ];
+    Rhtslib = with pkgs; [
       zlib.dev
+      automake
+      autoconf
       bzip2.dev
       xz.dev
+      curl.dev
     ];
-    HiCParser = [ pkgs.zlib ];
-    yyjsonr = with pkgs; [ zlib.dev ];
-    highs = [
-      pkgs.which
-      pkgs.cmake
+    Rigraphlib = [ pkgs.cmake ];
+    Rlibeemd = [ pkgs.gsl ];
+    Rmpfr = with pkgs; [
+      gmp
+      mpfr.dev
     ];
-    crc32c = [
-      pkgs.which
-      pkgs.cmake
+    Rmpi = with pkgs; [
+      mpi.dev
+      prrte.dev
     ];
-    cpp11bigwig = with pkgs; [
+    Rpoppler = [ pkgs.pkg-config ];
+    Rsamtools = with pkgs; [
       zlib.dev
       curl.dev
+      bzip2
+      xz
     ];
-    rbedrock = [
-      pkgs.zlib.dev
-      pkgs.which
-      pkgs.cmake
-    ];
-    Rigraphlib = [ pkgs.cmake ];
-    HiCseg = [ pkgs.gsl ];
-    hypergeo2 = with pkgs; [
-      gmp.dev
-      mpfr.dev
-      pkg-config
+    Rserve = [ pkgs.openssl ];
+    Rssa = [ pkgs.fftw.dev ];
+    Rsubbotools = [ pkgs.gsl ];
+    Rsubread = [ pkgs.zlib.dev ];
+    Rsymphony = [ pkgs.pkg-config ];
+    SAVE = with pkgs; [
+      zlib
+      bzip2
+      icu
+      xz
+      pcre
     ];
-    imager = [ pkgs.libx11.dev ];
-    imbibe = [ pkgs.zlib.dev ];
-    image_CannyEdges = with pkgs; [
-      fftw.dev
-      libpng.dev
+    SQLFormatteR = with pkgs; [
+      cargo
+      rustc
     ];
-    iBMQ = [ pkgs.gsl ];
-    iscream = with pkgs; [
+    SemiCompRisks = [ pkgs.gsl ];
+    ShortRead = [ pkgs.zlib.dev ];
+    SimInf = [ pkgs.gsl ];
+    SuperGauss = [ pkgs.pkg-config ];
+    SymTS = [ pkgs.gsl ];
+    TAQMNGR = [ pkgs.zlib.dev ];
+    TDA = [ pkgs.gmp ];
+    V8 = [ pkgs.pkg-config ];
+    VBLPCM = [ pkgs.gsl ];
+    XBRL = with pkgs; [
+      zlib
+      libxml2.dev
+    ];
+    XML = with pkgs; [
       pkg-config
+      libxml2 # for xml2-config
+    ];
+    abn = [ pkgs.gsl ];
+    adimpro = [ pkgs.imagemagick ];
+    affyPLM = [ pkgs.zlib.dev ];
+    affyio = [ pkgs.zlib.dev ];
+    alcyon = with pkgs; [
+      cmake
       which
     ];
-    jack = [ pkgs.pkg-config ];
-    JavaGD = [ pkgs.jdk ];
-    jpeg = [ pkgs.libjpeg.dev ];
-    jqr = [ pkgs.jq.dev ];
-    KFKSDS = [ pkgs.gsl ];
-    KSgeneral = with pkgs; [ pkg-config ];
-    kza = [ pkgs.pkg-config ];
-    leidenAlg = [ pkgs.gmp.dev ];
-    Libra = [ pkgs.gsl ];
-    libstable4u = [ pkgs.gsl ];
-    heck = with pkgs; [
+    animation = [ pkgs.which ];
+    apcf = with pkgs; [ geos ];
+    arcgisgeocode = with pkgs; [
       cargo
       rustc
     ];
-    libdeflate = [ pkgs.cmake ];
-    LOMAR = [ pkgs.gmp.dev ];
-    littler = [ pkgs.libdeflate ];
-    lpsymphony = with pkgs; [
-      pkg-config
-      gfortran
-      gettext
-    ];
-    sodium = [ pkgs.pkg-config ];
-    lwgeom = with pkgs; [
+    arcgisplaces = with pkgs; [
       pkg-config
-      geos # for geos-config
+      openssl.dev
+      cargo
+      rustc
     ];
-    otelsdk = with pkgs; [
-      cmake
-      which
-      curl.dev
+    arcgisutils = with pkgs; [
+      cargo
+      rustc
     ];
-    roxigraph = with pkgs; [
+    arcpbf = with pkgs; [
       cargo
       rustc
     ];
-    rsbml = [ pkgs.pkg-config ];
-    rvg = [ pkgs.libpng.dev ];
-    SuperGauss = [ pkgs.pkg-config ];
-    ravetools = [ pkgs.pkg-config ];
-    cartogramR = [ pkgs.pkg-config ];
-    MAGEE = [
-      pkgs.zlib.dev
-      pkgs.bzip2.dev
+    arrow =
+      with pkgs;
+      [
+        pkg-config
+        cmake
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ intltool ];
+    astgrepr = with pkgs; [
+      cargo
+      rustc
     ];
-    magick = [ pkgs.pkg-config ];
-    ModelMetrics = lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
-    mvabund = [ pkgs.gsl ];
-    mcrPioda = [ pkgs.gsl ];
-    mwaved = [ pkgs.pkg-config ];
-    mzR = with pkgs; [
-      zlib
-      netcdf
+    audio = [ pkgs.portaudio ];
+    awdb = with pkgs; [
+      cargo
+      rustc
     ];
-    nanonext = with pkgs; [
-      mbedtls
-      nng
+    b32 = with pkgs; [
+      cargo
+      rustc
     ];
-    ncdf4 = [ pkgs.netcdf ];
-    neojags = [ pkgs.jags ];
-    nloptr = [ pkgs.pkg-config ];
-    n1qn1 = [ pkgs.gfortran ];
-    odbc = [ pkgs.pkg-config ];
-    opencv = [ pkgs.pkg-config ];
-    pak = [ pkgs.curl.dev ];
-    pander = with pkgs; [
-      pandoc
+    bigGP = [ pkgs.mpi ];
+    bigrquerystorage = with pkgs; [
+      grpc
+      protobuf
       which
     ];
-    pbdMPI = [ pkgs.mpi ];
-    pbdPROF = [ pkgs.mpi ];
-    pbdZMQ = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.which ];
-    pcaL1 = [
-      pkgs.pkg-config
-      pkgs.clp
+    bio3d = [ pkgs.zlib ];
+    bioacoustics = [ pkgs.cmake ];
+    blosc = [ pkgs.pkg-config ];
+    bnpmr = [ pkgs.gsl ];
+    cairoDevice = [ pkgs.pkg-config ];
+    cartogramR = [ pkgs.pkg-config ];
+    caugi = with pkgs; [
+      cargo
+      rustc
     ];
-    pdftools = [ pkgs.pkg-config ];
-    PEPBVS = [ pkgs.gsl ];
-    phytools = [ pkgs.which ];
-    PKI = [ pkgs.openssl.dev ];
-    png = [ pkgs.libpng.dev ];
-    protolite = [ pkgs.protobuf ];
-    prqlr = with pkgs; [
+    caviarpd = with pkgs; [
       cargo
       rustc
     ];
-    R2SWF = [ pkgs.pkg-config ];
-    RAppArmor = [ pkgs.libapparmor ];
-    rapportools = [ pkgs.which ];
-    rapport = [ pkgs.which ];
-    rbm25 = with pkgs; [
+    chebpol = [ pkgs.pkg-config ];
+    ciflyr = with pkgs; [
       cargo
       rustc
     ];
-    rcdd = [ pkgs.gmp.dev ];
-    RcppCNPy = [ pkgs.zlib.dev ];
-    RcppDPR = [ pkgs.gsl ];
-    RcppGSL = [ pkgs.gsl ];
-    RcppZiggurat = [ pkgs.gsl ];
-    reprex = [ pkgs.which ];
-    resultant = with pkgs; [
-      gmp.dev
-      mpfr.dev
-      pkg-config
+    cit = [ pkgs.gsl ];
+    clarabel = [ pkgs.cargo ];
+    cld3 = [ pkgs.protobuf ];
+    clustermq = [ pkgs.pkg-config ];
+    cpp11bigwig = with pkgs; [
+      zlib.dev
+      curl.dev
     ];
-    rgdal = with pkgs; [
-      proj.dev
-      gdal
+    cpp11qpdf = with pkgs; [
+      zlib.dev
+      libjpeg
     ];
-    Rhisat2 = [
+    crc32c = [
       pkgs.which
-      pkgs.hostname
+      pkgs.cmake
     ];
-    gdalcubes = [ pkgs.pkg-config ];
-    rgeos = [ pkgs.geos ];
-    Rglpk = [ pkgs.glpk ];
-    RcppPlanc = with pkgs; [
-      which
-      cmake
-      pkg-config
+    data_table =
+      with pkgs;
+      [
+        pkg-config
+        zlib.dev
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin pkgs.llvmPackages.openmp;
+    datefixR = with pkgs; [
+      cargo
+      rustc
     ];
-    RGtk2 = [ pkgs.pkg-config ];
-    rhdf5 = [ pkgs.zlib ];
-    Rhdf5lib = with pkgs; [
-      cmake
+    devEMF = with pkgs; [ libxft.dev ];
+    diseq = [ pkgs.gsl ];
+    diversitree = with pkgs; [
+      gsl
+      fftw
     ];
-    Rhpc = with pkgs; [
-      zlib
-      bzip2.dev
-      icu
-      xz.dev
-      mpi
-      pcre.dev
+    dynr = [ pkgs.gsl ];
+    eaf = [ pkgs.gsl ];
+    exactextractr = [ pkgs.geos ];
+    fRLR = [ pkgs.gsl ];
+    fangs = with pkgs; [
+      cargo
+      rustc
     ];
-    Rhtslib = with pkgs; [
-      zlib.dev
-      automake
-      autoconf
-      bzip2.dev
-      xz.dev
-      curl.dev
+    fastgeojson = with pkgs; [
+      cargo
+      rustc
     ];
-    rjags = [ pkgs.jags ];
-    rJava = with pkgs; [
-      stripJavaArchivesHook
-      zlib
-      bzip2.dev
-      icu
-      xz.dev
-      zstd.dev
-      pcre.dev
-      jdk
-      libzip
-      libdeflate
-    ];
-    Rlibeemd = [ pkgs.gsl ];
-    rmatio = [
-      pkgs.zlib.dev
-      pkgs.pkg-config
-    ];
-    Rmpfr = with pkgs; [
-      gmp
-      mpfr.dev
+    fastpng = [ pkgs.zlib.dev ];
+    fcl = with pkgs; [
+      cargo
+      rustc
     ];
-    Rmpi = with pkgs; [
-      mpi.dev
-      prrte.dev
+    fftw = [ pkgs.pkg-config ];
+    fftwtools = with pkgs; [
+      fftw.dev
+      pkg-config
     ];
-    RMySQL = with pkgs; [
-      zlib
-      libmysqlclient
-      openssl.dev
+    fingerPro = [ pkgs.gsl ];
+    fio = with pkgs; [
+      cargo
+      rustc
     ];
-    RNetCDF = with pkgs; [
-      netcdf
-      udunits
+    flint = with pkgs; [
+      pkg-config
+      gmp.dev
+      mpfr.dev
+      flint
     ];
-    RODBC = [ pkgs.libiodbc ];
-    rpanel = [ pkgs.tclPackages.bwidget ];
-    Rpoppler = [ pkgs.pkg-config ];
-    RPostgreSQL = with pkgs; [ libpq.pg_config ];
-    RProtoBuf = [ pkgs.pkg-config ];
-    rsamplr = with pkgs; [
+    flowPeaks = [ pkgs.gsl ];
+    frailtyMMpen = [ pkgs.gsl ];
+    fru = with pkgs; [
       cargo
       rustc
     ];
-    RSclient = [ pkgs.openssl.dev ];
-    Rserve = [ pkgs.openssl ];
-    Rssa = [ pkgs.fftw.dev ];
-    rsvg = [ pkgs.pkg-config ];
-    runjags = [ pkgs.jags ];
-    tomledit = with pkgs; [
+    gadjid = with pkgs; [
       cargo
       rustc
     ];
-    xslt = [ pkgs.pkg-config ];
-    RVowpalWabbit = with pkgs; [
+    gamstransfer = [ pkgs.zlib ];
+    gdalcubes = [ pkgs.pkg-config ];
+    gdalraster = [ pkgs.pkg-config ];
+    gdtools = [ pkgs.pkg-config ];
+    gert = [ pkgs.libgit2 ];
+    ggiraph = [ pkgs.libpng.dev ];
+    gglinedensity = [ pkgs.cargo ];
+    git2r = with pkgs; [
       zlib.dev
-      boost
-    ];
-    rzmq = [ pkgs.pkg-config ];
-    clustermq = [ pkgs.pkg-config ];
-    SAVE = with pkgs; [
-      zlib
-      bzip2
-      icu
-      xz
-      pcre
+      openssl.dev
+      libssh2.dev
+      libgit2
+      pkg-config
     ];
-    salso = with pkgs; [
-      cargo
-      rustc
+    glpkAPI = with pkgs; [
+      gmp
+      glpk
     ];
-    ymd = with pkgs; [
+    gmapR = [ pkgs.zlib.dev ];
+    gmp = [ pkgs.gmp.dev ];
+    graphscan = [ pkgs.gsl ];
+    gsl = [ pkgs.gsl ];
+    gslnls = [ pkgs.gsl ];
+    h3o = with pkgs; [
       cargo
       rustc
     ];
-    arcpbf = with pkgs; [
-      cargo
-      rustc
+    h5vc = with pkgs; [
+      zlib.dev
+      bzip2.dev
+      xz.dev
     ];
-    tinyimg = with pkgs; [
+    hSDM = [ pkgs.gsl ];
+    harbinger = [ pkgs.glibcLocales ];
+    haven = with pkgs; [ zlib.dev ];
+    heck = with pkgs; [
       cargo
       rustc
     ];
-    caugi = with pkgs; [
-      cargo
-      rustc
+    hellorust = [ pkgs.cargo ];
+    hgwrr = [ pkgs.gsl ];
+    highs = [
+      pkgs.which
+      pkgs.cmake
     ];
-    sdcTable = with pkgs; [
-      gmp
-      glpk
+    httpgd = with pkgs; [ cairo.dev ];
+    hypergeo2 = with pkgs; [
+      gmp.dev
+      mpfr.dev
+      pkg-config
     ];
-    seewave = with pkgs; [
+    iBMQ = [ pkgs.gsl ];
+    image_CannyEdges = with pkgs; [
       fftw.dev
-      libsndfile.dev
+      libpng.dev
     ];
-    seqinr = [ pkgs.zlib.dev ];
-    smcryptoR = with pkgs; [
-      cargo
-      rustc
+    image_textlinedetector = [ pkgs.pkg-config ];
+    imager = [ pkgs.libx11.dev ];
+    imbibe = [ pkgs.zlib.dev ];
+    immunoClust = [ pkgs.gsl ];
+    interpolation = [ pkgs.pkg-config ];
+    iscream = with pkgs; [
+      pkg-config
       which
     ];
-    webp = [ pkgs.pkg-config ];
-    seqminer = with pkgs; [
-      zlib.dev
-      bzip2
+    jSDM = [ pkgs.gsl ];
+    jack = [ pkgs.pkg-config ];
+    jpeg = [ pkgs.libjpeg.dev ];
+    jqr = [ pkgs.jq.dev ];
+    kza = [ pkgs.pkg-config ];
+    leidenAlg = [ pkgs.gmp.dev ];
+    libdeflate = [ pkgs.cmake ];
+    libstable4u = [ pkgs.gsl ];
+    littler = [ pkgs.libdeflate ];
+    lpsymphony = with pkgs; [
+      pkg-config
+      gfortran
+      gettext
     ];
-    sf = with pkgs; [
+    lwgeom = with pkgs; [
       pkg-config
-      gdal # for gdal-config
       geos # for geos-config
     ];
-    fio = with pkgs; [
-      cargo
-      rustc
+    magick = [ pkgs.pkg-config ];
+    mcrPioda = [ pkgs.gsl ];
+    mixlink = [ pkgs.gsl ];
+    mixture = [ pkgs.gsl ];
+    mmpca = [ pkgs.gsl ];
+    monoreg = [ pkgs.gsl ];
+    multibridge = [ pkgs.pkg-config ];
+    mvabund = [ pkgs.gsl ];
+    mvst = [ pkgs.gsl ];
+    mwaved = [ pkgs.pkg-config ];
+    mzR = with pkgs; [
+      zlib
+      netcdf
     ];
-    socratadata = with pkgs; [
-      cargo
-      rustc
+    n1qn1 = [ pkgs.gfortran ];
+    nanonext = with pkgs; [
+      mbedtls
+      nng
     ];
-    SQLFormatteR = with pkgs; [
-      cargo
-      rustc
+    ncdf4 = [ pkgs.netcdf ];
+    neojags = [ pkgs.jags ];
+    nloptr = [ pkgs.pkg-config ];
+    odbc = [ pkgs.pkg-config ];
+    oligo = [ pkgs.zlib.dev ];
+    opencv = [ pkgs.pkg-config ];
+    otelsdk = with pkgs; [
+      cmake
+      which
+      curl.dev
     ];
-    strawr = with pkgs; [ curl.dev ];
-    string2path = [ pkgs.cargo ];
-    terra = with pkgs; [
-      pkg-config
-      gdal # for gdal-config
-      geos # for geos-config
+    pak = [ pkgs.curl.dev ];
+    pander = with pkgs; [
+      pandoc
+      which
     ];
-    tok = with pkgs; [
-      cargo
-      rustc
+    parseLatex = [ pkgs.icu.dev ];
+    pbdMPI = [ pkgs.mpi ];
+    pbdPROF = [ pkgs.mpi ];
+    pbdZMQ = [ pkgs.pkg-config ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.which ];
+    pcaL1 = [
+      pkgs.pkg-config
+      pkgs.clp
     ];
-    rshift = with pkgs; [
+    pdftools = [ pkgs.pkg-config ];
+    phytools = [ pkgs.which ];
+    png = [ pkgs.libpng.dev ];
+    protolite = [ pkgs.protobuf ];
+    prqlr = with pkgs; [
       cargo
       rustc
     ];
-    arcgisutils = with pkgs; [
-      cargo
-      rustc
+    qqconf = [ pkgs.pkg-config ];
+    qspray = [ pkgs.pkg-config ];
+    rGEDI = [ pkgs.gsl ];
+    rJava = with pkgs; [
+      stripJavaArchivesHook
+      zlib
+      bzip2.dev
+      icu
+      xz.dev
+      zstd.dev
+      pcre.dev
+      jdk
+      libzip
+      libdeflate
     ];
-    arcgisgeocode = with pkgs; [
-      cargo
-      rustc
+    ragg = [ pkgs.pkg-config ];
+    rapport = [ pkgs.which ];
+    rapportools = [ pkgs.which ];
+    ratioOfQsprays = [ pkgs.pkg-config ];
+    ravetools = [ pkgs.pkg-config ];
+    rbedrock = [
+      pkgs.zlib.dev
+      pkgs.which
+      pkgs.cmake
     ];
-    arcgisplaces = with pkgs; [
-      pkg-config
-      openssl.dev
+    rbm25 = with pkgs; [
       cargo
       rustc
     ];
-    awdb = with pkgs; [
-      cargo
-      rustc
+    rcdd = [ pkgs.gmp.dev ];
+    redux = [ pkgs.pkg-config ];
+    reprex = [ pkgs.which ];
+    resultant = with pkgs; [
+      gmp.dev
+      mpfr.dev
+      pkg-config
+    ];
+    rgdal = with pkgs; [
+      proj.dev
+      gdal
+    ];
+    rgeos = [ pkgs.geos ];
+    rhdf5 = [ pkgs.zlib ];
+    ridge = [ pkgs.gsl ];
+    rjags = [ pkgs.jags ];
+    rlas = [ pkgs.pkg-config ];
+    rmatio = [
+      pkgs.zlib.dev
+      pkgs.pkg-config
+    ];
+    rnetcarto = [ pkgs.gsl ];
+    roxigraph = with pkgs; [
+      cargo
+      rustc
+    ];
+    rpanel = [ pkgs.tclPackages.bwidget ];
+    rrd = [ pkgs.pkg-config ];
+    rsamplr = with pkgs; [
+      cargo
+      rustc
+    ];
+    rsbml = [ pkgs.pkg-config ];
+    rshift = with pkgs; [
+      cargo
+      rustc
+    ];
+    rsvg = [ pkgs.pkg-config ];
+    rswipl = with pkgs; [
+      cmake
+      pkg-config
+    ];
+    rtracklayer = with pkgs; [
+      zlib.dev
+      curl.dev
+    ];
+    runjags = [ pkgs.jags ];
+    rvg = [ pkgs.libpng.dev ];
+    rzmq = [ pkgs.pkg-config ];
+    s2 = [ pkgs.pkg-config ];
+    salso = with pkgs; [
+      cargo
+      rustc
+    ];
+    scorematchingad = [ pkgs.cmake ];
+    sdcTable = with pkgs; [
+      gmp
+      glpk
+    ];
+    seewave = with pkgs; [
+      fftw.dev
+      libsndfile.dev
+    ];
+    seqinr = [ pkgs.zlib.dev ];
+    seqminer = with pkgs; [
+      zlib.dev
+      bzip2
+    ];
+    sf = with pkgs; [
+      pkg-config
+      gdal # for gdal-config
+      geos # for geos-config
     ];
-    apcf = with pkgs; [ geos ];
-    SemiCompRisks = [ pkgs.gsl ];
     showtext = [ pkgs.pkg-config ];
     simplexreg = [ pkgs.gsl ];
+    smam = [ pkgs.gsl ];
+    smcryptoR = with pkgs; [
+      cargo
+      rustc
+      which
+    ];
+    snpStats = [ pkgs.zlib.dev ];
+    socratadata = with pkgs; [
+      cargo
+      rustc
+    ];
+    sodium = [ pkgs.pkg-config ];
     spate = [ pkgs.pkg-config ];
+    sphereTessellation = [ pkgs.pkg-config ];
     ssanv = [ pkgs.proj ];
-    stsm = [ pkgs.gsl ];
+    strawr = with pkgs; [ curl.dev ];
+    string2path = [ pkgs.cargo ];
     stringi = [ pkgs.pkg-config ];
-    parseLatex = [ pkgs.icu.dev ];
+    stsm = [ pkgs.gsl ];
     survSNP = [ pkgs.gsl ];
+    surveyvoi = [ pkgs.pkg-config ];
     svglite = [ pkgs.libpng.dev ];
+    symbolicQspray = [ pkgs.pkg-config ];
     sysfonts = [ pkgs.pkg-config ];
     systemfonts = [ pkgs.pkg-config ];
-    rlas = [ pkgs.pkg-config ];
-    TAQMNGR = [ pkgs.zlib.dev ];
-    TDA = [ pkgs.gmp ];
+    tergo = with pkgs; [
+      cargo
+      rustc
+    ];
+    terra = with pkgs; [
+      pkg-config
+      gdal # for gdal-config
+      geos # for geos-config
+    ];
     tesseract = [ pkgs.pkg-config ];
+    textshaping = [ pkgs.pkg-config ];
+    themetagenomics = [ pkgs.zlib.dev ];
     tiff = [ pkgs.libtiff.dev ];
+    tinyimg = with pkgs; [
+      cargo
+      rustc
+    ];
     tkrplot = with pkgs; [
       libx11
       tk.dev
     ];
+    tok = with pkgs; [
+      cargo
+      rustc
+    ];
+    tomledit = with pkgs; [
+      cargo
+      rustc
+    ];
     topicmodels = [ pkgs.gsl ];
+    trackViewer = [ pkgs.zlib.dev ];
     udunits2 = with pkgs; [
       udunits
       expat
@@ -948,389 +1037,163 @@ let
       cargo
       rustc
     ];
-    vdiffr = [ pkgs.libpng.dev ];
-    V8 = [ pkgs.pkg-config ];
-    xactonomial = with pkgs; [
-      cargo
-      rustc
-    ];
-    XBRL = with pkgs; [
-      zlib
-      libxml2.dev
-    ];
-    xml2 = [ pkgs.libxml2.dev ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
-    XML = with pkgs; [
+    vapour = with pkgs; [
       pkg-config
-      libxml2 # for xml2-config
-    ];
-    affyPLM = [ pkgs.zlib.dev ];
-    BitSeq = [ pkgs.zlib.dev ];
-    DiffBind = with pkgs; [
-      zlib.dev
-      xz.dev
-      bzip2.dev
-    ];
-    ShortRead = [ pkgs.zlib.dev ];
-    oligo = [ pkgs.zlib.dev ];
-    gmapR = [ pkgs.zlib.dev ];
-    Rsubread = [ pkgs.zlib.dev ];
-    Rsubbotools = [ pkgs.gsl ];
-    Rsamtools = with pkgs; [
-      zlib.dev
-      curl.dev
-      bzip2
-      xz
-    ];
-    rtracklayer = with pkgs; [
-      zlib.dev
-      curl.dev
+      gdal # for gdal-config
     ];
-    affyio = [ pkgs.zlib.dev ];
-    snpStats = [ pkgs.zlib.dev ];
     vcfppR = [
       pkgs.curl.dev
       pkgs.bzip2
       pkgs.zlib.dev
       pkgs.xz
     ];
-    httpgd = with pkgs; [ cairo.dev ];
-    SymTS = [ pkgs.gsl ];
-    VBLPCM = [ pkgs.gsl ];
-    dynr = [ pkgs.gsl ];
-    mixlink = [ pkgs.gsl ];
-    ridge = [ pkgs.gsl ];
-    smam = [ pkgs.gsl ];
-    rnetcarto = [ pkgs.gsl ];
-    rGEDI = [ pkgs.gsl ];
-    mmpca = [ pkgs.gsl ];
-    monoreg = [ pkgs.gsl ];
-    mvst = [ pkgs.gsl ];
-    mixture = [ pkgs.gsl ];
-    jSDM = [ pkgs.gsl ];
-    immunoClust = [ pkgs.gsl ];
-    hSDM = [ pkgs.gsl ];
-    flowPeaks = [ pkgs.gsl ];
-    fRLR = [ pkgs.gsl ];
-    eaf = [ pkgs.gsl ];
-    diseq = [ pkgs.gsl ];
-    cit = [ pkgs.gsl ];
-    abn = [ pkgs.gsl ];
-    SimInf = [ pkgs.gsl ];
-    RJMCMCNucleosomes = [ pkgs.gsl ];
-    RDieHarder = [ pkgs.gsl ];
-    QF = [ pkgs.gsl ];
-    PICS = [ pkgs.gsl ];
-    RationalMatrix = [
-      pkgs.pkg-config
-      pkgs.gmp.dev
-    ];
-    multibridge = [ pkgs.pkg-config ];
-    RcppCWB = [
-      pkgs.pkg-config
-      pkgs.pcre2
-    ];
-    redux = [ pkgs.pkg-config ];
-    s2 = [ pkgs.pkg-config ];
-    rswipl = with pkgs; [
+    vdiffr = [ pkgs.libpng.dev ];
+    watcher = with pkgs; [
       cmake
-      pkg-config
+      which
     ];
-    scorematchingad = [ pkgs.cmake ];
-    rrd = [ pkgs.pkg-config ];
-    surveyvoi = [ pkgs.pkg-config ];
-    Rbwa = [ pkgs.zlib.dev ];
-    tergo = with pkgs; [
+    waysign = with pkgs; [
       cargo
       rustc
     ];
-    gglinedensity = [ pkgs.cargo ];
-    trackViewer = [ pkgs.zlib.dev ];
-    themetagenomics = [ pkgs.zlib.dev ];
-    Rsymphony = [ pkgs.pkg-config ];
-    NanoMethViz = [ pkgs.zlib.dev ];
-    RcppMeCab = [ pkgs.pkg-config ];
-    HilbertVisGUI = with pkgs; [
-      pkg-config
-      which
-    ];
-    textshaping = [ pkgs.pkg-config ];
-    ragg = [ pkgs.pkg-config ];
-    qqconf = [ pkgs.pkg-config ];
-    qspray = [ pkgs.pkg-config ];
-    ratioOfQsprays = [ pkgs.pkg-config ];
-    watcher = with pkgs; [
-      cmake
-      which
-    ];
-    symbolicQspray = [ pkgs.pkg-config ];
-    sphereTessellation = [ pkgs.pkg-config ];
-    vapour = with pkgs; [
-      pkg-config
-      gdal # for gdal-config
+    webp = [ pkgs.pkg-config ];
+    xactonomial = with pkgs; [
+      cargo
+      rustc
     ];
     xdvir = [ pkgs.freetype.dev ];
+    xml2 = [ pkgs.libxml2.dev ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.perl ];
+    xslt = [ pkgs.pkg-config ];
+    ymd = with pkgs; [
+      cargo
+      rustc
+    ];
+    yyjsonr = with pkgs; [ zlib.dev ];
     # keep-sorted end
   };
 
   packagesWithBuildInputs = {
     # keep-sorted start block=yes
-    abn = [ pkgs.jags ];
-    adbcpostgresql = with pkgs; [
-      readline.dev
-      zlib.dev
-      openssl.dev
-      libkrb5.dev
-      openpam
-      libpq
-    ];
+    AMOUNTAIN = [ pkgs.gsl ];
     Apollonius = with pkgs; [
       gmp
       mpfr
     ];
-    asciicast = with pkgs; [
-      bzip2.dev
-      icu.dev
-      libdeflate
-      xz.dev
+    ArrayExpressHTS = with pkgs; [
       zlib.dev
-      zstd.dev
+      curl.dev
+      which
     ];
-    bioacoustics = [ pkgs.fftw ];
-    blosc = [ pkgs.c-blosc ];
-    curl = [ pkgs.curl ];
-    EHRmuse = [ pkgs.gsl.dev ];
-    island = [ pkgs.gsl.dev ];
-    knowYourCG = with pkgs; [
+    BNSP = [ pkgs.gsl ];
+    BigDataStatMeth = [ pkgs.zlib ];
+    CBN2Path = [ pkgs.gsl ];
+    CLVTools = [ pkgs.gsl ];
+    CNEr = with pkgs; [ zlib ];
+    Cairo = [ pkgs.cairo ];
+    ChemmineOB = with pkgs; [
+      eigen
+      openbabel
       zlib.dev
-      ncurses.dev
     ];
-    lnmixsurv = [ pkgs.gsl.dev ];
-    svKomodo = [ pkgs.which ];
-    transmogR = [ pkgs.zlib.dev ];
-    ulid = [ pkgs.zlib.dev ];
-    V8 = with pkgs; [
-      nodejs-slim_22.libv8
-      icu78 # use same icu version as in pkgs/development/web/nodejs/nodejs.nix
+    DGP4LCF = [
+      pkgs.lapack
+      pkgs.blas
     ];
-    unrtf = with pkgs; [
+    DiffBind = with pkgs; [ zlib.dev ];
+    DirichletMultinomial = with pkgs; [ gsl ];
+    DropletUtils = [ pkgs.zlib.dev ];
+    EHRmuse = [ pkgs.gsl.dev ];
+    FLAMES = with pkgs; [
+      zlib.dev
       bzip2.dev
-      icu.dev
-      libdeflate
       xz.dev
-      zlib.dev
-      zstd.dev
     ];
-    nat = [ pkgs.which ];
-    nat_templatebrains = [ pkgs.which ];
-    pbdZMQ = [ pkgs.zeromq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.darwin.binutils ];
-    pqsfinder = [ pkgs.boost ];
-    bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
-    bayesWatch = [ pkgs.boost.dev ];
-    rzmq = [ pkgs.zeromq ];
-    httpuv = [ pkgs.zlib ];
-    clustermq = [ pkgs.zeromq ];
-    coga = [ pkgs.gsl.dev ];
-    mBvs = [ pkgs.gsl.dev ];
-    milorGWAS = [ pkgs.zlib.dev ];
-    pliman = with pkgs; [
-      fftw.dev
-      libpng.dev
-    ];
-    rcontroll = [ pkgs.gsl.dev ];
-    deepSNV = with pkgs; [
-      xz.dev
-      bzip2.dev
+    GMMAT = with pkgs; [
       zlib.dev
-    ];
-    epialleleR = with pkgs; [
-      xz.dev
       bzip2.dev
-      zlib.dev
-    ];
-    gdalraster = with pkgs; [
-      gdal
-      proj.dev
-      sqlite.dev
     ];
+    GRAB = [ pkgs.zlib.dev ];
     GeoFIS = with pkgs; [
       mpfr.dev
       gmp.dev
     ];
-    mitoClone2 = with pkgs; [
-      xz.dev
-      bzip2.dev
-      zlib.dev
-    ];
-    gpg = [ pkgs.gpgme ];
-    mutscan = [ pkgs.zlib.dev ];
-    webp = [ pkgs.libwebp ];
-    RMark = [ pkgs.which ];
-    RPushbullet = [ pkgs.which ];
-    stpphawkes = [ pkgs.gsl ];
-    registr = with pkgs; [
-      icu.dev
-      zlib.dev
-      bzip2.dev
-      xz.dev
-      libdeflate
-      zstd.dev
-    ];
-    RCurl = [ pkgs.curl.dev ];
-    R2SWF = with pkgs; [
-      zlib
-      libpng
-      freetype
-    ];
-    rDEA = [ pkgs.glpk ];
-    rgl = with pkgs; [
-      libGLU
-      libGL
-      libx11.dev
-      freetype.dev
-      libpng.dev
-    ];
-    RGtk2 = [ pkgs.gtk2 ];
-    RProtoBuf = with pkgs; [
-      protobuf
-      abseil-cpp
-    ];
-    Rpoppler = [ pkgs.poppler ];
-    RPostgres = with pkgs; [ libpq ];
-    units = [ pkgs.udunits ];
-    XML = with pkgs; [
-      libtool
-      libxml2
-      xmlsec
-      libxslt
-    ];
-    apsimx = [ pkgs.which ];
-    cairoDevice = [ pkgs.gtk2 ];
-    CBN2Path = [ pkgs.gsl ];
-    chebpol = with pkgs; [
-      fftw
-      gsl
-    ];
-    baseline = [ pkgs.lapack ];
-    eds = [ pkgs.zlib.dev ];
-    iscream = with pkgs; [
-      bzip2.dev
-      xz.dev
-      zlib.dev
-    ];
-    fs = [ pkgs.libuv ];
-    pgenlibr = [ pkgs.zlib.dev ];
-    fftw = [ pkgs.fftw ];
-    gdtools =
-      with pkgs;
-      [
-        cairo
-        fontconfig.lib
-        freetype
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        expat
-        libxdmcp
-      ];
-    archive = [ pkgs.libarchive ];
-    lpsymphony = with pkgs; [
-      symphony
-      cgl
-      clp
-    ];
-    sodium = [ pkgs.libsodium ];
-    gdalcubes = with pkgs; [
-      proj.dev
-      gdal
-      sqlite.dev
-      netcdf
-    ];
-    rsbml = [ pkgs.libsbml ];
-    RNifti = [ pkgs.zlib ];
-    RNiftyReg = [ pkgs.zlib ];
-    SuperGauss = [ pkgs.fftw ];
-    ravetools = [ pkgs.fftw ];
-    specklestar = [ pkgs.fftw.dev ];
-    cartogramR = [ pkgs.fftw ];
-    Rhdf5lib = with pkgs; [
-      curl
+    GrafGen = [ pkgs.zlib ];
+    HDF5Array = [ pkgs.zlib.dev ];
+    HiCDCPlus = [ pkgs.zlib.dev ];
+    HilbertVisGUI = [ pkgs.gtkmm2.dev ];
+    JMcmprsk = [ pkgs.gsl ];
+    KSgeneral = [ pkgs.fftw.dev ];
+    LCMCR = [ pkgs.gsl ];
+    MedianaDesigner = [ pkgs.zlib.dev ];
+    MethScope = with pkgs; [
+      ncurses
       zlib.dev
     ];
-    GRAB = [ pkgs.zlib.dev ];
-    jqr = [ pkgs.jq.out ];
-    kza = [ pkgs.fftw ];
-    igraph = with pkgs; [
-      gmp
-      libxml2.dev
-      glpk
-    ];
-    interpolation = with pkgs; [
-      gmp
-      mpfr
-    ];
-    image_textlinedetector = [ pkgs.opencv ];
-    lwgeom = [ pkgs.proj ];
-    magick = [ pkgs.imagemagick ];
-    mwaved = [ pkgs.fftw ];
-    nloptr = [ pkgs.nlopt ];
-    odbc = [ pkgs.unixodbc ];
-    otelsdk = with pkgs; [
-      protobuf
-      zlib.dev
+    OpenCL = with pkgs; [
+      opencl-clhpp
+      ocl-icd
     ];
-    pdftools = [ pkgs.poppler ];
-    qckitfastq = [ pkgs.zlib.dev ];
-    raer = with pkgs; [
+    PING = [ pkgs.gsl ];
+    PROJ = [ pkgs.proj.dev ];
+    PoissonBinomial = [ pkgs.fftw.dev ];
+    PoissonMultinomial = [ pkgs.fftw.dev ];
+    PopGenome = [ pkgs.zlib.dev ];
+    QuasR = with pkgs; [
       zlib.dev
       xz.dev
-      bzip2.dev
-    ];
-    RQuantLib = with pkgs; [
-      quantlib.dev
-      boost.dev
-    ];
-    saeMSPE = [ pkgs.gsl.dev ];
-    sf = with pkgs; [
-      proj
-      sqlite
-    ];
-    terra = with pkgs; [
-      proj
-      sqlite
+      bzip2.dev
     ];
-    showtext = with pkgs; [
+    R2SWF = with pkgs; [
       zlib
       libpng
       freetype
     ];
-    spate = [ pkgs.fftw ];
-    stringi = [ pkgs.icu74 ];
-    SynExtend = [ pkgs.zlib.dev ];
-    sysfonts = with pkgs; [
-      zlib
-      libpng
-      freetype
+    RCurl = [ pkgs.curl.dev ];
+    RGtk2 = [ pkgs.gtk2 ];
+    RITCH = [ pkgs.zlib.dev ];
+    RKHSMetaMod = [ pkgs.gsl ];
+    RMariaDB = [ pkgs.libmysqlclient.dev ];
+    RMark = [ pkgs.which ];
+    RNifti = [ pkgs.zlib ];
+    RNiftyReg = [ pkgs.zlib ];
+    RPostgres = with pkgs; [ libpq ];
+    RProtoBuf = with pkgs; [
+      protobuf
+      abseil-cpp
     ];
-    systemfonts = with pkgs; [
-      fontconfig
-      freetype
+    RPushbullet = [ pkgs.which ];
+    RQuantLib = with pkgs; [
+      quantlib.dev
+      boost.dev
     ];
-    tesseract = with pkgs; [
-      tesseract
-      leptonica
+    Rarr = [ pkgs.zlib.dev ];
+    Rbowtie = with pkgs; [ zlib.dev ];
+    Rbowtie2 = [ pkgs.zlib.dev ];
+    RcppAlgos = [ pkgs.gmp.dev ];
+    RcppBigIntAlgos = [ pkgs.gmp.dev ];
+    RcppCWB = with pkgs; [
+      pcre.dev
+      glib.dev
     ];
-    Cairo = [ pkgs.cairo ];
-    CLVTools = [ pkgs.gsl ];
-    excursions = [ pkgs.gsl ];
-    OpenCL = with pkgs; [
-      opencl-clhpp
-      ocl-icd
+    RcppMeCab = [ pkgs.mecab ];
+    RcppPlanc = with pkgs; [
+      hwloc
+      hdf5.dev
     ];
-    gpuMagic = [ pkgs.ocl-icd ];
-    JMcmprsk = [ pkgs.gsl ];
-    KSgeneral = [ pkgs.fftw.dev ];
-    mashr = [ pkgs.gsl ];
-    hadron = [ pkgs.gsl ];
-    AMOUNTAIN = [ pkgs.gsl ];
+    Rfastp = with pkgs; [
+      xz.dev
+      bzip2.dev
+      zlib.dev
+    ];
+    Rhdf5lib = with pkgs; [
+      curl
+      zlib.dev
+    ];
+    RmecabKo = [ pkgs.mecab ];
+    Rmmquant = [ pkgs.zlib.dev ];
+    RoBMA = [ pkgs.jags ];
+    RoBSA = [ pkgs.jags ];
+    Rpoppler = [ pkgs.poppler ];
     Rsymphony = with pkgs; [
       symphony
       doxygen
@@ -1339,116 +1202,168 @@ let
       cgl
       clp
     ];
-    tcltk2 = with pkgs; [
-      tcl
-      tk
-    ];
-    rswipl = with pkgs; [
-      ncurses.dev
-      libxcrypt
+    Rwbo = [ pkgs.zlib.dev ];
+    SICtools = with pkgs; [
       zlib.dev
+      ncurses.dev
     ];
-    GrafGen = [ pkgs.zlib ];
     SLmetrics = [ pkgs.zlib.dev ];
-    tidypopgen = [ pkgs.zlib.dev ];
-    tikzDevice = with pkgs; [
-      which
-      texliveMedium
-    ];
-    gridGraphics = [ pkgs.which ];
-    adimpro = with pkgs; [
-      which
-      xdpyinfo
+    SPARSEMODr = [ pkgs.gsl ];
+    Signac = [ pkgs.zlib.dev ];
+    SuperGauss = [ pkgs.fftw ];
+    SynExtend = [ pkgs.zlib.dev ];
+    TransView = with pkgs; [
+      xz.dev
+      bzip2.dev
+      zlib.dev
     ];
-    tfevents = [ pkgs.protobuf ];
-    rsvg = [ pkgs.librsvg.dev ];
-    ssh = with pkgs; [ libssh ];
-    s2 = with pkgs; [
-      abseil-cpp
-      openssl.dev
+    V8 = with pkgs; [
+      nodejs-slim_22.libv8
+      icu78 # use same icu version as in pkgs/development/web/nodejs/nodejs.nix
     ];
-    ArrayExpressHTS = with pkgs; [
+    VariantAnnotation = with pkgs; [
       zlib.dev
       curl.dev
-      which
-    ];
-    bbl = with pkgs; [ gsl ];
-    diffHic = with pkgs; [
-      xz.dev
       bzip2.dev
+      xz.dev
     ];
-    writexl = with pkgs; [ zlib.dev ];
-    xslt =
-      with pkgs;
-      [
-        libxslt
-        libxml2
-      ]
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [ xz ];
-    qpdf = with pkgs; [
-      libjpeg.dev
+    XML = with pkgs; [
+      libtool
+      libxml2
+      xmlsec
+      libxslt
+    ];
+    XVector = [ pkgs.zlib ];
+    XYomics = [ pkgs.boost ];
+    abn = [ pkgs.jags ];
+    adbcpostgresql = with pkgs; [
+      readline.dev
       zlib.dev
+      openssl.dev
+      libkrb5.dev
+      openpam
+      libpq
     ];
-    vcfR = with pkgs; [ zlib.dev ];
-    bio3d = with pkgs; [ zlib.dev ];
+    adimpro = with pkgs; [
+      which
+      xdpyinfo
+    ];
+    apsimx = [ pkgs.which ];
+    archive = [ pkgs.libarchive ];
     arrangements = with pkgs; [ gmp.dev ];
-    gfilogisreg = [ pkgs.gmp.dev ];
-    spp = with pkgs; [ zlib.dev ];
+    asciicast = with pkgs; [
+      bzip2.dev
+      icu.dev
+      libdeflate
+      xz.dev
+      zlib.dev
+      zstd.dev
+    ];
     bamsignals = with pkgs; [
       zlib.dev
       xz.dev
       bzip2
     ];
-    Rbowtie = with pkgs; [ zlib.dev ];
-    gaston = with pkgs; [ zlib.dev ];
+    baseline = [ pkgs.lapack ];
+    bayesWatch = [ pkgs.boost.dev ];
+    bbl = with pkgs; [ gsl ];
+    bgx = [ pkgs.boost ];
+    bigmemory = lib.optionals stdenv.hostPlatform.isLinux [ pkgs.libuuid.dev ];
+    bigsnpr = [ pkgs.zlib.dev ];
+    bio3d = with pkgs; [ zlib.dev ];
+    bioacoustics = [ pkgs.fftw ];
+    blosc = [ pkgs.c-blosc ];
+    cairoDevice = [ pkgs.gtk2 ];
+    cartogramR = [ pkgs.fftw ];
+    catSurv = [ pkgs.gsl ];
+    ccfindR = [ pkgs.gsl ];
+    chebpol = with pkgs; [
+      fftw
+      gsl
+    ];
+    clustermq = [ pkgs.zeromq ];
+    coga = [ pkgs.gsl.dev ];
+    crandep = [ pkgs.gsl ];
     csaw = with pkgs; [
       zlib.dev
       xz.dev
       bzip2.dev
       curl
     ];
-    DirichletMultinomial = with pkgs; [ gsl ];
-    DiffBind = with pkgs; [ zlib.dev ];
-    CNEr = with pkgs; [ zlib ];
-    GMMAT = with pkgs; [
-      zlib.dev
+    curl = [ pkgs.curl ];
+    deepSNV = with pkgs; [
+      xz.dev
       bzip2.dev
-    ];
-    rmumps = with pkgs; [ zlib.dev ];
-    HiCDCPlus = [ pkgs.zlib.dev ];
-    PopGenome = [ pkgs.zlib.dev ];
-    QuasR = with pkgs; [
       zlib.dev
+    ];
+    diffHic = with pkgs; [
       xz.dev
       bzip2.dev
     ];
-    Rarr = [ pkgs.zlib.dev ];
-    Rbowtie2 = [ pkgs.zlib.dev ];
-    Rfastp = with pkgs; [
+    divest = [ pkgs.zlib.dev ];
+    econetwork = [ pkgs.gsl ];
+    eds = [ pkgs.zlib.dev ];
+    epialleleR = with pkgs; [
       xz.dev
       bzip2.dev
       zlib.dev
     ];
-    maftools = with pkgs; [
-      zlib.dev
-      bzip2
-      xz.dev
+    excursions = [ pkgs.gsl ];
+    fftw = [ pkgs.fftw ];
+    flan = [ pkgs.gsl ];
+    flowWorkspace = [ pkgs.zlib.dev ];
+    fs = [ pkgs.libuv ];
+    gaston = with pkgs; [ zlib.dev ];
+    gdalcubes = with pkgs; [
+      proj.dev
+      gdal
+      sqlite.dev
+      netcdf
     ];
-    Rmmquant = [ pkgs.zlib.dev ];
-    SICtools = with pkgs; [
-      zlib.dev
-      ncurses.dev
+    gdalraster = with pkgs; [
+      gdal
+      proj.dev
+      sqlite.dev
+    ];
+    gdtools =
+      with pkgs;
+      [
+        cairo
+        fontconfig.lib
+        freetype
+      ]
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        expat
+        libxdmcp
+      ];
+    gfilogisreg = [ pkgs.gmp.dev ];
+    gpg = [ pkgs.gpgme ];
+    gpuMagic = [ pkgs.ocl-icd ];
+    gridGraphics = [ pkgs.which ];
+    hadron = [ pkgs.gsl ];
+    hipread = [ pkgs.zlib.dev ];
+    httpuv = [ pkgs.zlib ];
+    igraph = with pkgs; [
+      gmp
+      libxml2.dev
+      glpk
+    ];
+    ijtiff = with pkgs; [
+      libtiff
+      libjpeg
+      zlib
+    ];
+    image_textlinedetector = [ pkgs.opencv ];
+    interpolation = with pkgs; [
+      gmp
+      mpfr
     ];
-    Signac = [ pkgs.zlib.dev ];
-    TransView = with pkgs; [
-      xz.dev
+    iscream = with pkgs; [
       bzip2.dev
+      xz.dev
       zlib.dev
     ];
-    bigsnpr = [ pkgs.zlib.dev ];
-    zlib = [ pkgs.zlib.dev ];
-    divest = [ pkgs.zlib.dev ];
-    hipread = [ pkgs.zlib.dev ];
+    island = [ pkgs.gsl.dev ];
     jack = with pkgs; [
       gmp.dev
       mpfr.dev
@@ -1458,95 +1373,138 @@ let
       xz.dev
       bzip2.dev
     ];
+    jqr = [ pkgs.jq.out ];
+    knowYourCG = with pkgs; [
+      zlib.dev
+      ncurses.dev
+    ];
+    kza = [ pkgs.fftw ];
+    landsepi = [ pkgs.gsl ];
     largeList = [ pkgs.zlib.dev ];
-    mappoly = [ pkgs.zlib.dev ];
-    VariantAnnotation = with pkgs; [
+    libstableR = [ pkgs.gsl ];
+    lnmixsurv = [ pkgs.gsl.dev ];
+    lpsymphony = with pkgs; [
+      symphony
+      cgl
+      clp
+    ];
+    lwgeom = [ pkgs.proj ];
+    mBvs = [ pkgs.gsl.dev ];
+    maftools = with pkgs; [
       zlib.dev
-      curl.dev
-      bzip2.dev
+      bzip2
       xz.dev
     ];
+    magick = [ pkgs.imagemagick ];
+    mappoly = [ pkgs.zlib.dev ];
+    markets = [ pkgs.gsl ];
+    mashr = [ pkgs.gsl ];
     matchingMarkets = [ pkgs.zlib.dev ];
     methylKit = with pkgs; [
       zlib.dev
       bzip2.dev
       xz.dev
     ];
-    ndjson = [ pkgs.zlib.dev ];
-    podkat = with pkgs; [
-      zlib.dev
+    milorGWAS = [ pkgs.zlib.dev ];
+    mitoClone2 = with pkgs; [
       xz.dev
       bzip2.dev
+      zlib.dev
     ];
-    qrqc = [ pkgs.zlib.dev ];
-    rJPSGCS = [ pkgs.zlib.dev ];
-    rhdf5filters = with pkgs; [
+    mixcat = [ pkgs.gsl ];
+    multibridge = [ pkgs.mpfr ];
+    mutscan = [ pkgs.zlib.dev ];
+    mwaved = [ pkgs.fftw ];
+    nat = [ pkgs.which ];
+    nat_templatebrains = [ pkgs.which ];
+    ncdfFlow = [ pkgs.zlib.dev ];
+    ndjson = [ pkgs.zlib.dev ];
+    nloptr = [ pkgs.nlopt ];
+    odbc = [ pkgs.unixodbc ];
+    otelsdk = with pkgs; [
+      protobuf
       zlib.dev
-      bzip2.dev
     ];
-    symengine = with pkgs; [
-      mpfr
-      symengine
-      flint
+    pbdZMQ = [ pkgs.zeromq ] ++ lib.optionals stdenv.hostPlatform.isDarwin [ pkgs.darwin.binutils ];
+    pdftools = [ pkgs.poppler ];
+    pexm = [ pkgs.jags ];
+    pgenlibr = [ pkgs.zlib.dev ];
+    pliman = with pkgs; [
+      fftw.dev
+      libpng.dev
     ];
-    rtk = [ pkgs.zlib.dev ];
-    scPipe = with pkgs; [
-      bzip2.dev
-      xz.dev
+    podkat = with pkgs; [
       zlib.dev
+      xz.dev
+      bzip2.dev
     ];
-    seqTools = [ pkgs.zlib.dev ];
-    seqbias = with pkgs; [
+    poisbinom = [ pkgs.fftw.dev ];
+    pqsfinder = [ pkgs.boost ];
+    proj4 = [ pkgs.proj.dev ];
+    psbcGroup = [ pkgs.gsl.dev ];
+    qckitfastq = [ pkgs.zlib.dev ];
+    qpdf = with pkgs; [
+      libjpeg.dev
       zlib.dev
-      bzip2.dev
-      xz.dev
     ];
-    sparkwarc = [ pkgs.zlib.dev ];
-    RoBMA = [ pkgs.jags ];
-    RoBSA = [ pkgs.jags ];
-    pexm = [ pkgs.jags ];
+    qqconf = [ pkgs.fftw.dev ];
+    qrqc = [ pkgs.zlib.dev ];
+    qspray = with pkgs; [
+      gmp.dev
+      mpfr.dev
+    ];
+    rDEA = [ pkgs.glpk ];
     rGEDI = with pkgs; [
       libgeotiff.dev
       libaec
       zlib.dev
       hdf5.dev
     ];
+    rJPSGCS = [ pkgs.zlib.dev ];
+    raer = with pkgs; [
+      zlib.dev
+      xz.dev
+      bzip2.dev
+    ];
+    ragg =
+      with pkgs;
+      [
+        freetype.dev
+        libpng.dev
+        libtiff.dev
+        zlib.dev
+        libjpeg.dev
+        bzip2.dev
+        libwebp
+      ]
+      ++ lib.optional stdenv.hostPlatform.isDarwin lerc.dev;
+    ratioOfQsprays = with pkgs; [
+      gmp.dev
+      mpfr.dev
+    ];
+    ravetools = [ pkgs.fftw ];
     rawrr = [ pkgs.mono ];
-    HDF5Array = [ pkgs.zlib.dev ];
-    FLAMES = with pkgs; [
+    rcontroll = [ pkgs.gsl.dev ];
+    redux = [ pkgs.hiredis ];
+    registr = with pkgs; [
+      icu.dev
       zlib.dev
       bzip2.dev
       xz.dev
+      libdeflate
+      zstd.dev
     ];
-    ncdfFlow = [ pkgs.zlib.dev ];
-    proj4 = [ pkgs.proj.dev ];
-    rtmpt = [ pkgs.gsl ];
-    mixcat = [ pkgs.gsl ];
-    libstableR = [ pkgs.gsl ];
-    landsepi = [ pkgs.gsl ];
-    flan = [ pkgs.gsl ];
-    econetwork = [ pkgs.gsl ];
-    crandep = [ pkgs.gsl ];
-    catSurv = [ pkgs.gsl ];
-    ccfindR = [ pkgs.gsl ];
-    RcppPlanc = with pkgs; [
-      hwloc
-      hdf5.dev
+    rgl = with pkgs; [
+      libGLU
+      libGL
+      libx11.dev
+      freetype.dev
+      libpng.dev
     ];
-    screenCounter = [ pkgs.zlib.dev ];
-    SPARSEMODr = [ pkgs.gsl ];
-    RKHSMetaMod = [ pkgs.gsl ];
-    LCMCR = [ pkgs.gsl ];
-    BNSP = [ pkgs.gsl ];
-    scModels = [ pkgs.mpfr.dev ];
-    multibridge = [ pkgs.mpfr ];
-    RcppCWB = with pkgs; [
-      pcre.dev
-      glib.dev
+    rhdf5filters = with pkgs; [
+      zlib.dev
+      bzip2.dev
     ];
-    redux = [ pkgs.hiredis ];
-    RmecabKo = [ pkgs.mecab ];
-    markets = [ pkgs.gsl ];
     rlas = with pkgs; [
       boost
       gdal
@@ -1554,35 +1512,113 @@ let
       sqlite
       geos
     ];
-    bgx = [ pkgs.boost ];
-    PoissonBinomial = [ pkgs.fftw.dev ];
-    poisbinom = [ pkgs.fftw.dev ];
-    PoissonMultinomial = [ pkgs.fftw.dev ];
-    psbcGroup = [ pkgs.gsl.dev ];
+    rmumps = with pkgs; [ zlib.dev ];
     rrd = [ pkgs.rrdtool ];
-    flowWorkspace = [ pkgs.zlib.dev ];
-    MethScope = with pkgs; [
-      ncurses
+    rsbml = [ pkgs.libsbml ];
+    rsvg = [ pkgs.librsvg.dev ];
+    rswipl = with pkgs; [
+      ncurses.dev
+      libxcrypt
+      zlib.dev
+    ];
+    rtk = [ pkgs.zlib.dev ];
+    rtmpt = [ pkgs.gsl ];
+    rzmq = [ pkgs.zeromq ];
+    s2 = with pkgs; [
+      abseil-cpp
+      openssl.dev
+    ];
+    saeMSPE = [ pkgs.gsl.dev ];
+    sbrl = with pkgs; [
+      gsl
+      gmp.dev
+    ];
+    scModels = [ pkgs.mpfr.dev ];
+    scPipe = with pkgs; [
+      bzip2.dev
+      xz.dev
+      zlib.dev
+    ];
+    screenCounter = [ pkgs.zlib.dev ];
+    seqTools = [ pkgs.zlib.dev ];
+    seqbias = with pkgs; [
       zlib.dev
+      bzip2.dev
+      xz.dev
+    ];
+    sf = with pkgs; [
+      proj
+      sqlite
+    ];
+    showtext = with pkgs; [
+      zlib
+      libpng
+      freetype
+    ];
+    shrinkTVP = [ pkgs.gsl ];
+    sodium = [ pkgs.libsodium ];
+    spFW = [ pkgs.fftw.dev ];
+    spaMM = [ pkgs.gsl ];
+    sparkwarc = [ pkgs.zlib.dev ];
+    spate = [ pkgs.fftw ];
+    specklestar = [ pkgs.fftw.dev ];
+    sphereTessellation = with pkgs; [
+      gmp.dev
+      mpfr.dev
+    ];
+    spp = with pkgs; [ zlib.dev ];
+    ssh = with pkgs; [ libssh ];
+    stpphawkes = [ pkgs.gsl ];
+    stringi = [ pkgs.icu74 ];
+    surveyvoi = with pkgs; [
+      gmp.dev
+      mpfr.dev
+    ];
+    svKomodo = [ pkgs.which ];
+    symbolicQspray = with pkgs; [
+      gmp.dev
+      mpfr.dev
+    ];
+    symengine = with pkgs; [
+      mpfr
+      symengine
+      flint
+    ];
+    sysfonts = with pkgs; [
+      zlib
+      libpng
+      freetype
+    ];
+    systemfonts = with pkgs; [
+      fontconfig
+      freetype
+    ];
+    tcltk2 = with pkgs; [
+      tcl
+      tk
     ];
-    RITCH = [ pkgs.zlib.dev ];
-    RcppMeCab = [ pkgs.mecab ];
-    PING = [ pkgs.gsl ];
-    Rwbo = [ pkgs.zlib.dev ];
-    PROJ = [ pkgs.proj.dev ];
-    RcppAlgos = [ pkgs.gmp.dev ];
-    RcppBigIntAlgos = [ pkgs.gmp.dev ];
-    BigDataStatMeth = [ pkgs.zlib ];
-    spaMM = [ pkgs.gsl ];
-    shrinkTVP = [ pkgs.gsl ];
-    sbrl = with pkgs; [
-      gsl
-      gmp.dev
+    terra = with pkgs; [
+      proj
+      sqlite
     ];
-    surveyvoi = with pkgs; [
-      gmp.dev
-      mpfr.dev
+    tesseract = with pkgs; [
+      tesseract
+      leptonica
+    ];
+    textshaping = with pkgs; [
+      harfbuzz.dev
+      freetype.dev
+      fribidi
+      libpng
+    ];
+    tfevents = [ pkgs.protobuf ];
+    tidypopgen = [ pkgs.zlib.dev ];
+    tikzDevice = with pkgs; [
+      which
+      texliveMedium
     ];
+    transmogR = [ pkgs.zlib.dev ];
+    ulid = [ pkgs.zlib.dev ];
     unigd =
       with pkgs;
       [
@@ -1593,237 +1629,200 @@ let
         expat
         libxdmcp
       ];
-    XYomics = [ pkgs.boost ];
-    HilbertVisGUI = [ pkgs.gtkmm2.dev ];
-    textshaping = with pkgs; [
-      harfbuzz.dev
-      freetype.dev
-      fribidi
-      libpng
-    ];
-    DropletUtils = [ pkgs.zlib.dev ];
-    RMariaDB = [ pkgs.libmysqlclient.dev ];
-    ijtiff = with pkgs; [
-      libtiff
-      libjpeg
-      zlib
+    units = [ pkgs.udunits ];
+    unrtf = with pkgs; [
+      bzip2.dev
+      icu.dev
+      libdeflate
+      xz.dev
+      zlib.dev
+      zstd.dev
     ];
-    ragg =
+    vapour = [ pkgs.proj ];
+    vcfR = with pkgs; [ zlib.dev ];
+    webp = [ pkgs.libwebp ];
+    writexl = with pkgs; [ zlib.dev ];
+    xslt =
       with pkgs;
       [
-        freetype.dev
-        libpng.dev
-        libtiff.dev
-        zlib.dev
-        libjpeg.dev
-        bzip2.dev
-        libwebp
+        libxslt
+        libxml2
       ]
-      ++ lib.optional stdenv.hostPlatform.isDarwin lerc.dev;
-    qqconf = [ pkgs.fftw.dev ];
-    spFW = [ pkgs.fftw.dev ];
-    qspray = with pkgs; [
-      gmp.dev
-      mpfr.dev
-    ];
-    ratioOfQsprays = with pkgs; [
-      gmp.dev
-      mpfr.dev
-    ];
-    symbolicQspray = with pkgs; [
-      gmp.dev
-      mpfr.dev
-    ];
-    sphereTessellation = with pkgs; [
-      gmp.dev
-      mpfr.dev
-    ];
-    vapour = [ pkgs.proj ];
-    MedianaDesigner = [ pkgs.zlib.dev ];
-    ChemmineOB = with pkgs; [
-      eigen
-      openbabel
-      zlib.dev
-    ];
-    DGP4LCF = [
-      pkgs.lapack
-      pkgs.blas
-    ];
-    XVector = [ pkgs.zlib ];
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [ xz ];
+    zlib = [ pkgs.zlib.dev ];
     # keep-sorted end
   };
 
   packagesRequiringX = [
     # keep-sorted start
-    "analogueExtra"
     "AnalyzeFMRI"
     "AnnotLists"
-    "asbio"
     "BCA"
-    "biplotbootGUI"
-    "cairoDevice"
-    "cncaGUI"
     "CommunityCorrelogram"
-    "dave"
     "DeducerPlugInExample"
     "DeducerPlugInScaling"
     "DeducerSpatial"
     "DeducerSurvival"
     "DeducerText"
     "Demerelate"
+    "EasyqpcR"
+    "GGEBiplotGUI"
+    "HiveR"
+    "Meth27QC"
+    "OligoSpecificitySystem"
+    "RSurvey"
+    "RandomFields"
+    "RclusTool"
+    "RcmdrPlugin_FuzzyClust"
+    "RcmdrPlugin_IPSUR"
+    "RcmdrPlugin_PcaRobust"
+    "RcmdrPlugin_SCDA"
+    "RcmdrPlugin_SLC"
+    "RcmdrPlugin_coin"
+    "RcmdrPlugin_lfstat"
+    "RcmdrPlugin_plotByGroup"
+    "RcmdrPlugin_pointG"
+    "RcmdrPlugin_sampling"
+    "RcmdrPlugin_steepness"
+    "SOLOMON"
+    "SimpleTable"
+    "SyNet"
+    "TTAinterfaceTrendAnalysis"
+    "VecStatGraphs3D"
+    "analogueExtra"
+    "asbio"
+    "biplotbootGUI"
+    "cairoDevice"
+    "cncaGUI"
+    "dave"
     "diveR"
     "dpa"
     "dynamicGraph"
-    "EasyqpcR"
     "exactLoglinTest"
     "fisheyeR"
     "forams"
     "forensim"
-    "GGEBiplotGUI"
-    "gsubfn"
     "gWidgets2RGtk2"
     "gWidgets2tcltk"
-    "HiveR"
-    "ic50"
+    "gsubfn"
     "iClick"
     "iDynoR"
+    "ic50"
     "iplots"
     "likeLTD"
     "loon"
     "loon_ggplot"
     "loon_shiny"
     "loon_tourr"
-    "Meth27QC"
     "mixsep"
     "multibiplotGUI"
-    "OligoSpecificitySystem"
     "optbdmaeAT"
     "optrcdmaeAT"
     "paleoMAS"
-    "RandomFields"
     "rfviz"
-    "RclusTool"
-    "RcmdrPlugin_coin"
-    "RcmdrPlugin_FuzzyClust"
-    "RcmdrPlugin_IPSUR"
-    "RcmdrPlugin_lfstat"
-    "RcmdrPlugin_PcaRobust"
-    "RcmdrPlugin_plotByGroup"
-    "RcmdrPlugin_pointG"
-    "RcmdrPlugin_sampling"
-    "RcmdrPlugin_SCDA"
-    "RcmdrPlugin_SLC"
-    "RcmdrPlugin_steepness"
     "rich"
-    "RSurvey"
     "simba"
-    "SimpleTable"
-    "SOLOMON"
     "soptdmaeA"
     "strvalidator"
     "stylo"
-    "SyNet"
     "switchboard"
     "tkImgR"
-    "TTAinterfaceTrendAnalysis"
     "twiddler"
     "uHMM"
-    "VecStatGraphs3D"
     # keep-sorted end
   ];
 
   packagesRequiringHome = [
     # keep-sorted start
-    "aroma_affymetrix"
-    "aroma_cn"
-    "aroma_core"
-    "avotrex"
-    "beer"
-    "ceramic"
-    "connections"
-    "covidmx"
-    "ggiraph"
-    "csodata"
+    "ACNE"
+    "APAlyzer"
+    "BAT"
+    "CaDrA"
+    "CoTiMA"
     "DiceView"
-    "facmodTS"
-    "fwtraits"
-    "gasanalyzer"
-    "margaret"
+    "EstMix"
+    "GNOSIS"
     "MSnID"
     "OmnipathR"
-    "orthGS"
-    "pannotator"
-    "precommit"
-    "protGear"
     "PCRA"
+    "PECA"
+    "PKbioanalysis"
     "PSCBS"
-    "iemisc"
-    "ready4"
-    "red"
-    "repmis"
+    "Patterns"
+    "Quartet"
+    "RKorAPClient"
     "R_cache"
     "R_filesets"
-    "RKorAPClient"
     "R_rsp"
-    "salso"
-    "scholar"
-    "SpatialDecon"
-    "stepR"
-    "styler"
-    "tabs"
-    "teal_code"
-    "TreeTools"
-    "TreeSearch"
-    "PKbioanalysis"
-    "ACNE"
-    "APAlyzer"
-    "BAT"
-    "EstMix"
-    "Patterns"
-    "PECA"
-    "Quartet"
+    "Rogue"
     "ShinyQuickStarter"
+    "SpatialDecon"
+    "TBRDist"
     "TIN"
-    "cfdnakit"
-    "CaDrA"
-    "GNOSIS"
     "TotalCopheneticIndex"
     "TreeDist"
+    "TreeSearch"
+    "TreeTools"
+    "aroma_affymetrix"
+    "aroma_cn"
+    "aroma_core"
+    "avotrex"
+    "beer"
     "biocthis"
     "calmate"
+    "ceramic"
+    "cfdnakit"
+    "connections"
+    "covidmx"
+    "csodata"
+    "dataverse"
+    "facmodTS"
     "fgga"
+    "fixest"
     "fulltext"
-    "dataverse"
+    "fwtraits"
+    "gasanalyzer"
+    "ggiraph"
+    "iemisc"
     "immuneSIM"
+    "margaret"
     "mastif"
+    "matlab2r"
+    "orthGS"
+    "pannotator"
+    "paxtoolsr"
+    "pins"
+    "precommit"
+    "protGear"
     "rdss"
+    "ready4"
+    "red"
+    "repmis"
+    "salso"
+    "scholar"
     "shinymeta"
     "shinyobjects"
-    "wppi"
-    "pins"
-    "CoTiMA"
-    "TBRDist"
-    "Rogue"
-    "fixest"
-    "paxtoolsr"
+    "stepR"
+    "styler"
     "systemPipeShiny"
-    "matlab2r"
-    "GNOSIS"
+    "tabs"
+    "teal_code"
+    "wppi"
     # keep-sorted end
   ];
 
   packagesToSkipCheck = [
     # keep-sorted start
+    "CTdata" # tries to connect to ExperimentHub
     "MsDataHub" # tries to connect to ExperimentHub
-    "Rmpi" # tries to run MPI processes
-    "ReactomeContentService4R" # tries to connect to Reactome
     "PhIPData" # tries to download something from a DB
-    "pbdMPI" # tries to run MPI processes
-    "CTdata" # tries to connect to ExperimentHub
-    "rfaRm" # tries to connect to Ebi
-    "data_table" # fails to rename shared library before check
+    "ReactomeContentService4R" # tries to connect to Reactome
+    "Rmpi" # tries to run MPI processes
     "coMethDMR" # tries to connect to ExperimentHub
+    "data_table" # fails to rename shared library before check
     "multiMiR" # tries to connect to DB
+    "pbdMPI" # tries to run MPI processes
+    "rfaRm" # tries to connect to Ebi
     "snapcount" # tries to connect to snaptron.cs.jhu.edu
     # keep-sorted end
   ];
@@ -1831,29 +1830,29 @@ let
   # Packages which cannot be installed due to lack of dependencies or other reasons.
   brokenPackages = [
     # keep-sorted start
-    "av"
-    "NetLogoR"
-    "valse"
-    "HierO"
     "HIBAG"
+    "HierO"
     "HiveR"
+    "NetLogoR"
+    "av"
     "minired" # deprecated on CRAN
+    "valse"
     # keep-sorted end
 
     # Impure network access during build
     # keep-sorted start
     "BulkSignalR"
-    "waddR"
-    "tiledb"
     "switchr"
+    "tiledb"
+    "waddR"
     # keep-sorted end
 
     # ExperimentHub dependents, require net access during build
     # keep-sorted start
+    "CTexploreR"
     "DuoClustering2018"
     "FieldEffectCrc"
     "GenomicDistributionsData"
-    "hpar"
     "HDCytoData"
     "HMP16SData"
     "PANTHER_db"
@@ -1864,16 +1863,16 @@ let
     "benchmarkfdrData2019"
     "bodymapRat"
     "clustifyrdatahub"
-    "CTexploreR"
     "depmap"
     "emtdata"
+    "hpar"
     "metaboliteIDmapping"
     "msigdb"
     "muscData"
+    "nullrangesData"
     "org_Mxanthus_db"
     "scpdata"
     "signatureSearch"
-    "nullrangesData"
     # keep-sorted end
   ];
 
@@ -1886,343 +1885,423 @@ let
       };
     });
 
-    vegan3d = old.vegan3d.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        RGL_USE_NULL = "true";
-      };
-    });
-
-    # it can happen that the major version of arrow-cpp is ahead of the
-    # rPackages.arrow that would be built from CRAN sources; therefore, to avoid
-    # build failures and manual updates of the hash, we use the R source at
-    # the GitHub release state of libarrow (arrow-cpp) in Nixpkgs. This may
-    # not exactly represent the CRAN sources, but because patching of the
-    # CRAN R package is mostly done to meet special CRAN build requirements,
-    # this is a straightforward approach. Example where patching was necessary
-    # -> arrow 14.0.0.2 on CRAN; was lagging behind libarrow release:
-    #   https://github.com/apache/arrow/issues/39698 )
-    arrow = old.arrow.overrideAttrs (attrs: {
-      src = pkgs.arrow-cpp.src;
-      name = "r-arrow-${pkgs.arrow-cpp.version}";
-      prePatch = "cd r";
+    AneuFinder = old.AneuFinder.overrideAttrs (attrs: {
       postPatch = ''
-        patchShebangs configure
+        substituteInPlace src/utility.cpp src/densities.cpp src/loghmm.cpp src/scalehmm.cpp \
+          --replace-fail "Calloc(" "R_Calloc(" \
+          --replace-fail "Free(" "R_Free("
       '';
-      buildInputs = attrs.buildInputs ++ [
-        pkgs.arrow-cpp
-      ];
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
+    BigDataStatMeth = old.BigDataStatMeth.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
     });
 
-    gmapR = old.gmapR.overrideAttrs (attrs: {
+    BiocParallel = old.BiocParallel.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        # Avoid incompatible pointer type error
         NIX_CFLAGS_COMPILE =
           attrs.env.NIX_CFLAGS_COMPILE
-          + " -Wno-implicit-function-declaration -Wno-incompatible-pointer-types";
+          + lib.optionalString stdenv.hostPlatform.isDarwin " -Wno-error=missing-template-arg-list-after-template-kw";
       };
     });
 
-    rvisidata = old.rvisidata.overrideAttrs (attrs: {
+    ChIPXpress = old.ChIPXpress.override { hydraPlatforms = [ ]; };
+
+    ChemmineOB = old.ChemmineOB.overrideAttrs (attrs: {
+      # pkg-config knows openbabel-3 without the .0
+      # Eigen3 is also looked for in the wrong location
+      # pointer was changed in newer version of openbabel:
+      #   https://github.com/openbabel/openbabel/commit/305a6fd3183540e4a8ae1d79d10bf1860e6aa373
       postPatch = ''
-        substituteInPlace R/main.r --replace-fail \
-          "system(\"vd" "system(\"${lib.getBin pkgs.visidata}/bin/vd"
-        substituteInPlace R/tmux.r --replace-fail \
-          "return(\"vd\")" "return(\"${lib.getBin pkgs.visidata}/bin/vd\")"
+        substituteInPlace configure \
+          --replace-fail openbabel-3.0 openbabel-3
+        substituteInPlace src/Makevars.in \
+          --replace-fail "-I/usr/include/eigen3" "-I${pkgs.eigen}/include/eigen3"
+        substituteInPlace src/ChemmineOB.cpp \
+          --replace-fail "obsharedptr<" "std::shared_ptr<"
       '';
+
+      # copied from fastnlo-toolkit:
+      # None of our currently packaged versions of swig are C++17-friendly
+      # Use a workaround from https://github.com/swig/swig/issues/1538
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_COMPILE =
+          (attrs.env.NIX_CFLAGS_COMPILE or "")
+          + lib.optionalString stdenv.hostPlatform.isDarwin " -D_LIBCPP_ENABLE_CXX17_REMOVED_FEATURES";
+      };
     });
 
-    timeless = old.timeless.overrideAttrs (attrs: {
+    Colossus = old.Colossus.overrideAttrs (_: {
+      postPatch = "patchShebangs configure";
+    });
+
+    Cyclops = old.Cyclops.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
-      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
-        src = attrs.src;
-        sourceRoot = "timeless/src/rust";
-        hash = "sha256-5TV7iCzaaFwROfJNO6pvSUbJBzV+wZlU5+ZK4AMT6X0=";
+    });
+
+    FLAMES = old.FLAMES.overrideAttrs (attrs: {
+      patches = [ ./patches/FLAMES.patch ];
+    });
+
+    FlexReg = old.FlexReg.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
       };
 
-      cargoRoot = "src/rust";
+      # consumes a lot of resources in parallel
+      enableParallelBuilding = false;
+    });
 
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.rustPlatform.cargoSetupHook
-        pkgs.cargo
-      ];
+    HilbertVis = old.HilbertVis.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
     });
 
-    trajeR = old.trajeR.overrideAttrs (attrs: {
-      patches = [ ./patches/trajeR.patch ];
+    HilbertVisGUI = old.HilbertVisGUI.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
     });
 
-    RSQLite = old.RSQLite.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    JavaGD = old.JavaGD.overrideAttrs (attrs: {
+      preConfigure = ''
+        export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
+        export JAVA_HOME=${pkgs.jdk}
+      '';
     });
 
-    arcpbf = old.arcpbf.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    MANOR = old.MANOR.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
     });
 
-    fixest = old.fixest.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    ModelMetrics = old.ModelMetrics.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_COMPILE =
+          attrs.env.NIX_CFLAGS_COMPILE + lib.optionalString stdenv.hostPlatform.isDarwin " -fopenmp";
+      };
     });
 
-    arcgisplaces = old.arcgisplaces.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    NGCHM = old.NGCHM.overrideAttrs (attrs: {
+      postPatch = ''
+        substituteInPlace "inst/base.config/conf.d/01-server-protocol-scl.R" \
+          --replace-fail \
+          "/bin/hostname" "${lib.getBin pkgs.hostname}/bin/hostname"
+      '';
     });
 
-    astgrepr = old.astgrepr.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    OpenMx = old.OpenMx.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # needed to avoid "log limit exceeded" on Hydra
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+      };
+      preConfigure = ''
+        patchShebangs configure
+      '';
     });
 
-    cartogramR = old.cartogramR.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    PICS = old.PICS.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
+        substituteInPlace "src/segment.c" \
+        --replace-fail "Calloc" "R_Calloc"
+      '';
     });
 
-    caugi = old.caugi.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    RAppArmor = old.RAppArmor.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LIBAPPARMOR_HOME = pkgs.libapparmor;
+      };
     });
 
-    enderecobr = old.enderecobr.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
+    RBioFormats = old.RBioFormats.overrideAttrs (attrs: {
+      # 1. Never download the jar file
+      # 2. Use jar from pkgs.bftools instead
+      # 3. Break the build if versions don't match
+      propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [ pkgs.bftools ];
+
+      postPatch = ''
+        substituteInPlace "R/zzz.R" \
+          --replace-fail '!file.exists(bf_jar)' 'FALSE' \
+          --replace-fail \
+          '.jpackage(pkg, lib.loc = lib, morePaths = c(jars, bf_jar))' \
+          '.jpackage(pkg, lib.loc = lib, morePaths = union(jars, "${lib.getBin pkgs.bftools}/share/java/bioformats_package.jar"))' \
+          --replace-fail 'bf_jar <-' 'stopifnot(bf_ver == "${pkgs.bftools.version}");bf_jar <-'
+      '';
+
+      # Ensure that bftools version matches that in the package DESCRIPTION
+      preInstall = ''
+        rbf_version="$(sed  -n 's/^BioFormats: //p' DESCRIPTION)"
+        bf_version="${pkgs.bftools.version}"
+        if [ "$rbf_version" != "$bf_version" ]; then
+           echo "BioFormats version mismatch detected!"
+           echo "RBioformats needs: $rbf_version"
+           echo "bftools provides: $bf_version"
+           exit 1
+        fi
+      '';
+    });
+
+    RMySQL = old.RMySQL.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        MYSQL_DIR = "${pkgs.libmysqlclient}";
+        PKGCONFIG_CFLAGS = "-I${pkgs.libmysqlclient.dev}/include/mysql";
+        NIX_CFLAGS_LINK = "-L${pkgs.libmysqlclient}/lib/mysql -lmysqlclient";
+      };
+      preConfigure = ''
+        patchShebangs configure
+      '';
+    });
+
+    ROracle = old.ROracle.overrideAttrs (attrs: {
+      configureFlags = [
+        "--with-oci-lib=${pkgs.oracle-instantclient.lib}/lib"
+        "--with-oci-inc=${pkgs.oracle-instantclient.dev}/include"
       ];
     });
 
-    h3o = old.h3o.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    RPesto = old.RPesto.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
     });
 
-    ironseed = old.ironseed.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    RProtoBuf = old.RProtoBuf.overrideAttrs (attrs: {
+      configureFlags = [ "ac_cv_prog_cxx_cxx11=" ];
     });
 
-    ramr = old.ramr.overrideAttrs (attrs: {
+    RSQLite = old.RSQLite.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    roxigraph = old.roxigraph.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        LIBCLANG_PATH = "${lib.getLib pkgs.libclang}/lib";
-      };
-      postPatch = "patchShebangs configure";
+    RVowpalWabbit = old.RVowpalWabbit.overrideAttrs (attrs: {
+      configureFlags = [
+        "--with-boost=${pkgs.boost.dev}"
+        "--with-boost-libdir=${pkgs.boost.out}/lib"
+      ];
     });
 
-    rshift = old.rshift.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    RandomFieldsUtils = old.RandomFieldsUtils.override {
+      platforms = lib.platforms.x86_64 ++ lib.platforms.x86;
+    };
+
+    Rbwa = old.Rbwa.overrideAttrs (attrs: {
+      # Parallel build cleans up *.o before they can be packed in a library
+      postPatch = ''
+        substituteInPlace src/Makefile --replace-fail \
+          "all:\$(PROG) ../inst/bwa clean" \
+          "all:\$(PROG) ../inst/bwa"
+      '';
     });
 
-    tomledit = old.tomledit.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    RcppArmadillo = old.RcppArmadillo.overrideAttrs (attrs: {
+      patchPhase = "patchShebangs configure";
     });
 
-    ymd = old.ymd.overrideAttrs (attrs: {
+    RcppCGAL = old.RcppCGAL.overrideAttrs (_: {
       postPatch = "patchShebangs configure";
     });
 
-    yaml12 = old.yaml12.overrideAttrs (attrs: {
+    RcppGetconf = old.RcppGetconf.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
     });
 
-    SynExtend = old.SynExtend.overrideAttrs (attrs: {
-      # build might fail due to race condition
-      enableParallelBuilding = false;
+    RcppParallel = old.RcppParallel.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
     });
 
-    orbweaver = old.orbweaver.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
+    Rdisop = old.Rdisop.overrideAttrs (_: {
+      hardeningDisable = [ "format" ];
     });
 
-    xml2 = old.xml2.overrideAttrs (attrs: {
-      preConfigure = ''
-        export LIBXML_INCDIR=${pkgs.libxml2.dev}/include/libxml2
-        patchShebangs configure
-      '';
-    });
+    Rhdf5lib =
+      let
+        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
+          cmakeFlags = attrs.cmakeFlags ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
+          buildInputs = attrs.buildInputs ++ [ pkgs.curl.dev ];
+          postInstall = attrs.postInstall or "" + ''
+            cp src/libhdf5.settings $dev/lib
+          '';
+        });
+      in
+      old.Rhdf5lib.overrideAttrs (attrs: {
+        propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
+          hdf5.dev
+          pkgs.libaec
+        ];
+        patches = [ ./patches/Rhdf5lib.patch ];
+        passthru.hdf5 = hdf5;
+      });
 
-    findpython = old.findpython.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace "R/find_python_cmd.r" \
-          --replace-fail 'python_cmds[which(python_cmds != "")]' \
-          'python_cmds <- c(python_cmds, file.path("${lib.getBin pkgs.python3}", "bin", "python3"))
-           python_cmds[which(python_cmds != "")]'
-      '';
+    Rhisat2 = old.Rhisat2.overrideAttrs (attrs: {
+      enableParallelBuilding = false;
     });
 
-    fcl = old.fcl.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    Rhtslib = old.Rhtslib.overrideAttrs (attrs: {
+      preConfigure = ''
+        substituteInPlace R/zzz.R --replace-fail "-lcurl" "-L${pkgs.curl.out}/lib -lcurl"
+      '';
     });
 
-    fio = old.fio.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    Rmpfr = old.Rmpfr.overrideAttrs (attrs: {
+      configureFlags = [
+        "--with-mpfr-include=${pkgs.mpfr.dev}/include"
+      ];
     });
 
-    alcyon = old.alcyon.overrideAttrs (attrs: {
+    Rmpi = old.Rmpi.overrideAttrs (attrs: {
       configureFlags = [
-        "--enable-force-openmp"
+        "--with-Rmpi-type=OPENMPI"
       ];
     });
 
-    awdb = old.awdb.overrideAttrs (attrs: {
-      postPatch = ''
-        patchShebangs configure
-      '';
-    });
+    Rrdrand = old.Rrdrand.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
 
-    ciflyr = old.ciflyr.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    Rserve = old.Rserve.overrideAttrs (attrs: {
+      patches = [ ./patches/Rserve.patch ];
+      configureFlags = [
+        "--with-server"
+        "--with-client"
+      ];
     });
 
-    clarabel = old.clarabel.overrideAttrs (attrs: {
-      postPatch = ''
-        patchShebangs configure
-      '';
+    SAIGEgds = old.SAIGEgds.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fpermissive";
+      };
     });
 
-    cn_farms = old.cn_farms.overrideAttrs (attrs: {
+    SICtools = old.SICtools.overrideAttrs (attrs: {
       postPatch = ''
-        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
-        substituteInPlace "src/sparse_farms.c" \
-        --replace-fail "Calloc" "R_Calloc" \
-        --replace-fail "Free" "R_Free"
+        substituteInPlace src/Makefile --replace-fail "-lcurses" "-lncurses"
       '';
+      hardeningDisable = [ "format" ];
     });
 
-    datefixR = old.datefixR.overrideAttrs (attrs: {
+    SQLFormatteR = old.SQLFormatteR.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    PICS = old.PICS.overrideAttrs (attrs: {
-      postPatch = ''
-        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
-        substituteInPlace "src/segment.c" \
-        --replace-fail "Calloc" "R_Calloc"
-      '';
+    SamplerCompare = old.SamplerCompare.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        PKG_LIBS = "-L${pkgs.blas}/lib -lblas -L${pkgs.lapack}/lib -llapack";
+      };
     });
 
-    gadjid = old.gadjid.overrideAttrs (attrs: {
+    SpliceWiz = old.SpliceWiz.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    genoCN = old.genoCN.overrideAttrs (attrs: {
-      postPatch = ''
-        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
-        substituteInPlace "src/xCNV.c" \
-        --replace-fail "Calloc" "R_Calloc" \
-        --replace-fail "Free" "R_Free"
-      '';
+    SynExtend = old.SynExtend.overrideAttrs (attrs: {
+      # build might fail due to race condition
+      enableParallelBuilding = false;
     });
 
-    RBioFormats = old.RBioFormats.overrideAttrs (attrs: {
-      # 1. Never download the jar file
-      # 2. Use jar from pkgs.bftools instead
-      # 3. Break the build if versions don't match
-      propagatedBuildInputs = (attrs.propagatedBuildInputs or [ ]) ++ [ pkgs.bftools ];
-
-      postPatch = ''
-        substituteInPlace "R/zzz.R" \
-          --replace-fail '!file.exists(bf_jar)' 'FALSE' \
-          --replace-fail \
-          '.jpackage(pkg, lib.loc = lib, morePaths = c(jars, bf_jar))' \
-          '.jpackage(pkg, lib.loc = lib, morePaths = union(jars, "${lib.getBin pkgs.bftools}/share/java/bioformats_package.jar"))' \
-          --replace-fail 'bf_jar <-' 'stopifnot(bf_ver == "${pkgs.bftools.version}");bf_jar <-'
-      '';
-
-      # Ensure that bftools version matches that in the package DESCRIPTION
-      preInstall = ''
-        rbf_version="$(sed  -n 's/^BioFormats: //p' DESCRIPTION)"
-        bf_version="${pkgs.bftools.version}"
-        if [ "$rbf_version" != "$bf_version" ]; then
-           echo "BioFormats version mismatch detected!"
-           echo "RBioformats needs: $rbf_version"
-           echo "bftools provides: $bf_version"
-           exit 1
-        fi
+    V8 = old.V8.overrideAttrs (attrs: {
+      preConfigure = ''
+        export V8_PKG_CFLAGS="$(pkg-config --cflags v8)";
+        export V8_PKG_LIBS="$(pkg-config --libs v8)";
+        patchShebangs configure
       '';
-    });
 
-    rbm25 = old.rbm25.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+      env = (attrs.env or { }) // {
+        R_MAKEVARS_SITE = lib.optionalString (pkgs.stdenv.system == "aarch64-linux") (
+          pkgs.writeText "Makevars" ''
+            CXX14PICFLAGS = -fPIC
+          ''
+        );
+      };
     });
 
-    socratadata = old.socratadata.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-    });
+    XLConnect =
+      let
+        poi-ooxml-full = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/poi/poi-ooxml-full/5.4.1/poi-ooxml-full-5.4.1.jar";
+          hash = "sha256-xRsFFlXVjXTV64nn03NscFLCV09Dx52wyKg60hb23Tc=";
+        };
+        poi-ooxml = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/poi/poi-ooxml/5.4.1/poi-ooxml-5.4.1.jar";
+          hash = "sha256-/SAMnm901wQWCpfp1SBBmV7YdDlFRTAAHt2SBojxn1M=";
+        };
+        poi = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/poi/poi/5.4.1/poi-5.4.1.jar";
+          hash = "sha256-2lq/QtpGBMWnvKOJVq9unW8ZbZttTLfqvuT0gLWA1QU=";
+        };
+        commons-compress = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-compress/1.27.1/commons-compress-1.27.1.jar";
+          hash = "sha256-KT2A9UtTa3QJXc1+o88KKbv8NAJRkoEzJJX0Qg03DRY=";
+        };
+        commons-lang3 = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-lang3/3.16.0/commons-lang3-3.16.0.jar";
+          hash = "sha256-CHCd101gK3Bc5AF9JlRCEAVqS6WD1bIMCTc0Bv56APg=";
+        };
+        xmlbeans = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/xmlbeans/xmlbeans/5.3.0/xmlbeans-5.3.0.jar";
+          hash = "sha256-bMado7TTW4PF5HfNTauiBORBCYM+NK8rmoosh4gomRc=";
+        };
+        commons-collections4 = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-collections4/4.4/commons-collections4-4.4.jar";
+          hash = "sha256-Hfi5QwtcjtFD14FeQD4z71NxskAKrb6b2giDdi4IRtE=";
+        };
+        commons-math3 = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-math3/3.6.1/commons-math3-3.6.1.jar";
+          hash = "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=";
+        };
+        log4j-api = fetchurl {
+          url = "https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-api/2.24.3/log4j-api-2.24.3.jar";
+          hash = "sha256-W0oKDNDnUd7UMcFiRCvb3VMyjR+Lsrrl/Bu+7g9m2A8=";
+        };
+        commons-codec = fetchurl {
+          url = "https://repo1.maven.org/maven2/commons-codec/commons-codec/1.18.0/commons-codec-1.18.0.jar";
+          hash = "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=";
+        };
+        commons-io = fetchurl {
+          url = "https://repo1.maven.org/maven2/commons-io/commons-io/2.18.0/commons-io-2.18.0.jar";
+          hash = "sha256-88oPjWPEDiOlbVQQHGDV7e4Ta0LYS/uFvHljCTEJz4s=";
+        };
+        SparseBitSet = fetchurl {
+          url = "https://repo1.maven.org/maven2/com/zaxxer/SparseBitSet/1.3/SparseBitSet-1.3.jar";
+          hash = "sha256-92uFrbDAByGuJnt8/eTaf3HTEhzCFgyfwAwMifjFPIo=";
+        };
+      in
+      old.XLConnect.overrideAttrs (attrs: {
+        preConfigure = ''
+          cp ${poi-ooxml-full} inst/java/poi-ooxml-full-5.4.1.jar
+          cp ${poi-ooxml} inst/java/poi-ooxml-5.4.1.jar
+          cp ${poi} inst/java/poi-5.4.1.jar
+          cp ${commons-compress} inst/java/commons-compress-1.27.1.jar
+          cp ${commons-lang3} inst/java/commons-lang3-3.16.0.jar
+          cp ${xmlbeans} inst/java/xmlbeans-5.3.0.jar
+          cp ${commons-collections4} inst/java/commons-collections4-4.4.jar
+          cp ${commons-math3} inst/java/commons-math3-3.6.1.jar
+          cp ${log4j-api} inst/java/log4j-api-2.24.3.jar
+          cp ${commons-codec} inst/java/commons-codec-1.18.0.jar
+          cp ${commons-io} inst/java/commons-io-2.18.0.jar
+          cp ${SparseBitSet} inst/java/SparseBitSet-1.3.jar
+        '';
 
-    SQLFormatteR = old.SQLFormatteR.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-    });
+        postPatch = ''
+          substituteInPlace R/onLoad.R \
+            --replace-fail 'system2("java",' 'system2("${lib.getExe pkgs.jre_headless}",'
 
-    tok = old.tok.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-    });
+          # Misleading startup message, JARs are downloaded at build-time
+          substituteInPlace R/onAttach.R \
+            --replace-fail 'if(file.exists(file.path(libname, pkgname, ".fail"))){' 'if(FALSE){'
+        '';
+      });
 
-    trigger = old.trigger.overrideAttrs (attrs: {
-      postPatch = ''
-        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
-        substituteInPlace "src/trigger.c" \
-        --replace-fail "Calloc" "R_Calloc" \
-        --replace-fail "Free" "R_Free"
+    acs = old.acs.overrideAttrs (attrs: {
+      preConfigure = ''
+        patchShebangs configure
       '';
     });
 
-    unsum = old.unsum.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-    });
-
-    rzmq = old.rzmq.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
+    alcyon = old.alcyon.overrideAttrs (attrs: {
+      configureFlags = [
+        "--enable-force-openmp"
+      ];
     });
 
-    nanoparquet = old.nanoparquet.overrideAttrs (attrs: {
+    arcgisgeocode = old.arcgisgeocode.overrideAttrs (_: {
       postPatch = "patchShebangs configure";
     });
 
-    nanonext = old.nanonext.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        NIX_LDFLAGS = "-lnng -lmbedtls -lmbedx509 -lmbedcrypto";
-      };
-    });
-
-    clustermq = old.clustermq.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
-    });
-
-    curl = old.curl.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
-    });
-
-    Cyclops = old.Cyclops.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
-    });
-
-    RcppParallel = old.RcppParallel.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
-    });
-
-    Colossus = old.Colossus.overrideAttrs (_: {
+    arcgisplaces = old.arcgisplaces.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
@@ -2230,105 +2309,105 @@ let
       postPatch = "patchShebangs configure";
     });
 
-    arcgisgeocode = old.arcgisgeocode.overrideAttrs (_: {
-      postPatch = "patchShebangs configure";
-    });
-
-    gmailr = old.gmailr.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-    });
-
-    prqlr = old.prqlr.overrideAttrs (attrs: {
+    arcpbf = old.arcpbf.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    pingr = old.pingr.overrideAttrs (_: {
-      postPatch = "patchShebangs configure";
+    # it can happen that the major version of arrow-cpp is ahead of the
+    # rPackages.arrow that would be built from CRAN sources; therefore, to avoid
+    # build failures and manual updates of the hash, we use the R source at
+    # the GitHub release state of libarrow (arrow-cpp) in Nixpkgs. This may
+    # not exactly represent the CRAN sources, but because patching of the
+    # CRAN R package is mostly done to meet special CRAN build requirements,
+    # this is a straightforward approach. Example where patching was necessary
+    # -> arrow 14.0.0.2 on CRAN; was lagging behind libarrow release:
+    #   https://github.com/apache/arrow/issues/39698 )
+    arrow = old.arrow.overrideAttrs (attrs: {
+      src = pkgs.arrow-cpp.src;
+      name = "r-arrow-${pkgs.arrow-cpp.version}";
+      prePatch = "cd r";
+      postPatch = ''
+        patchShebangs configure
+      '';
+      buildInputs = attrs.buildInputs ++ [
+        pkgs.arrow-cpp
+      ];
     });
 
-    heck = old.heck.overrideAttrs (attrs: {
+    astgrepr = old.astgrepr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    surtvep = old.surtvep.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    awdb = old.awdb.overrideAttrs (attrs: {
+      postPatch = ''
+        patchShebangs configure
+      '';
     });
 
-    rtiktoken = old.rtiktoken.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
-      nativeBuildInputs = attrs.nativeBuildInputs ++ [
-        pkgs.cargo
-        pkgs.rustc
-      ];
+    b32 = old.b32.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
     });
 
-    waysign = old.waysign.overrideAttrs (attrs: {
+    b64 = old.b64.overrideAttrs (attrs: {
+      nativeBuildInputs =
+        with pkgs;
+        [
+          cargo
+          rustc
+        ]
+        ++ attrs.nativeBuildInputs;
       postPatch = "patchShebangs configure";
     });
 
-    purrr = old.purrr.overrideAttrs (attrs: {
-      patchPhase = "patchShebangs configure";
-    });
-
-    tergo = old.tergo.overrideAttrs (attrs: {
-      patchPhase = "patchShebangs configure";
+    bigPLSR = old.bigPLSR.overrideAttrs (_: {
+      preConfigure = "patchShebangs configure";
     });
 
-    luajr = old.luajr.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
+    cartogramR = old.cartogramR.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    otelsdk = old.otelsdk.overrideAttrs (attrs: {
+    caugi = old.caugi.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    RcppArmadillo = old.RcppArmadillo.overrideAttrs (attrs: {
-      patchPhase = "patchShebangs configure";
-    });
-
-    RcppGetconf = old.RcppGetconf.overrideAttrs (attrs: {
+    ciflyr = old.ciflyr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    SpliceWiz = old.SpliceWiz.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    cisPath = old.cisPath.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
     });
 
-    xactonomial = old.xactonomial.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    clarabel = old.clarabel.overrideAttrs (attrs: {
+      postPatch = ''
+        patchShebangs configure
+      '';
     });
 
-    zoomerjoin = old.zoomerjoin.overrideAttrs (attrs: {
-      nativeBuildInputs = [
-        pkgs.cargo
-        pkgs.rustc
-      ]
-      ++ attrs.nativeBuildInputs;
-      postPatch = "patchShebangs configure";
+    clustermq = old.clustermq.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
     });
 
-    AneuFinder = old.AneuFinder.overrideAttrs (attrs: {
+    cn_farms = old.cn_farms.overrideAttrs (attrs: {
       postPatch = ''
-        substituteInPlace src/utility.cpp src/densities.cpp src/loghmm.cpp src/scalehmm.cpp \
-          --replace-fail "Calloc(" "R_Calloc(" \
-          --replace-fail "Free(" "R_Free("
+        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
+        substituteInPlace "src/sparse_farms.c" \
+        --replace-fail "Calloc" "R_Calloc" \
+        --replace-fail "Free" "R_Free"
       '';
     });
 
-    b64 = old.b64.overrideAttrs (attrs: {
-      nativeBuildInputs =
-        with pkgs;
-        [
-          cargo
-          rustc
-        ]
-        ++ attrs.nativeBuildInputs;
-      postPatch = "patchShebangs configure";
+    covidsymptom = old.covidsymptom.overrideAttrs (attrs: {
+      preConfigure = "rm R/covidsymptomdata.R";
     });
 
-    ocf = old.ocf.overrideAttrs (attrs: {
-      postPatch = "patchShebangs configure";
+    cubature = old.cubature.overrideAttrs (attrs: {
+      enableParallelBuilding = false;
+    });
+
+    curl = old.curl.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
     });
 
     data_table = old.data_table.overrideAttrs (attrs: {
@@ -2338,43 +2417,25 @@ let
       patchPhase = "patchShebangs configure";
     });
 
-    cisPath = old.cisPath.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
-    });
-
-    harbinger = old.harbinger.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        LC_ALL = "en_US.UTF-8";
-      };
-    });
-
-    HilbertVis = old.HilbertVis.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
-    });
-
-    HilbertVisGUI = old.HilbertVisGUI.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
-    });
-
-    libdeflate = old.libdeflate.overrideAttrs (attrs: {
+    datefixR = old.datefixR.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
     });
 
-    MANOR = old.MANOR.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
-    });
-
-    rGADEM = old.rGADEM.overrideAttrs (attrs: {
-      hardeningDisable = [ "format" ];
-    });
+    dbarts = old.dbarts.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
 
-    rsgeo = old.rsgeo.overrideAttrs (attrs: {
-      nativeBuildInputs = [ pkgs.cargo ] ++ attrs.nativeBuildInputs;
-      postPatch = "patchShebangs configure";
+    devEMF = old.devEMF.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_LINK = "-L${pkgs.libxft.out}/lib -lXft";
+        NIX_LDFLAGS = "-lX11";
+      };
     });
 
-    instantiate = old.instantiate.overrideAttrs (attrs: {
+    enderecobr = old.enderecobr.overrideAttrs (attrs: {
       postPatch = "patchShebangs configure";
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [
+        pkgs.cargo
+        pkgs.rustc
+      ];
     });
 
     exifr = old.exifr.overrideAttrs (attrs: {
@@ -2387,168 +2448,123 @@ let
                  options(
                      exifr.perlpath = \"${lib.getBin pkgs.perl}/bin/perl\",
                      exifr.exiftoolcommand = \"${lib.getBin pkgs.exiftool}/bin/exiftool\"
-                 )"
-        done
-      '';
-    });
-
-    NGCHM = old.NGCHM.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace "inst/base.config/conf.d/01-server-protocol-scl.R" \
-          --replace-fail \
-          "/bin/hostname" "${lib.getBin pkgs.hostname}/bin/hostname"
-      '';
-    });
-
-    metahdep = old.metahdep.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        # Avoid incompatible pointer type error
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-int-conversion";
-      };
+                 )"
+        done
+      '';
     });
 
-    ModelMetrics = old.ModelMetrics.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE =
-          attrs.env.NIX_CFLAGS_COMPILE + lib.optionalString stdenv.hostPlatform.isDarwin " -fopenmp";
-      };
+    fcl = old.fcl.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    rawrr = old.rawrr.overrideAttrs (attrs: {
+    findpython = old.findpython.overrideAttrs (attrs: {
       postPatch = ''
-        substituteInPlace "R/zzz.R" "R/dotNetAssembly.R" --replace-warn \
-          "Sys.which('mono')" "'${lib.getBin pkgs.mono}/bin/mono'"
-
-        substituteInPlace "R/dotNetAssembly.R" --replace-warn \
-          "Sys.which(\"xbuild\")" "\"${lib.getBin pkgs.mono}/bin/xbuild\""
-
-        substituteInPlace "R/dotNetAssembly.R" --replace-warn \
-          "cmd <- ifelse(Sys.which(\"msbuild\") != \"\", \"msbuild\", \"xbuild\")" \
-          "cmd <- \"${lib.getBin pkgs.mono}/bin/xbuild\""
-
-        substituteInPlace "R/rawrr.R" --replace-warn \
-          "Sys.which(\"mono\")" "\"${lib.getBin pkgs.mono}/bin/mono\""
+        substituteInPlace "R/find_python_cmd.r" \
+          --replace-fail 'python_cmds[which(python_cmds != "")]' \
+          'python_cmds <- c(python_cmds, file.path("${lib.getBin pkgs.python3}", "bin", "python3"))
+           python_cmds[which(python_cmds != "")]'
       '';
     });
 
-    rpf = old.rpf.overrideAttrs (attrs: {
-      patchPhase = "patchShebangs configure";
+    fio = old.fio.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    rJava = old.rJava.overrideAttrs (attrs: {
-      preConfigure = ''
-        export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
-        export JAVA_HOME=${pkgs.jdk}
-        substituteInPlace R/zzz.R.in \
-          --replace-fail ".onLoad <- function(libname, pkgname) {" \
-            ".onLoad <- function(libname, pkgname) {
-             Sys.setenv(\"JAVA_HOME\" = Sys.getenv(\"JAVA_HOME\", unset = \"${pkgs.jdk}\"))"
-      '';
+    fixest = old.fixest.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    RProtoBuf = old.RProtoBuf.overrideAttrs (attrs: {
-      configureFlags = [ "ac_cv_prog_cxx_cxx11=" ];
+    float = old.float.overrideAttrs (attrs: {
+      enableParallelBuilding = false;
     });
 
-    JavaGD = old.JavaGD.overrideAttrs (attrs: {
-      preConfigure = ''
-        export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
-        export JAVA_HOME=${pkgs.jdk}
-      '';
+    flowClust = old.flowClust.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
+
+    gadjid = old.gadjid.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    jqr = old.jqr.overrideAttrs (attrs: {
+    gdtools = old.gdtools.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
       '';
+      env = (attrs.env or { }) // {
+        NIX_LDFLAGS = "-lfontconfig -lfreetype";
+      };
     });
 
-    pbdZMQ = old.pbdZMQ.overrideAttrs (attrs: {
-      postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-        for file in R/*.{r,r.in}; do
-            sed -i 's#system("which \(\w\+\)"[^)]*)#"${pkgs.cctools}/bin/\1"#g' $file
-        done
-      '';
-    });
-
-    quarto = old.quarto.overrideAttrs (attrs: {
-      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.quarto ];
+    genoCN = old.genoCN.overrideAttrs (attrs: {
       postPatch = ''
-        substituteInPlace "R/quarto.R" \
-          --replace-fail "Sys.getenv(\"QUARTO_PATH\", unset = NA_character_)" "Sys.getenv(\"QUARTO_PATH\", unset = '${lib.getBin pkgs.quarto}/bin/quarto')"
+        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
+        substituteInPlace "src/xCNV.c" \
+        --replace-fail "Calloc" "R_Calloc" \
+        --replace-fail "Free" "R_Free"
       '';
     });
 
-    Rhisat2 = old.Rhisat2.overrideAttrs (attrs: {
-      enableParallelBuilding = false;
-    });
-
-    s2 = old.s2.overrideAttrs (attrs: {
-      preConfigure = ''
-        substituteInPlace "configure" \
-          --replace-fail "absl_s2" "absl_flags absl_check"
-      '';
+    geojsonio = old.geojsonio.overrideAttrs (attrs: {
+      buildInputs = [ cacert ] ++ attrs.buildInputs;
     });
 
-    Rmpi = old.Rmpi.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-Rmpi-type=OPENMPI"
-      ];
+    geomorph = old.geomorph.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        RGL_USE_NULL = "true";
+      };
     });
 
-    Rmpfr = old.Rmpfr.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-mpfr-include=${pkgs.mpfr.dev}/include"
-      ];
-    });
+    gifski = old.gifski.overrideAttrs (attrs: {
+      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
+        src = attrs.src;
+        sourceRoot = "gifski/src/myrustlib";
+        hash = "sha256-yz6M3qDQPfT0HJHyK2wgzgl5sBh7EmdJ5zW8SJkk+wY=";
+      };
 
-    covidsymptom = old.covidsymptom.overrideAttrs (attrs: {
-      preConfigure = "rm R/covidsymptomdata.R";
-    });
+      cargoRoot = "src/myrustlib";
 
-    cubature = old.cubature.overrideAttrs (attrs: {
-      enableParallelBuilding = false;
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [
+        pkgs.rustPlatform.cargoSetupHook
+        pkgs.cargo
+        pkgs.rustc
+      ];
     });
 
-    RVowpalWabbit = old.RVowpalWabbit.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-boost=${pkgs.boost.dev}"
-        "--with-boost-libdir=${pkgs.boost.out}/lib"
-      ];
+    gmailr = old.gmailr.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    RAppArmor = old.RAppArmor.overrideAttrs (attrs: {
+    gmapR = old.gmapR.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        LIBAPPARMOR_HOME = pkgs.libapparmor;
+        # Avoid incompatible pointer type error
+        NIX_CFLAGS_COMPILE =
+          attrs.env.NIX_CFLAGS_COMPILE
+          + " -Wno-implicit-function-declaration -Wno-incompatible-pointer-types";
       };
     });
 
-    # Append cargo path to path variable
-    # This will provide cargo in case it's not set by the user
-    rextendr = old.rextendr.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace R/zzz.R --replace-fail \
-          ".onLoad <- function(...) {" \
-          '.onLoad <- function(...) {
-           Sys.setenv(PATH = paste0(Sys.getenv("PATH"), ":${lib.getBin pkgs.cargo}/bin"))'
-      '';
+    gpuMagic = old.gpuMagic.overrideAttrs (_: {
+      hardeningDisable = [ "format" ];
     });
 
-    RMySQL = old.RMySQL.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        MYSQL_DIR = "${pkgs.libmysqlclient}";
-        PKGCONFIG_CFLAGS = "-I${pkgs.libmysqlclient.dev}/include/mysql";
-        NIX_CFLAGS_LINK = "-L${pkgs.libmysqlclient}/lib/mysql -lmysqlclient";
-      };
+    h2o = old.h2o.overrideAttrs (attrs: {
       preConfigure = ''
-        patchShebangs configure
+        # prevent download of jar file during install and postpone to first use
+        sed -i '/downloadJar()/d' R/zzz.R
+
+        # during runtime the package directory is not writable as it's in the
+        # nix store, so store the jar in the user's cache directory instead
+        substituteInPlace R/connection.R --replace-fail \
+          'dest_file <- file.path(dest_folder, "h2o.jar")' \
+          'dest_file <- file.path("~/.cache/", "h2o.jar")'
       '';
     });
 
-    devEMF = old.devEMF.overrideAttrs (attrs: {
+    h3o = old.h3o.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
+    harbinger = old.harbinger.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_LINK = "-L${pkgs.libxft.out}/lib -lXft";
-        NIX_LDFLAGS = "-lX11";
+        LC_ALL = "en_US.UTF-8";
       };
     });
 
@@ -2556,110 +2572,186 @@ let
       buildInputs = attrs.buildInputs ++ [ new.Rhdf5lib.hdf5 ];
     });
 
-    slfm = old.slfm.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        PKG_LIBS = "-L${pkgs.blas}/lib -lblas -L${pkgs.lapack}/lib -llapack";
-      };
+    heck = old.heck.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    SamplerCompare = old.SamplerCompare.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        PKG_LIBS = "-L${pkgs.blas}/lib -lblas -L${pkgs.lapack}/lib -llapack";
-      };
+    httpuv = old.httpuv.overrideAttrs (_: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
     });
 
-    FLAMES = old.FLAMES.overrideAttrs (attrs: {
-      patches = [ ./patches/FLAMES.patch ];
+    httr2 = old.httr2.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
     });
 
-    openssl = old.openssl.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
-        PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
-      };
+    ijtiff = old.ijtiff.overrideAttrs (_: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
     });
 
-    websocket = old.websocket.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
-        PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
-      };
+    immunotation =
+      let
+        MHC41alleleList = fetchurl {
+          url = "https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list";
+          hash = "sha256-CRZ+0uHzcq5zK5eONucAChXIXO8tnq5sSEAS80Z7jhg=";
+        };
+
+        MHCII40alleleList = fetchurl {
+          url = "https://services.healthtech.dtu.dk/services/NetMHCIIpan-4.0/alleles_name.list";
+          hash = "sha256-K4Ic2NUs3P4IkvOODwZ0c4Yh8caex5Ih0uO5jXRHp40=";
+        };
+
+        # List of valid countries, regions and ethnic groups
+        # The original page is changing a bit every day, but the relevant
+        # content does not. Use archive.org to get a stable snapshot.
+        # It can be updated from time to time, or when the package becomes
+        # deficient. This may be difficult to know.
+        # Update the snapshot date, and add id_ after it, as described here:
+        # https://web.archive.org/web/20130806040521/http://faq.web.archive.org/page-without-wayback-code/
+        validGeographics = fetchurl {
+          url = "https://web.archive.org/web/20240418194005id_/http://www.allelefrequencies.net/hla6006a.asp";
+          hash = "sha256-m7Wkmh/cPxeqn94LwoznIh+fcFXskmSGErUYj6kTqak=";
+        };
+      in
+      old.immunotation.overrideAttrs (attrs: {
+        patches = [ ./patches/immunotation.patch ];
+        postPatch = ''
+          substituteInPlace "R/external_resources_input.R" --replace-fail \
+            "nix-NetMHCpan-4.1-allele-list" ${MHC41alleleList}
+
+          substituteInPlace "R/external_resources_input.R" --replace-fail \
+            "nix-NETMHCIIpan-4.0-alleles-name-list" ${MHCII40alleleList}
+
+          substituteInPlace "R/AFND_interface.R" --replace-fail \
+            "nix-valid-geographics" ${validGeographics}
+        '';
+      });
+
+    instantiate = old.instantiate.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    Rserve = old.Rserve.overrideAttrs (attrs: {
-      patches = [ ./patches/Rserve.patch ];
-      configureFlags = [
-        "--with-server"
-        "--with-client"
-      ];
+    ironseed = old.ironseed.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    universalmotif = old.universalmotif.overrideAttrs (attrs: {
-      patches = [ ./patches/universalmotif.patch ];
+    iscream = old.iscream.overrideAttrs (attrs: {
+      # https://huishenlab.github.io/iscream/articles/htslib.html
+      # Rhtslib (in LinkingTo) is not needed if we provide a proper htslib
+      propagatedBuildInputs =
+        builtins.filter (el: el != pkgs.rPackages.Rhtslib) attrs.propagatedBuildInputs
+        ++ [ pkgs.htslib ];
     });
 
-    V8 = old.V8.overrideAttrs (attrs: {
+    jqr = old.jqr.overrideAttrs (attrs: {
       preConfigure = ''
-        export V8_PKG_CFLAGS="$(pkg-config --cflags v8)";
-        export V8_PKG_LIBS="$(pkg-config --libs v8)";
         patchShebangs configure
       '';
-
-      env = (attrs.env or { }) // {
-        R_MAKEVARS_SITE = lib.optionalString (pkgs.stdenv.system == "aarch64-linux") (
-          pkgs.writeText "Makevars" ''
-            CXX14PICFLAGS = -fPIC
-          ''
-        );
-      };
     });
 
-    acs = old.acs.overrideAttrs (attrs: {
+    keyring = old.keyring.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
       '';
     });
 
-    gdtools = old.gdtools.overrideAttrs (attrs: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
-      env = (attrs.env or { }) // {
-        NIX_LDFLAGS = "-lfontconfig -lfreetype";
-      };
+    libdeflate = old.libdeflate.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    magick = old.magick.overrideAttrs (attrs: {
+    libgeos = old.libgeos.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
       '';
     });
 
-    libgeos = old.libgeos.overrideAttrs (attrs: {
-      preConfigure = ''
+    littler = old.littler.overrideAttrs (
+      attrs: with pkgs; {
+        buildInputs = [
+          pcre
+          xz
+          zlib
+          bzip2
+          icu
+          which
+          zstd.dev
+        ]
+        ++ attrs.buildInputs;
+        postInstall = ''
+          install -d $out/bin $out/share/man/man1
+          ln -s ../library/littler/bin/r $out/bin/r
+          ln -s ../library/littler/bin/r $out/bin/lr
+          ln -s ../../../library/littler/man-page/r.1 $out/share/man/man1
+          # these won't run without special provisions, so better remove them
+          rm -r $out/library/littler/script-tests
+        '';
+      }
+    );
+
+    lpsymphony = old.lpsymphony.overrideAttrs (attrs: {
+      postPatch = ''
+        substituteInPlace configure \
+          --replace-fail '--libs SYMPHONY' '--libs symphony' \
+          --replace-fail '--cflags SYMPHONY' '--cflags symphony'
         patchShebangs configure
       '';
     });
 
-    protolite = old.protolite.overrideAttrs (attrs: {
+    luajr = old.luajr.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
+      postPatch = "patchShebangs configure";
+    });
+
+    magick = old.magick.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
       '';
     });
 
-    rgoslin = old.rgoslin.overrideAttrs (attrs: {
-      enableParallelBuilding = false;
+    metahdep = old.metahdep.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        # Avoid incompatible pointer type error
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-int-conversion";
+      };
     });
 
-    rpanel = old.rpanel.overrideAttrs (attrs: {
+    mongolite = old.mongolite.overrideAttrs (attrs: {
       preConfigure = ''
-        export TCLLIBPATH="${pkgs.tclPackages.bwidget}/lib/bwidget${pkgs.tclPackages.bwidget.version}"
+        patchShebangs configure
       '';
       env = (attrs.env or { }) // {
-        TCLLIBPATH = "${pkgs.tclPackages.bwidget}/lib/bwidget${pkgs.tclPackages.bwidget.version}";
+        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include -I${pkgs.cyrus_sasl.dev}/include -I${pkgs.zlib.dev}/include";
+        PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -L${pkgs.cyrus_sasl.out}/lib -L${pkgs.zlib.out}/lib -lssl -lcrypto -lsasl2 -lz";
+      };
+    });
+
+    nanonext = old.nanonext.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_LDFLAGS = "-lnng -lmbedtls -lmbedx509 -lmbedcrypto";
       };
     });
 
+    nanoparquet = old.nanoparquet.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
+    nearfar =
+      let
+        angrist = fetchurl {
+          url = "https://raw.githubusercontent.com/joerigdon/nearfar/master/angrist.csv";
+          hash = "sha256-lb+HMHnRGonc26merFGB0B7Vk1Lk+sIJlay+JtQC8m4=";
+        };
+      in
+      old.nearfar.overrideAttrs (attrs: {
+        postPatch = ''
+          substituteInPlace "R/nearfar.R" --replace-fail \
+           'url("https://raw.githubusercontent.com/joerigdon/nearfar/master/angrist.csv")'  '"${angrist}"'
+        '';
+      });
+
     networkscaleup = old.networkscaleup.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
@@ -2670,14 +2762,8 @@ let
       enableParallelBuilding = false;
     });
 
-    OpenMx = old.OpenMx.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        # needed to avoid "log limit exceeded" on Hydra
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
-      };
-      preConfigure = ''
-        patchShebangs configure
-      '';
+    ocf = old.ocf.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
     odbc = old.odbc.overrideAttrs (attrs: {
@@ -2686,329 +2772,280 @@ let
       '';
     });
 
-    x13binary = old.x13binary.overrideAttrs (attrs: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
+    oligo = old.oligo.overrideAttrs (_: {
+      hardeningDisable = [ "format" ];
     });
 
-    FlexReg = old.FlexReg.overrideAttrs (attrs: {
+    opencv =
+      let
+        opencvGtk = pkgs.opencv.override (old: {
+          enableGtk2 = true;
+        });
+      in
+      old.opencv.overrideAttrs (attrs: {
+        buildInputs = attrs.buildInputs ++ [ opencvGtk ];
+      });
+
+    openssl = old.openssl.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        # needed to avoid "log limit exceeded" on Hydra
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -Wno-ignored-attributes";
+        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
+        PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
       };
+    });
 
-      # consumes a lot of resources in parallel
-      enableParallelBuilding = false;
+    orbweaver = old.orbweaver.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [
+        pkgs.cargo
+        pkgs.rustc
+      ];
     });
 
-    geojsonio = old.geojsonio.overrideAttrs (attrs: {
-      buildInputs = [ cacert ] ++ attrs.buildInputs;
+    otelsdk = old.otelsdk.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    float = old.float.overrideAttrs (attrs: {
-      enableParallelBuilding = false;
+    pak = old.pak.overrideAttrs (attrs: {
+      preConfigure = ''
+        patchShebangs configure
+        patchShebangs src/library/curl/configure
+        patchShebangs src/library/keyring/configure
+        patchShebangs src/library/pkgdepends/configure
+        patchShebangs src/library/ps/configure
+        patchShebangs src/library/tsitter/configure
+        patchShebangs src/library/tstoml/configure
+      '';
     });
 
-    redatamx = old.redatamx.overrideAttrs (attrs: {
-      preConfigure =
-        let
-          redatam-core = pkgs.fetchzip {
-            url = "https://redatam-core.s3.us-west-2.amazonaws.com/core-dev/linux/redatamx-core-linux-20241222.zip";
-            hash = "sha256-CagDpv7v5fj/NgaC5fmYc5UuKuBVlT3gauH2ItVnIIY=";
-          };
-        in
-        ''
-          mkdir -p ./inst/redengine/
-          cp ${redatam-core}/lib/libredengine-1.0.0-rc2.so ./inst/redengine/libredengine-1.0.0-rc2.so
-        '';
+    pbdZMQ = old.pbdZMQ.overrideAttrs (attrs: {
+      postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+        for file in R/*.{r,r.in}; do
+            sed -i 's#system("which \(\w\+\)"[^)]*)#"${pkgs.cctools}/bin/\1"#g' $file
+        done
+      '';
     });
 
-    XLConnect =
-      let
-        poi-ooxml-full = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/poi/poi-ooxml-full/5.4.1/poi-ooxml-full-5.4.1.jar";
-          hash = "sha256-xRsFFlXVjXTV64nn03NscFLCV09Dx52wyKg60hb23Tc=";
-        };
-        poi-ooxml = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/poi/poi-ooxml/5.4.1/poi-ooxml-5.4.1.jar";
-          hash = "sha256-/SAMnm901wQWCpfp1SBBmV7YdDlFRTAAHt2SBojxn1M=";
-        };
-        poi = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/poi/poi/5.4.1/poi-5.4.1.jar";
-          hash = "sha256-2lq/QtpGBMWnvKOJVq9unW8ZbZttTLfqvuT0gLWA1QU=";
-        };
-        commons-compress = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-compress/1.27.1/commons-compress-1.27.1.jar";
-          hash = "sha256-KT2A9UtTa3QJXc1+o88KKbv8NAJRkoEzJJX0Qg03DRY=";
-        };
-        commons-lang3 = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-lang3/3.16.0/commons-lang3-3.16.0.jar";
-          hash = "sha256-CHCd101gK3Bc5AF9JlRCEAVqS6WD1bIMCTc0Bv56APg=";
-        };
-        xmlbeans = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/xmlbeans/xmlbeans/5.3.0/xmlbeans-5.3.0.jar";
-          hash = "sha256-bMado7TTW4PF5HfNTauiBORBCYM+NK8rmoosh4gomRc=";
-        };
-        commons-collections4 = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-collections4/4.4/commons-collections4-4.4.jar";
-          hash = "sha256-Hfi5QwtcjtFD14FeQD4z71NxskAKrb6b2giDdi4IRtE=";
-        };
-        commons-math3 = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/commons/commons-math3/3.6.1/commons-math3-3.6.1.jar";
-          hash = "sha256-HlbXsFjSi2Wr0la4RY44hbZ0wdWI+kPNfRy7nH7yswg=";
-        };
-        log4j-api = fetchurl {
-          url = "https://repo1.maven.org/maven2/org/apache/logging/log4j/log4j-api/2.24.3/log4j-api-2.24.3.jar";
-          hash = "sha256-W0oKDNDnUd7UMcFiRCvb3VMyjR+Lsrrl/Bu+7g9m2A8=";
-        };
-        commons-codec = fetchurl {
-          url = "https://repo1.maven.org/maven2/commons-codec/commons-codec/1.18.0/commons-codec-1.18.0.jar";
-          hash = "sha256-ugBfMEzvkqPe3iSjitWsm4r8zw2PdYOdbBM4Y0z39uQ=";
-        };
-        commons-io = fetchurl {
-          url = "https://repo1.maven.org/maven2/commons-io/commons-io/2.18.0/commons-io-2.18.0.jar";
-          hash = "sha256-88oPjWPEDiOlbVQQHGDV7e4Ta0LYS/uFvHljCTEJz4s=";
-        };
-        SparseBitSet = fetchurl {
-          url = "https://repo1.maven.org/maven2/com/zaxxer/SparseBitSet/1.3/SparseBitSet-1.3.jar";
-          hash = "sha256-92uFrbDAByGuJnt8/eTaf3HTEhzCFgyfwAwMifjFPIo=";
-        };
-      in
-      old.XLConnect.overrideAttrs (attrs: {
-        preConfigure = ''
-          cp ${poi-ooxml-full} inst/java/poi-ooxml-full-5.4.1.jar
-          cp ${poi-ooxml} inst/java/poi-ooxml-5.4.1.jar
-          cp ${poi} inst/java/poi-5.4.1.jar
-          cp ${commons-compress} inst/java/commons-compress-1.27.1.jar
-          cp ${commons-lang3} inst/java/commons-lang3-3.16.0.jar
-          cp ${xmlbeans} inst/java/xmlbeans-5.3.0.jar
-          cp ${commons-collections4} inst/java/commons-collections4-4.4.jar
-          cp ${commons-math3} inst/java/commons-math3-3.6.1.jar
-          cp ${log4j-api} inst/java/log4j-api-2.24.3.jar
-          cp ${commons-codec} inst/java/commons-codec-1.18.0.jar
-          cp ${commons-io} inst/java/commons-io-2.18.0.jar
-          cp ${SparseBitSet} inst/java/SparseBitSet-1.3.jar
-        '';
+    pingr = old.pingr.overrideAttrs (_: {
+      postPatch = "patchShebangs configure";
+    });
+
+    pkgdepends = old.pkgdepends.overrideAttrs (attrs: {
+      postPatch = ''
+        patchShebangs configure
+      '';
+    });
+
+    protolite = old.protolite.overrideAttrs (attrs: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
+    });
 
-        postPatch = ''
-          substituteInPlace R/onLoad.R \
-            --replace-fail 'system2("java",' 'system2("${lib.getExe pkgs.jre_headless}",'
+    prqlr = old.prqlr.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
 
-          # Misleading startup message, JARs are downloaded at build-time
-          substituteInPlace R/onAttach.R \
-            --replace-fail 'if(file.exists(file.path(libname, pkgname, ".fail"))){' 'if(FALSE){'
-        '';
-      });
+    ps = old.ps.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
+    });
 
-    immunotation =
-      let
-        MHC41alleleList = fetchurl {
-          url = "https://services.healthtech.dtu.dk/services/NetMHCpan-4.1/allele.list";
-          hash = "sha256-CRZ+0uHzcq5zK5eONucAChXIXO8tnq5sSEAS80Z7jhg=";
-        };
+    purrr = old.purrr.overrideAttrs (attrs: {
+      patchPhase = "patchShebangs configure";
+    });
 
-        MHCII40alleleList = fetchurl {
-          url = "https://services.healthtech.dtu.dk/services/NetMHCIIpan-4.0/alleles_name.list";
-          hash = "sha256-K4Ic2NUs3P4IkvOODwZ0c4Yh8caex5Ih0uO5jXRHp40=";
-        };
+    quarto = old.quarto.overrideAttrs (attrs: {
+      propagatedBuildInputs = attrs.propagatedBuildInputs ++ [ pkgs.quarto ];
+      postPatch = ''
+        substituteInPlace "R/quarto.R" \
+          --replace-fail "Sys.getenv(\"QUARTO_PATH\", unset = NA_character_)" "Sys.getenv(\"QUARTO_PATH\", unset = '${lib.getBin pkgs.quarto}/bin/quarto')"
+      '';
+    });
 
-        # List of valid countries, regions and ethnic groups
-        # The original page is changing a bit every day, but the relevant
-        # content does not. Use archive.org to get a stable snapshot.
-        # It can be updated from time to time, or when the package becomes
-        # deficient. This may be difficult to know.
-        # Update the snapshot date, and add id_ after it, as described here:
-        # https://web.archive.org/web/20130806040521/http://faq.web.archive.org/page-without-wayback-code/
-        validGeographics = fetchurl {
-          url = "https://web.archive.org/web/20240418194005id_/http://www.allelefrequencies.net/hla6006a.asp";
-          hash = "sha256-m7Wkmh/cPxeqn94LwoznIh+fcFXskmSGErUYj6kTqak=";
-        };
-      in
-      old.immunotation.overrideAttrs (attrs: {
-        patches = [ ./patches/immunotation.patch ];
-        postPatch = ''
-          substituteInPlace "R/external_resources_input.R" --replace-fail \
-            "nix-NetMHCpan-4.1-allele-list" ${MHC41alleleList}
+    rGADEM = old.rGADEM.overrideAttrs (attrs: {
+      hardeningDisable = [ "format" ];
+    });
 
-          substituteInPlace "R/external_resources_input.R" --replace-fail \
-            "nix-NETMHCIIpan-4.0-alleles-name-list" ${MHCII40alleleList}
+    rJava = old.rJava.overrideAttrs (attrs: {
+      preConfigure = ''
+        export JAVA_CPPFLAGS=-I${pkgs.jdk}/include/
+        export JAVA_HOME=${pkgs.jdk}
+        substituteInPlace R/zzz.R.in \
+          --replace-fail ".onLoad <- function(libname, pkgname) {" \
+            ".onLoad <- function(libname, pkgname) {
+             Sys.setenv(\"JAVA_HOME\" = Sys.getenv(\"JAVA_HOME\", unset = \"${pkgs.jdk}\"))"
+      '';
+    });
 
-          substituteInPlace "R/AFND_interface.R" --replace-fail \
-            "nix-valid-geographics" ${validGeographics}
-        '';
-      });
+    ramr = old.ramr.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
 
-    nearfar =
-      let
-        angrist = fetchurl {
-          url = "https://raw.githubusercontent.com/joerigdon/nearfar/master/angrist.csv";
-          hash = "sha256-lb+HMHnRGonc26merFGB0B7Vk1Lk+sIJlay+JtQC8m4=";
-        };
-      in
-      old.nearfar.overrideAttrs (attrs: {
-        postPatch = ''
-          substituteInPlace "R/nearfar.R" --replace-fail \
-           'url("https://raw.githubusercontent.com/joerigdon/nearfar/master/angrist.csv")'  '"${angrist}"'
-        '';
-      });
+    rawrr = old.rawrr.overrideAttrs (attrs: {
+      postPatch = ''
+        substituteInPlace "R/zzz.R" "R/dotNetAssembly.R" --replace-warn \
+          "Sys.which('mono')" "'${lib.getBin pkgs.mono}/bin/mono'"
 
-    BiocParallel = old.BiocParallel.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE =
-          attrs.env.NIX_CFLAGS_COMPILE
-          + lib.optionalString stdenv.hostPlatform.isDarwin " -Wno-error=missing-template-arg-list-after-template-kw";
-      };
+        substituteInPlace "R/dotNetAssembly.R" --replace-warn \
+          "Sys.which(\"xbuild\")" "\"${lib.getBin pkgs.mono}/bin/xbuild\""
+
+        substituteInPlace "R/dotNetAssembly.R" --replace-warn \
+          "cmd <- ifelse(Sys.which(\"msbuild\") != \"\", \"msbuild\", \"xbuild\")" \
+          "cmd <- \"${lib.getBin pkgs.mono}/bin/xbuild\""
+
+        substituteInPlace "R/rawrr.R" --replace-warn \
+          "Sys.which(\"mono\")" "\"${lib.getBin pkgs.mono}/bin/mono\""
+      '';
     });
 
-    rstan = old.rstan.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -DBOOST_PHOENIX_NO_VARIADIC_EXPRESSION";
-      };
+    rbm25 = old.rbm25.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    mongolite = old.mongolite.overrideAttrs (attrs: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
+    redatamx = old.redatamx.overrideAttrs (attrs: {
+      preConfigure =
+        let
+          redatam-core = pkgs.fetchzip {
+            url = "https://redatam-core.s3.us-west-2.amazonaws.com/core-dev/linux/redatamx-core-linux-20241222.zip";
+            hash = "sha256-CagDpv7v5fj/NgaC5fmYc5UuKuBVlT3gauH2ItVnIIY=";
+          };
+        in
+        ''
+          mkdir -p ./inst/redengine/
+          cp ${redatam-core}/lib/libredengine-1.0.0-rc2.so ./inst/redengine/libredengine-1.0.0-rc2.so
+        '';
+    });
+
+    redland = old.redland.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include -I${pkgs.cyrus_sasl.dev}/include -I${pkgs.zlib.dev}/include";
-        PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -L${pkgs.cyrus_sasl.out}/lib -L${pkgs.zlib.out}/lib -lssl -lcrypto -lsasl2 -lz";
+        PKGCONFIG_CFLAGS = "-I${pkgs.redland}/include -I${pkgs.librdf_raptor2}/include/raptor2 -I${pkgs.librdf_rasqal}/include/rasqal";
+        PKGCONFIG_LIBS = "-L${pkgs.redland}/lib -L${pkgs.librdf_raptor2}/lib -L${pkgs.librdf_rasqal}/lib -lrdf -lraptor2 -lrasqal";
       };
     });
 
-    ChemmineOB = old.ChemmineOB.overrideAttrs (attrs: {
-      # pkg-config knows openbabel-3 without the .0
-      # Eigen3 is also looked for in the wrong location
-      # pointer was changed in newer version of openbabel:
-      #   https://github.com/openbabel/openbabel/commit/305a6fd3183540e4a8ae1d79d10bf1860e6aa373
+    # Append cargo path to path variable
+    # This will provide cargo in case it's not set by the user
+    rextendr = old.rextendr.overrideAttrs (attrs: {
       postPatch = ''
-        substituteInPlace configure \
-          --replace-fail openbabel-3.0 openbabel-3
-        substituteInPlace src/Makevars.in \
-          --replace-fail "-I/usr/include/eigen3" "-I${pkgs.eigen}/include/eigen3"
-        substituteInPlace src/ChemmineOB.cpp \
-          --replace-fail "obsharedptr<" "std::shared_ptr<"
+        substituteInPlace R/zzz.R --replace-fail \
+          ".onLoad <- function(...) {" \
+          '.onLoad <- function(...) {
+           Sys.setenv(PATH = paste0(Sys.getenv("PATH"), ":${lib.getBin pkgs.cargo}/bin"))'
       '';
+    });
 
-      # copied from fastnlo-toolkit:
-      # None of our currently packaged versions of swig are C++17-friendly
-      # Use a workaround from https://github.com/swig/swig/issues/1538
+    rgl = old.rgl.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE =
-          (attrs.env.NIX_CFLAGS_COMPILE or "")
-          + lib.optionalString stdenv.hostPlatform.isDarwin " -D_LIBCPP_ENABLE_CXX17_REMOVED_FEATURES";
+        RGL_USE_NULL = "true";
       };
     });
 
-    ps = old.ps.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
+    rgoslin = old.rgoslin.overrideAttrs (attrs: {
+      enableParallelBuilding = false;
     });
 
-    rlang = old.rlang.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
+    rhdf5 = old.rhdf5.overrideAttrs (attrs: {
+      patches = [ ./patches/rhdf5.patch ];
+      env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
     });
 
-    systemfonts = old.systemfonts.overrideAttrs (attrs: {
-      preConfigure = "patchShebangs configure";
+    rhdf5filters = old.rhdf5filters.overrideAttrs (attrs: {
+      patches = [ ./patches/rhdf5filters.patch ];
     });
 
-    littler = old.littler.overrideAttrs (
-      attrs: with pkgs; {
-        buildInputs = [
-          pcre
-          xz
-          zlib
-          bzip2
-          icu
-          which
-          zstd.dev
-        ]
-        ++ attrs.buildInputs;
-        postInstall = ''
-          install -d $out/bin $out/share/man/man1
-          ln -s ../library/littler/bin/r $out/bin/r
-          ln -s ../library/littler/bin/r $out/bin/lr
-          ln -s ../../../library/littler/man-page/r.1 $out/share/man/man1
-          # these won't run without special provisions, so better remove them
-          rm -r $out/library/littler/script-tests
-        '';
-      }
-    );
+    rlang = old.rlang.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
+    });
 
-    lpsymphony = old.lpsymphony.overrideAttrs (attrs: {
-      postPatch = ''
-        substituteInPlace configure \
-          --replace-fail '--libs SYMPHONY' '--libs symphony' \
-          --replace-fail '--cflags SYMPHONY' '--cflags symphony'
-        patchShebangs configure
+    rmarkdown = old.rmarkdown.overrideAttrs (_: {
+      preConfigure = ''
+        substituteInPlace R/pandoc.R \
+          --replace-fail '"~/opt/pandoc"' '"~/opt/pandoc", "${pkgs.pandoc}/bin"'
       '';
     });
 
-    sodium = old.sodium.overrideAttrs (attrs: {
+    roxigraph = old.roxigraph.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        LIBCLANG_PATH = "${lib.getLib pkgs.libclang}/lib";
+      };
+      postPatch = "patchShebangs configure";
+    });
+
+    rpanel = old.rpanel.overrideAttrs (attrs: {
       preConfigure = ''
-        patchShebangs configure
+        export TCLLIBPATH="${pkgs.tclPackages.bwidget}/lib/bwidget${pkgs.tclPackages.bwidget.version}"
       '';
+      env = (attrs.env or { }) // {
+        TCLLIBPATH = "${pkgs.tclPackages.bwidget}/lib/bwidget${pkgs.tclPackages.bwidget.version}";
+      };
     });
 
-    keyring = old.keyring.overrideAttrs (attrs: {
+    rpf = old.rpf.overrideAttrs (attrs: {
+      patchPhase = "patchShebangs configure";
+    });
+
+    rrd = old.rrd.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
       '';
     });
 
-    Rhtslib = old.Rhtslib.overrideAttrs (attrs: {
-      preConfigure = ''
-        substituteInPlace R/zzz.R --replace-fail "-lcurl" "-L${pkgs.curl.out}/lib -lcurl"
-      '';
+    rsgeo = old.rsgeo.overrideAttrs (attrs: {
+      nativeBuildInputs = [ pkgs.cargo ] ++ attrs.nativeBuildInputs;
+      postPatch = "patchShebangs configure";
     });
 
-    h2o = old.h2o.overrideAttrs (attrs: {
-      preConfigure = ''
-        # prevent download of jar file during install and postpone to first use
-        sed -i '/downloadJar()/d' R/zzz.R
+    rshift = old.rshift.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
 
-        # during runtime the package directory is not writable as it's in the
-        # nix store, so store the jar in the user's cache directory instead
-        substituteInPlace R/connection.R --replace-fail \
-          'dest_file <- file.path(dest_folder, "h2o.jar")' \
-          'dest_file <- file.path("~/.cache/", "h2o.jar")'
-      '';
+    rstan = old.rstan.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -DBOOST_PHOENIX_NO_VARIADIC_EXPRESSION";
+      };
+    });
+
+    rtiktoken = old.rtiktoken.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [
+        pkgs.cargo
+        pkgs.rustc
+      ];
     });
 
-    SICtools = old.SICtools.overrideAttrs (attrs: {
+    rvisidata = old.rvisidata.overrideAttrs (attrs: {
       postPatch = ''
-        substituteInPlace src/Makefile --replace-fail "-lcurses" "-lncurses"
+        substituteInPlace R/main.r --replace-fail \
+          "system(\"vd" "system(\"${lib.getBin pkgs.visidata}/bin/vd"
+        substituteInPlace R/tmux.r --replace-fail \
+          "return(\"vd\")" "return(\"${lib.getBin pkgs.visidata}/bin/vd\")"
       '';
-      hardeningDisable = [ "format" ];
     });
 
-    Rbwa = old.Rbwa.overrideAttrs (attrs: {
-      # Parallel build cleans up *.o before they can be packed in a library
-      postPatch = ''
-        substituteInPlace src/Makefile --replace-fail \
-          "all:\$(PROG) ../inst/bwa clean" \
-          "all:\$(PROG) ../inst/bwa"
-      '';
+    rzmq = old.rzmq.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
     });
 
-    ROracle = old.ROracle.overrideAttrs (attrs: {
-      configureFlags = [
-        "--with-oci-lib=${pkgs.oracle-instantclient.lib}/lib"
-        "--with-oci-inc=${pkgs.oracle-instantclient.dev}/include"
-      ];
+    s2 = old.s2.overrideAttrs (attrs: {
+      preConfigure = ''
+        substituteInPlace "configure" \
+          --replace-fail "absl_s2" "absl_flags absl_check"
+      '';
     });
 
-    SAIGEgds = old.SAIGEgds.overrideAttrs (attrs: {
+    slfm = old.slfm.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fpermissive";
+        PKG_LIBS = "-L${pkgs.blas}/lib -lblas -L${pkgs.lapack}/lib -llapack";
       };
     });
 
-    xslt = old.xslt.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fpermissive";
-      };
+    socratadata = old.socratadata.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
+    sodium = old.sodium.overrideAttrs (attrs: {
+      preConfigure = ''
+        patchShebangs configure
+      '';
     });
 
     sparklyr = old.sparklyr.overrideAttrs (attrs: {
@@ -3028,22 +3065,10 @@ let
       '';
     });
 
-    rrd = old.rrd.overrideAttrs (attrs: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
-    });
-
-    ChIPXpress = old.ChIPXpress.override { hydraPlatforms = [ ]; };
-
-    rgl = old.rgl.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        RGL_USE_NULL = "true";
-      };
+    surtvep = old.surtvep.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    Rrdrand = old.Rrdrand.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
-
     symengine = old.symengine.overrideAttrs (_: {
       preConfigure = ''
         rm configure
@@ -3054,165 +3079,139 @@ let
       '';
     });
 
-    RandomFieldsUtils = old.RandomFieldsUtils.override {
-      platforms = lib.platforms.x86_64 ++ lib.platforms.x86;
-    };
-
-    flowClust = old.flowClust.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
-
-    RcppCGAL = old.RcppCGAL.overrideAttrs (_: {
-      postPatch = "patchShebangs configure";
-    });
-
-    httr2 = old.httr2.overrideAttrs (attrs: {
+    systemfonts = old.systemfonts.overrideAttrs (attrs: {
       preConfigure = "patchShebangs configure";
     });
 
-    dbarts = old.dbarts.override { platforms = lib.platforms.x86_64 ++ lib.platforms.x86; };
-
-    geomorph = old.geomorph.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        RGL_USE_NULL = "true";
-      };
+    tergo = old.tergo.overrideAttrs (attrs: {
+      patchPhase = "patchShebangs configure";
     });
 
-    gpuMagic = old.gpuMagic.overrideAttrs (_: {
-      hardeningDisable = [ "format" ];
+    tesseract = old.tesseract.overrideAttrs (_: {
+      preConfigure = ''
+        substituteInPlace configure \
+          --replace-fail 'PKG_CONFIG_NAME="tesseract"' 'PKG_CONFIG_NAME="tesseract lept"'
+      '';
     });
 
-    Rdisop = old.Rdisop.overrideAttrs (_: {
-      hardeningDisable = [ "format" ];
+    textshaping = old.textshaping.overrideAttrs (attrs: {
+      env.NIX_LDFLAGS = "-lfribidi -lharfbuzz";
     });
 
-    opencv =
-      let
-        opencvGtk = pkgs.opencv.override (old: {
-          enableGtk2 = true;
-        });
-      in
-      old.opencv.overrideAttrs (attrs: {
-        buildInputs = attrs.buildInputs ++ [ opencvGtk ];
-      });
+    timeless = old.timeless.overrideAttrs (attrs: {
+      preConfigure = "patchShebangs configure";
+      cargoDeps = pkgs.rustPlatform.fetchCargoVendor {
+        src = attrs.src;
+        sourceRoot = "timeless/src/rust";
+        hash = "sha256-5TV7iCzaaFwROfJNO6pvSUbJBzV+wZlU5+ZK4AMT6X0=";
+      };
 
-    Rhdf5lib =
-      let
-        hdf5 = pkgs.hdf5.overrideAttrs (attrs: {
-          cmakeFlags = attrs.cmakeFlags ++ [ "-DHDF5_ENABLE_ROS3_VFD:BOOL=TRUE" ];
-          buildInputs = attrs.buildInputs ++ [ pkgs.curl.dev ];
-          postInstall = attrs.postInstall or "" + ''
-            cp src/libhdf5.settings $dev/lib
-          '';
-        });
-      in
-      old.Rhdf5lib.overrideAttrs (attrs: {
-        propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
-          hdf5.dev
-          pkgs.libaec
-        ];
-        patches = [ ./patches/Rhdf5lib.patch ];
-        passthru.hdf5 = hdf5;
-      });
+      cargoRoot = "src/rust";
 
-    rhdf5filters = old.rhdf5filters.overrideAttrs (attrs: {
-      patches = [ ./patches/rhdf5filters.patch ];
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [
+        pkgs.rustPlatform.cargoSetupHook
+        pkgs.cargo
+      ];
     });
 
-    rhdf5 = old.rhdf5.overrideAttrs (attrs: {
-      patches = [ ./patches/rhdf5.patch ];
-      env.NIX_CFLAGS_COMPILE = "-Wno-error=implicit-function-declaration";
+    tok = old.tok.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    rmarkdown = old.rmarkdown.overrideAttrs (_: {
+    tomledit = old.tomledit.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
+    torch = old.torch.overrideAttrs (attrs: {
       preConfigure = ''
-        substituteInPlace R/pandoc.R \
-          --replace-fail '"~/opt/pandoc"' '"~/opt/pandoc", "${pkgs.pandoc}/bin"'
+        patchShebangs configure
       '';
     });
 
-    webfakes = old.webfakes.overrideAttrs (_: {
-      postPatch = "patchShebangs configure";
+    trajeR = old.trajeR.overrideAttrs (attrs: {
+      patches = [ ./patches/trajeR.patch ];
     });
 
-    redland = old.redland.overrideAttrs (attrs: {
-      env = (attrs.env or { }) // {
-        PKGCONFIG_CFLAGS = "-I${pkgs.redland}/include -I${pkgs.librdf_raptor2}/include/raptor2 -I${pkgs.librdf_rasqal}/include/rasqal";
-        PKGCONFIG_LIBS = "-L${pkgs.redland}/lib -L${pkgs.librdf_raptor2}/lib -L${pkgs.librdf_rasqal}/lib -lrdf -lraptor2 -lrasqal";
-      };
+    trigger = old.trigger.overrideAttrs (attrs: {
+      postPatch = ''
+        # https://developer.r-project.org/blosxom.cgi/R-devel/NEWS/2025/01/08#n2025-01-08
+        substituteInPlace "src/trigger.c" \
+        --replace-fail "Calloc" "R_Calloc" \
+        --replace-fail "Free" "R_Free"
+      '';
     });
 
-    textshaping = old.textshaping.overrideAttrs (attrs: {
-      env.NIX_LDFLAGS = "-lfribidi -lharfbuzz";
+    universalmotif = old.universalmotif.overrideAttrs (attrs: {
+      patches = [ ./patches/universalmotif.patch ];
     });
 
-    httpuv = old.httpuv.overrideAttrs (_: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
+    unsum = old.unsum.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    oligo = old.oligo.overrideAttrs (_: {
-      hardeningDisable = [ "format" ];
+    vegan3d = old.vegan3d.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        RGL_USE_NULL = "true";
+      };
     });
 
-    tesseract = old.tesseract.overrideAttrs (_: {
-      preConfigure = ''
-        substituteInPlace configure \
-          --replace-fail 'PKG_CONFIG_NAME="tesseract"' 'PKG_CONFIG_NAME="tesseract lept"'
-      '';
+    waysign = old.waysign.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    ijtiff = old.ijtiff.overrideAttrs (_: {
-      preConfigure = ''
-        patchShebangs configure
-      '';
+    webfakes = old.webfakes.overrideAttrs (_: {
+      postPatch = "patchShebangs configure";
     });
 
-    iscream = old.iscream.overrideAttrs (attrs: {
-      # https://huishenlab.github.io/iscream/articles/htslib.html
-      # Rhtslib (in LinkingTo) is not needed if we provide a proper htslib
-      propagatedBuildInputs =
-        builtins.filter (el: el != pkgs.rPackages.Rhtslib) attrs.propagatedBuildInputs
-        ++ [ pkgs.htslib ];
+    websocket = old.websocket.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        PKGCONFIG_CFLAGS = "-I${pkgs.openssl.dev}/include";
+        PKGCONFIG_LIBS = "-Wl,-rpath,${lib.getLib pkgs.openssl}/lib -L${lib.getLib pkgs.openssl}/lib -lssl -lcrypto";
+      };
     });
 
-    torch = old.torch.overrideAttrs (attrs: {
+    x13binary = old.x13binary.overrideAttrs (attrs: {
       preConfigure = ''
         patchShebangs configure
       '';
     });
 
-    pak = old.pak.overrideAttrs (attrs: {
+    xactonomial = old.xactonomial.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+    });
+
+    xml2 = old.xml2.overrideAttrs (attrs: {
       preConfigure = ''
+        export LIBXML_INCDIR=${pkgs.libxml2.dev}/include/libxml2
         patchShebangs configure
-        patchShebangs src/library/curl/configure
-        patchShebangs src/library/keyring/configure
-        patchShebangs src/library/pkgdepends/configure
-        patchShebangs src/library/ps/configure
-        patchShebangs src/library/tsitter/configure
-        patchShebangs src/library/tstoml/configure
       '';
     });
 
-    b32 = old.b32.overrideAttrs (_: {
-      preConfigure = "patchShebangs configure";
-    });
-
-    BigDataStatMeth = old.BigDataStatMeth.overrideAttrs (_: {
-      preConfigure = "patchShebangs configure";
+    xslt = old.xslt.overrideAttrs (attrs: {
+      env = (attrs.env or { }) // {
+        NIX_CFLAGS_COMPILE = attrs.env.NIX_CFLAGS_COMPILE + " -fpermissive";
+      };
     });
 
-    bigPLSR = old.bigPLSR.overrideAttrs (_: {
-      preConfigure = "patchShebangs configure";
+    yaml12 = old.yaml12.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
+      nativeBuildInputs = attrs.nativeBuildInputs ++ [
+        pkgs.cargo
+        pkgs.rustc
+      ];
     });
 
-    RPesto = old.RPesto.overrideAttrs (_: {
-      preConfigure = "patchShebangs configure";
+    ymd = old.ymd.overrideAttrs (attrs: {
+      postPatch = "patchShebangs configure";
     });
 
-    pkgdepends = old.pkgdepends.overrideAttrs (attrs: {
-      postPatch = ''
-        patchShebangs configure
-      '';
+    zoomerjoin = old.zoomerjoin.overrideAttrs (attrs: {
+      nativeBuildInputs = [
+        pkgs.cargo
+        pkgs.rustc
+      ]
+      ++ attrs.nativeBuildInputs;
+      postPatch = "patchShebangs configure";
     });
     # keep-sorted end
   };
