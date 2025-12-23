From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] all-packages: move toPythonApplication packages closer to each other
Date: Tue, 23 Dec 2025 17:21:32 +0000
Message-ID: <473624.patch.487a8d630ed6@nixpkgs.nixlore.dev>
In-Reply-To: <473624@nixpkgs.nixlore.dev>
References: <473624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473624/commits/487a8d630ed60bfeac02c16488190ed7d4d5811b
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 954 ++++++++++++--------------------
 1 file changed, 341 insertions(+), 613 deletions(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index bc34fbc6819d..f619bbdbb45b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -271,18 +271,10 @@ with pkgs;
 
   alacritty-graphics = callPackage ../by-name/al/alacritty/package.nix { withGraphics = true; };
 
-  # addDriverRunpath is the preferred package name, as this enables
-  # many more scenarios than just opengl now.
-  aocd = with python3Packages; toPythonApplication aocd;
-
-  cve = with python3Packages; toPythonApplication cvelib;
-
   basalt-monado = callPackage ../by-name/ba/basalt-monado/package.nix {
     opencv = opencv.override { enableGtk3 = true; };
   };
 
-  bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
-
   # Zip file format only allows times after year 1980, which makes e.g. Python
   # wheel building fail with:
   # ValueError: ZIP does not support timestamps before 1980
@@ -342,8 +334,6 @@ with pkgs;
 
   dhallToNix = callPackage ../build-support/dhall/to-nix.nix { };
 
-  dinghy = with python3Packages; toPythonApplication dinghy;
-
   djgpp = djgpp_i586;
   djgpp_i586 = callPackage ../development/compilers/djgpp {
     targetArchitecture = "i586";
@@ -356,8 +346,6 @@ with pkgs;
     }
   );
 
-  dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
-
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
 
   ebpf-verifier = callPackage ../tools/networking/ebpf-verifier {
@@ -374,8 +362,6 @@ with pkgs;
 
   kdePackages = callPackage ../kde { };
 
-  buildcatrust = with python3.pkgs; toPythonApplication buildcatrust;
-
   mumps-mpi = callPackage ../by-name/mu/mumps/package.nix { mpiSupport = true; };
 
   protoc-gen-grpc-web = callPackage ../development/tools/protoc-gen-grpc-web {
@@ -388,8 +374,6 @@ with pkgs;
 
   octodns-providers = octodns.providers;
 
-  oletools = with python3.pkgs; toPythonApplication oletools;
-
   ollama-cpu = callPackage ../by-name/ol/ollama/package.nix { acceleration = false; };
   ollama-rocm = callPackage ../by-name/ol/ollama/package.nix { acceleration = "rocm"; };
   ollama-cuda = callPackage ../by-name/ol/ollama/package.nix { acceleration = "cuda"; };
@@ -504,8 +488,6 @@ with pkgs;
 
   prefer-remote-fetch = import ../build-support/prefer-remote-fetch;
 
-  magika = with python3Packages; toPythonApplication magika;
-
   mysql-shell = mysql-shell_8;
 
   inherit
@@ -968,10 +950,6 @@ with pkgs;
 
   _7zz-rar = _7zz.override { enableUnfree = true; };
 
-  acquire = with python3Packages; toPythonApplication acquire;
-
-  actdiag = with python3.pkgs; toPythonApplication actdiag;
-
   opnplug = adlplug.override { type = "OPN"; };
 
   akkoma = callPackage ../by-name/ak/akkoma/package.nix {
@@ -1004,8 +982,6 @@ with pkgs;
 
   libdislocator = callPackage ../tools/security/aflplusplus/libdislocator.nix { };
 
-  aioblescan = with python3Packages; toPythonApplication aioblescan;
-
   inherit (recurseIntoAttrs (callPackage ../tools/package-management/akku { }))
     akku
     akkuPackages
@@ -1019,14 +995,10 @@ with pkgs;
 
   alice-tools-qt6 = qt6Packages.callPackage ../tools/games/alice-tools { };
 
-  auditwheel = with python3Packages; toPythonApplication auditwheel;
-
   davinci-resolve-studio = callPackage ../by-name/da/davinci-resolve/package.nix {
     studioVariant = true;
   };
 
-  dehinter = with python3Packages; toPythonApplication dehinter;
-
   gamemode = callPackage ../tools/games/gamemode {
     libgamemode32 = pkgsi686Linux.gamemode.lib;
   };
@@ -1045,10 +1017,6 @@ with pkgs;
     wlroots = wlroots_0_17;
   };
 
-  font-v = with python3Packages; toPythonApplication font-v;
-
-  fontbakery = with python3Packages; toPythonApplication fontbakery;
-
   genealogos-api = genealogos-cli.override {
     crate = "api";
   };
@@ -1075,22 +1043,14 @@ with pkgs;
     withUsdView = true;
   };
 
-  py7zr = with python3Packages; toPythonApplication py7zr;
-
   qFlipper = libsForQt5.callPackage ../tools/misc/qflipper { };
 
   inherit (callPackage ../development/libraries/sdbus-cpp { }) sdbus-cpp sdbus-cpp_2;
 
-  sdkmanager = with python3Packages; toPythonApplication sdkmanager;
-
-  shaperglot = with python3Packages; toPythonApplication shaperglot;
-
   supermin = callPackage ../tools/virtualization/supermin {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  ufolint = with python3Packages; toPythonApplication ufolint;
-
   ventoy-full = ventoy.override {
     withCryptsetup = true;
     withXfs = true;
@@ -1106,8 +1066,6 @@ with pkgs;
     defaultGuiType = "qt5";
   };
 
-  vprof = with python3Packages; toPythonApplication vprof;
-
   waydroid-nftables = waydroid.override { withNftables = true; };
 
   winbox = winbox3;
@@ -1169,16 +1127,10 @@ with pkgs;
     withpcre2 = false;
   };
 
-  bump2version = with python3Packages; toPythonApplication bump2version;
-
   cgit = callPackage ../applications/version-management/cgit { };
 
   cgit-pink = callPackage ../applications/version-management/cgit/pink.nix { };
 
-  datalad = with python3Packages; toPythonApplication datalad;
-
-  datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
-
   forgejo-lts = callPackage ../by-name/fo/forgejo/lts.nix { };
 
   github-cli = gh;
@@ -1239,12 +1191,6 @@ with pkgs;
 
   git-autofixup = perlPackages.GitAutofixup;
 
-  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
-
-  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
-
-  git-revise = with python3Packages; toPythonApplication git-revise;
-
   ### APPLICATIONS/EMULATORS
 
   _86Box-with-roms = _86Box.override {
@@ -1330,8 +1276,6 @@ with pkgs;
     in
     ppsspp.override argset;
 
-  py65 = with python3.pkgs; toPythonApplication py65;
-
   rmg-wayland = callPackage ../by-name/rm/rmg/package.nix {
     withWayland = true;
   };
@@ -1428,8 +1372,6 @@ with pkgs;
   };
   termite-unwrapped = callPackage ../applications/terminal-emulators/termite { };
 
-  twine = with python3Packages; toPythonApplication twine;
-
   inherit (callPackages ../development/tools/ammonite { })
     ammonite_2_12
     ammonite_2_13
@@ -1475,8 +1417,6 @@ with pkgs;
 
   authentik-outposts = recurseIntoAttrs (callPackages ../by-name/au/authentik/outposts.nix { });
 
-  autoflake = with python3.pkgs; toPythonApplication autoflake;
-
   azure-cli-extensions = recurseIntoAttrs azure-cli.extensions;
 
   azure-sdk-for-cpp = recurseIntoAttrs (callPackage ../development/libraries/azure-sdk-for-cpp { });
@@ -1523,8 +1463,6 @@ with pkgs;
 
   bitwarden-menu = python3Packages.callPackage ../applications/misc/bitwarden-menu { };
 
-  blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
-
   bucklespring-x11 = callPackage ../by-name/bu/bucklespring-libinput/package.nix { legacy = true; };
   bucklespring = bucklespring-x11;
 
@@ -1539,8 +1477,6 @@ with pkgs;
     buildbot-worker
     ;
 
-  certipy = with python3Packages; toPythonApplication certipy-ad;
-
   chipsec = callPackage ../tools/security/chipsec {
     kernel = null;
     withDriver = false;
@@ -1548,36 +1484,24 @@ with pkgs;
 
   fedora-backgrounds = recurseIntoAttrs (callPackage ../data/misc/fedora-backgrounds { });
 
-  coconut = with python312Packages; toPythonApplication coconut;
-
   coolreader = libsForQt5.callPackage ../applications/misc/coolreader { };
 
-  corsair = with python3Packages; toPythonApplication corsair-scan;
-
   inherit (cue) writeCueValidator;
 
   dazel = python3Packages.callPackage ../development/tools/dazel { };
 
-  detect-secrets = with python3Packages; toPythonApplication detect-secrets;
-
   deterministic-host-uname = deterministic-uname.override {
     forPlatform = stdenv.targetPlatform; # offset by 1 so it works in nativeBuildInputs
   };
 
-  dkimpy = with python3Packages; toPythonApplication dkimpy;
-
   esbuild = callPackage ../development/tools/esbuild { };
 
   esbuild_netlify = callPackage ../development/tools/esbuild/netlify.nix { };
 
-  libfx2 = with python3Packages; toPythonApplication fx2;
-
   flirc = libsForQt5.callPackage ../applications/video/flirc {
     readline = readline70;
   };
 
-  foxdot = with python3Packages; toPythonApplication foxdot;
-
   fluffychat-web = fluffychat.override { targetFlutterPlatform = "web"; };
 
   gammaray = qt6Packages.callPackage ../development/tools/gammaray { };
@@ -1590,10 +1514,6 @@ with pkgs;
 
   github-changelog-generator = callPackage ../development/tools/github-changelog-generator { };
 
-  github-to-sqlite = with python3Packages; toPythonApplication github-to-sqlite;
-
-  gistyc = with python3Packages; toPythonApplication gistyc;
-
   glances = python3Packages.callPackage ../applications/system/glances { };
 
   glm_1_0_1 = callPackage ../by-name/gl/glm/1_0_1.nix { };
@@ -1602,8 +1522,6 @@ with pkgs;
 
   hinit = haskell.lib.compose.justStaticExecutables haskellPackages.hinit;
 
-  hwi = with python3Packages; toPythonApplication hwi;
-
   pass = callPackage ../tools/security/pass { };
 
   pass-nodmenu = callPackage ../tools/security/pass {
@@ -1647,8 +1565,6 @@ with pkgs;
     novacomd = callPackage ../development/mobile/webos/novacomd.nix { };
   };
 
-  apprise = with python3Packages; toPythonApplication apprise;
-
   asmrepl = callPackage ../development/interpreters/asmrepl { };
 
   avahi = callPackage ../development/libraries/avahi { };
@@ -1665,8 +1581,6 @@ with pkgs;
 
   bat-extras = recurseIntoAttrs (lib.makeScope newScope (import ../tools/misc/bat-extras));
 
-  beautysh = with python3.pkgs; toPythonApplication beautysh;
-
   inherit (callPackages ../misc/logging/beats/7.x.nix { })
     auditbeat7
     filebeat7
@@ -1681,8 +1595,6 @@ with pkgs;
   metricbeat = metricbeat7;
   packetbeat = packetbeat7;
 
-  biliass = with python3.pkgs; toPythonApplication biliass;
-
   charles = charles5;
   inherit (callPackages ../applications/networking/charles { })
     charles3
@@ -1701,10 +1613,6 @@ with pkgs;
 
   libtorch-bin = callPackage ../development/libraries/science/math/libtorch/bin.nix { };
 
-  behave = with python3Packages; toPythonApplication behave;
-
-  blockdiag = with python3Packages; toPythonApplication blockdiag;
-
   boomerang = libsForQt5.callPackage ../development/tools/boomerang { };
 
   bozohttpd-minimal = bozohttpd.override { minimal = true; };
@@ -1758,17 +1666,8 @@ with pkgs;
       ghcWithPackages
       ;
   };
-
-  clevercsv = with python3Packages; toPythonApplication clevercsv;
-
-  cleanit = with python3Packages; toPythonApplication cleanit;
-
-  clickgen = with python3Packages; toPythonApplication clickgen;
-
   cloud-init = callPackage ../tools/virtualization/cloud-init { inherit systemd; };
 
-  coloredlogs = with python3Packages; toPythonApplication coloredlogs;
-
   czkawka-full = czkawka.wrapper.override {
     extraPackages = [ ffmpeg ];
   };
@@ -1805,18 +1704,8 @@ with pkgs;
 
   cplex = callPackage ../applications/science/math/cplex (config.cplex or { });
 
-  cot = with python3Packages; toPythonApplication cot;
-
-  crossplane = with python3Packages; toPythonApplication crossplane;
-
-  csv2md = with python3Packages; toPythonApplication csv2md;
-
   csvtool = callPackage ../development/ocaml-modules/csv/csvtool.nix { };
 
-  dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
-
-  datasette = with python3Packages; toPythonApplication datasette;
-
   datovka = libsForQt5.callPackage ../applications/networking/datovka { };
 
   diagrams-builder = callPackage ../tools/graphics/diagrams-builder {
@@ -1861,11 +1750,7 @@ with pkgs;
     inherit ocamlPackages;
   };
 
-  dune_3 = callPackage ../by-name/du/dune/package.nix {
-    inherit ocamlPackages;
-  };
-
-  dvc = with python3.pkgs; toPythonApplication dvc;
+  dune_3 = callPackage ../by-name/du/dune/package.nix { };
 
   dvc-with-remotes = dvc.override {
     enableGoogle = true;
@@ -1886,8 +1771,6 @@ with pkgs;
 
   easycrypt-runtest = callPackage ../applications/science/logic/easycrypt/runtest.nix { };
 
-  easyocr = with python3.pkgs; toPythonApplication easyocr;
-
   element-web = callPackage ../by-name/el/element-web/package.nix {
     conf = config.element-web.conf or { };
   };
@@ -1905,8 +1788,6 @@ with pkgs;
 
   dblatexFull = dblatex.override { enableAllFeatures = true; };
 
-  latex2mathml = with python3Packages; toPythonApplication latex2mathml;
-
   pgf = pgf2;
 
   tetex = callPackage ../tools/typesetting/tex/tetex { libpng = libpng12; };
@@ -1952,8 +1833,6 @@ with pkgs;
     inherit (darwin) libresolv;
   };
 
-  hocr-tools = with python3Packages; toPythonApplication hocr-tools;
-
   hopper = qt5.callPackage ../development/tools/analysis/hopper { };
 
   hypr = callPackage ../applications/window-managers/hyprwm/hypr {
@@ -1970,14 +1849,10 @@ with pkgs;
     callPackage ../applications/window-managers/hyprwm/hyprland-plugins { }
   );
 
-  intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
-
   jellyfin-desktop = kdePackages.callPackage ../applications/video/jellyfin-desktop { };
 
   jellyfin-mpv-shim = python3Packages.callPackage ../applications/video/jellyfin-mpv-shim { };
 
-  klaus = with python3Packages; toPythonApplication klaus;
-
   klipper = callPackage ../servers/klipper { };
 
   klipper-firmware = callPackage ../servers/klipper/klipper-firmware.nix { };
@@ -1988,8 +1863,6 @@ with pkgs;
 
   klog = qt5.callPackage ../applications/radio/klog { };
 
-  lexicon = with python3Packages; toPythonApplication dns-lexicon;
-
   lgogdownloader-gui = callPackage ../by-name/lg/lgogdownloader/package.nix { enableGui = true; };
 
   # Less secure variant of lowdown for use inside Nix builds.
@@ -1997,14 +1870,10 @@ with pkgs;
     enableDarwinSandbox = false;
   };
 
-  kaggle = with python3Packages; toPythonApplication kaggle;
-
   maliit-framework = libsForQt5.callPackage ../applications/misc/maliit-framework { };
 
   maliit-keyboard = libsForQt5.callPackage ../applications/misc/maliit-keyboard { };
 
-  materialx = with python3Packages; toPythonApplication materialx;
-
   # while building documentation meson may want to run binaries for host
   # which needs an emulator
   # example of an error which this fixes
@@ -2051,28 +1920,14 @@ with pkgs;
 
   seaborn-data = callPackage ../tools/misc/seaborn-data { };
 
-  nodepy-runtime = with python3.pkgs; toPythonApplication nodepy-runtime;
-
-  nixpkgs-pytools = with python3.pkgs; toPythonApplication nixpkgs-pytools;
-
-  nsz = with python3.pkgs; toPythonApplication nsz;
-
-  ocrmypdf = with python3.pkgs; toPythonApplication ocrmypdf;
-
   online-judge-template-generator =
     python3Packages.callPackage ../tools/misc/online-judge-template-generator
       { };
 
-  online-judge-tools = with python3.pkgs; toPythonApplication online-judge-tools;
-
   opaline = callPackage ../by-name/op/opaline/package.nix { inherit ocamlPackages; };
 
   inherit (ocamlPackages) patdiff;
 
-  patool = with python3Packages; toPythonApplication patool;
-
-  pixcat = with python3Packages; toPythonApplication pixcat;
-
   pyznap = python3Packages.callPackage ../tools/backup/pyznap { };
 
   psrecord = python3Packages.callPackage ../tools/misc/psrecord { };
@@ -2081,10 +1936,6 @@ with pkgs;
 
   remarkable-mouse = python3Packages.callPackage ../applications/misc/remarkable/remarkable-mouse { };
 
-  ropgadget = with python3Packages; toPythonApplication ropgadget;
-
-  scour = with python3Packages; toPythonApplication scour;
-
   steampipePackages = recurseIntoAttrs (callPackage ../tools/misc/steampipe-packages { });
 
   inherit (callPackages ../servers/rainloop { })
@@ -2206,8 +2057,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  circus = with python3Packages; toPythonApplication circus;
-
   inherit (callPackage ../applications/networking/remote/citrix-workspace { })
     citrix_workspace_23_11_0
     citrix_workspace_24_02_0
@@ -2258,8 +2107,6 @@ with pkgs;
 
   collectd-data = callPackage ../tools/system/collectd/data.nix { };
 
-  unify = with python3Packages; toPythonApplication unify;
-
   usb-modeswitch-data = callPackage ../by-name/us/usb-modeswitch/data.nix { };
 
   persistent-evdev = python3Packages.callPackage ../servers/persistent-evdev { };
@@ -2334,8 +2181,6 @@ with pkgs;
         { };
   };
 
-  blacken-docs = with python3Packages; toPythonApplication blacken-docs;
-
   bluetooth_battery = python3Packages.callPackage ../applications/misc/bluetooth_battery { };
 
   calyx-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
@@ -2344,8 +2189,6 @@ with pkgs;
 
   cask-server = libsForQt5.callPackage ../applications/misc/cask-server { };
 
-  cffconvert = python3Packages.toPythonApplication python3Packages.cffconvert;
-
   ckb-next = libsForQt5.callPackage ../tools/misc/ckb-next { };
 
   clickhouse-lts = callPackage ../by-name/cl/clickhouse/lts.nix { };
@@ -2488,8 +2331,6 @@ with pkgs;
 
   uutils-coreutils-noprefix = uutils-coreutils.override { prefix = null; };
 
-  xkcdpass = with python3Packages; toPythonApplication xkcdpass;
-
   zonemaster-cli = perlPackages.ZonemasterCLI;
 
   ### DEVELOPMENT / EMSCRIPTEN
@@ -2524,14 +2365,10 @@ with pkgs;
 
   evtest-qt = libsForQt5.callPackage ../applications/misc/evtest-qt { };
 
-  executor = with python3Packages; toPythonApplication executor;
-
   exiftool = perlPackages.ImageExifTool;
 
   expect = tclPackages.expect;
 
-  Fabric = with python3Packages; toPythonApplication fabric;
-
   chewing-editor = libsForQt5.callPackage ../applications/misc/chewing-editor { };
 
   fcitx5 = callPackage ../tools/inputmethods/fcitx5 { };
@@ -2629,8 +2466,6 @@ with pkgs;
 
   gaugePlugins = recurseIntoAttrs (callPackage ../by-name/ga/gauge/plugins { });
 
-  gawd = python3Packages.toPythonApplication python3Packages.gawd;
-
   gawk = callPackage ../tools/text/gawk {
     inherit (darwin) locale;
   };
@@ -2642,8 +2477,6 @@ with pkgs;
 
   gawkInteractive = gawk.override { interactive = true; };
 
-  gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
-
   gitlab-ee = callPackage ../by-name/gi/gitlab/package.nix {
     gitlabEnterprise = true;
   };
@@ -2741,16 +2574,10 @@ with pkgs;
     with-gce = true;
   };
 
-  google-compute-engine = with python3.pkgs; toPythonApplication google-compute-engine;
-
-  gdown = with python3Packages; toPythonApplication gdown;
-
   gpt4all-cuda = gpt4all.override {
     cudaSupport = true;
   };
 
-  gprof2dot = with python3Packages; toPythonApplication gprof2dot;
-
   grails = callPackage ../development/web/grails { jdk = null; };
 
   graylog-6_0 = callPackage ../tools/misc/graylog/6.0.nix { };
@@ -2802,10 +2629,6 @@ with pkgs;
     stdenv = stdenv_32bit;
   };
 
-  gruut = with python3.pkgs; toPythonApplication gruut;
-
-  gruut-ipa = with python3.pkgs; toPythonApplication gruut-ipa;
-
   gssdp = callPackage ../development/libraries/gssdp { };
 
   gssdp_1_6 = callPackage ../development/libraries/gssdp/1.6.nix { };
@@ -2818,16 +2641,12 @@ with pkgs;
 
   gupnp_1_6 = callPackage ../development/libraries/gupnp/1.6.nix { };
 
-  gvm-tools = with python3.pkgs; toPythonApplication gvm-tools;
-
   gzip = callPackage ../tools/compression/gzip { };
 
   haskell-language-server =
     callPackage ../development/tools/haskell/haskell-language-server/withWrapper.nix
       { };
 
-  hassil = with python3Packages; toPythonApplication hassil;
-
   haste-client = callPackage ../tools/misc/haste-client { };
 
   halide = callPackage ../development/compilers/halide {
@@ -2875,16 +2694,10 @@ with pkgs;
 
   hotdoc = python3Packages.callPackage ../development/tools/hotdoc { };
 
-  hpccm = with python3Packages; toPythonApplication hpccm;
-
   html-proofer = callPackage ../tools/misc/html-proofer { };
 
-  httpie = with python3Packages; toPythonApplication httpie;
-
   hue-plus = libsForQt5.callPackage ../applications/misc/hue-plus { };
 
-  humanfriendly = with python3Packages; toPythonApplication humanfriendly;
-
   hw-probe = perlPackages.callPackage ../tools/system/hw-probe { };
 
   hyphen = callPackage ../development/libraries/hyphen { };
@@ -2910,24 +2723,14 @@ with pkgs;
 
   incus-lts = callPackage ../by-name/in/incus/lts.nix { };
 
-  indexed-bzip2 = with python3Packages; toPythonApplication indexed-bzip2;
-
   infisical = callPackage ../development/tools/infisical { };
 
   input-remapper = python3Packages.callPackage ../tools/inputmethods/input-remapper { };
 
-  internetarchive = with python3Packages; toPythonApplication internetarchive;
-
-  iocextract = with python3Packages; toPythonApplication iocextract;
-
-  iocsearcher = with python3Packages; toPythonApplication iocsearcher;
-
   iperf2 = callPackage ../tools/networking/iperf/2.nix { };
   iperf3 = callPackage ../tools/networking/iperf/3.nix { };
   iperf = iperf3;
 
-  i-pi = with python3Packages; toPythonApplication i-pi;
-
   # ipscan is commonly known under the name angryipscanner
   angryipscanner = ipscan;
 
@@ -2951,20 +2754,10 @@ with pkgs;
     usePulseaudio = true;
   };
 
-  jc = with python3Packages; toPythonApplication jc;
-
-  jello = with python3Packages; toPythonApplication jello;
-
   jl = haskellPackages.jl;
 
   jkqtplotter = libsForQt5.callPackage ../development/libraries/jkqtplotter { };
 
-  jpylyzer = with python3Packages; toPythonApplication jpylyzer;
-
-  jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
-
-  json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
-
   jupyter = callPackage ../applications/editors/jupyter { };
 
   jupyter-all = jupyter.override {
@@ -2992,8 +2785,6 @@ with pkgs;
 
   kaffeine = libsForQt5.callPackage ../applications/video/kaffeine { };
 
-  keepkey-agent = with python3Packages; toPythonApplication keepkey-agent;
-
   keybase = callPackage ../tools/security/keybase { };
 
   kbfs = callPackage ../tools/security/keybase/kbfs.nix { };
@@ -3054,16 +2845,8 @@ with pkgs;
 
   matrix-synapse-plugins = recurseIntoAttrs matrix-synapse-unwrapped.plugins;
 
-  maubot = with python3Packages; toPythonApplication maubot;
-
   mautrix-telegram = recurseIntoAttrs (callPackage ../servers/mautrix-telegram { });
 
-  m2r = with python3Packages; toPythonApplication m2r;
-
-  md2gemini = with python3.pkgs; toPythonApplication md2gemini;
-
-  md2pdf = with python3Packages; toPythonApplication md2pdf;
-
   mdcat = callPackage ../tools/text/mdcat {
     inherit (python3Packages) ansi2html;
   };
@@ -3074,8 +2857,6 @@ with pkgs;
 
   mhonarc = perlPackages.MHonArc;
 
-  nanoemoji = with python3Packages; toPythonApplication nanoemoji;
-
   netdata = callPackage ../tools/system/netdata {
     protobuf = protobuf_21;
   };
@@ -3136,10 +2917,6 @@ with pkgs;
 
   node2nix = nodePackages.node2nix;
 
-  ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
-
-  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
-
   inherit (callPackage ../development/tools/lerna { })
     lerna_6
     lerna_8
@@ -3226,8 +3003,6 @@ with pkgs;
 
   linux-gpib = callPackage ../applications/science/electronics/linux-gpib/user.nix { };
 
-  liquidctl = with python3Packages; toPythonApplication liquidctl;
-
   xz = callPackage ../tools/compression/xz { };
 
   madlang = haskell.lib.compose.justStaticExecutables haskellPackages.madlang;
@@ -3239,12 +3014,8 @@ with pkgs;
     mangohud32 = pkgsi686Linux.mangohud;
   };
 
-  marimo = with python3Packages; toPythonApplication marimo;
-
   mbutil = python310Packages.callPackage ../applications/misc/mbutil { };
 
-  mcstatus = with python3Packages; toPythonApplication mcstatus;
-
   miniupnpd = callPackage ../tools/networking/miniupnpd { };
 
   miniupnpd-nftables = callPackage ../tools/networking/miniupnpd { firewall = "nftables"; };
@@ -3257,16 +3028,12 @@ with pkgs;
     pythonPackages = python3Packages;
   };
 
-  mitmproxy = with python3Packages; toPythonApplication mitmproxy;
-
   mjpegtoolsFull = mjpegtools.override {
     withMinimal = false;
   };
 
   mkpasswd = hiPrio (callPackage ../tools/security/mkpasswd { });
 
-  molecule = with python3Packages; toPythonApplication molecule;
-
   moreutils = callPackage ../tools/misc/moreutils {
     docbook-xsl = docbook_xsl;
   };
@@ -3342,17 +3109,6 @@ with pkgs;
     nomad_1_10
     ;
 
-  nth = with python3Packages; toPythonApplication name-that-hash;
-
-  nvchecker =
-    with python3Packages;
-    toPythonApplication (
-      nvchecker.overridePythonAttrs (oldAttrs: {
-        propagatedBuildInputs =
-          oldAttrs.dependencies ++ lib.concatAttrValues oldAttrs.optional-dependencies;
-      })
-    );
-
   nvfetcher = haskell.lib.compose.justStaticExecutables haskellPackages.nvfetcher;
 
   mkgmap = callPackage ../applications/misc/mkgmap { };
@@ -3394,8 +3150,6 @@ with pkgs;
     libXNVCtrl = linuxPackages.nvidia_x11.settings.libXNVCtrl;
   };
 
-  nwdiag = with python3Packages; toPythonApplication nwdiag;
-
   nxdomain = python3.pkgs.callPackage ../tools/networking/nxdomain { };
 
   ofono-phonesim = libsForQt5.callPackage ../development/tools/ofono-phonesim { };
@@ -3404,12 +3158,8 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  ome_zarr = with python3Packages; toPythonApplication ome-zarr;
-
   ophcrack-cli = ophcrack.override { enableGui = false; };
 
-  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
-
   openhantek6022 = libsForQt5.callPackage ../applications/science/electronics/openhantek6022 { };
 
   openmvs = callPackage ../applications/science/misc/openmvs {
@@ -3465,8 +3215,6 @@ with pkgs;
 
   namespaced-openvpn = python3Packages.callPackage ../tools/networking/namespaced-openvpn { };
 
-  update-dotdee = with python3Packages; toPythonApplication update-dotdee;
-
   update-nix-fetchgit = haskell.lib.compose.justStaticExecutables haskellPackages.update-nix-fetchgit;
 
   update-resolv-conf = callPackage ../tools/networking/openvpn/update-resolv-conf.nix { };
@@ -3535,8 +3283,6 @@ with pkgs;
 
   pdd = python3Packages.callPackage ../tools/misc/pdd { };
 
-  pdfminer = with python3Packages; toPythonApplication pdfminer-six;
-
   pdfium-binaries-v8 = pdfium-binaries.override { withV8 = true; };
 
   pdsh = callPackage ../tools/networking/pdsh {
@@ -3585,8 +3331,6 @@ with pkgs;
 
   plexRaw = callPackage ../servers/plex/raw.nix { };
 
-  tabview = with python3Packages; toPythonApplication tabview;
-
   tautulli = python3Packages.callPackage ../servers/tautulli { };
 
   plfit = callPackage ../by-name/pl/plfit/package.nix {
@@ -3613,22 +3357,6 @@ with pkgs;
 
   proxmark3 = libsForQt5.callPackage ../tools/security/proxmark3/default.nix { };
 
-  pycflow2dot = with python3.pkgs; toPythonApplication pycflow2dot;
-
-  pyinfra = with python3Packages; toPythonApplication pyinfra;
-
-  pylint = with python3Packages; toPythonApplication pylint;
-
-  pyocd = with python3Packages; toPythonApplication pyocd;
-
-  pypass = with python3Packages; toPythonApplication pypass;
-
-  pydeps = with python3Packages; toPythonApplication pydeps;
-
-  pywal = with python3Packages; toPythonApplication pywal;
-
-  remarshal = with python3Packages; toPythonApplication remarshal;
-
   riseup-vpn = qt6Packages.callPackage ../tools/networking/bitmask-vpn {
     provider = "riseup";
   };
@@ -3660,12 +3388,6 @@ with pkgs;
 
   radeon-profile = libsForQt5.callPackage ../tools/misc/radeon-profile { };
 
-  rainbowstream = with python3.pkgs; toPythonApplication rainbowstream;
-
-  rapidgzip = with python3Packages; toPythonApplication rapidgzip;
-
-  ratarmount = with python3Packages; toPythonApplication ratarmount;
-
   retext = qt6Packages.callPackage ../applications/editors/retext { };
 
   inherit (callPackage ../tools/security/rekor { })
@@ -3673,10 +3395,6 @@ with pkgs;
     rekor-server
     ;
 
-  rst2pdf = with python3Packages; toPythonApplication rst2pdf;
-
-  rstcheck = with python3Packages; toPythonApplication rstcheck;
-
   rstcheckWithSphinx = rstcheck.overridePythonAttrs (oldAttrs: {
     dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.sphinx;
   });
@@ -3694,16 +3412,12 @@ with pkgs;
 
   remote-exec = python3Packages.callPackage ../tools/misc/remote-exec { };
 
-  reptor = with python3.pkgs; toPythonApplication reptor;
-
   rescuetime = libsForQt5.callPackage ../applications/misc/rescuetime { };
 
   inherit (callPackage ../development/misc/resholve { })
     resholve
     ;
 
-  reuse = with python3.pkgs; toPythonApplication reuse;
-
   rmlint = callPackage ../tools/misc/rmlint {
     inherit (python3Packages) sphinx;
   };
@@ -3714,22 +3428,12 @@ with pkgs;
 
   rsibreak = libsForQt5.callPackage ../applications/misc/rsibreak { };
 
-  rucio = (with python312Packages; toPythonApplication rucio).override {
-    # Pinned to python 3.12 while python313Packages.future does not evaluate and
-    # until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
-    python3Packages = python312Packages;
-  };
-
   rubocop = rubyPackages.rubocop;
 
   ruby-lsp = rubyPackages.ruby-lsp;
 
   s3cmd = python3Packages.callPackage ../tools/networking/s3cmd { };
 
-  s3-credentials = with python3Packages; toPythonApplication s3-credentials;
-
-  safety-cli = with python3.pkgs; toPythonApplication safety;
-
   sasview = callPackage ../applications/science/misc/sasview { };
 
   saunafs = callPackage ../by-name/sa/saunafs/package.nix {
@@ -3743,17 +3447,10 @@ with pkgs;
 
   segger-jlink-headless = callPackage ../by-name/se/segger-jlink/package.nix { headless = true; };
 
-  semgrep = python3.pkgs.toPythonApplication python3.pkgs.semgrep;
   inherit (semgrep.passthru) semgrep-core;
 
-  seqdiag = with python3Packages; toPythonApplication seqdiag;
-
   shellify = haskellPackages.shellify.bin;
 
-  shiv = with python3Packages; toPythonApplication shiv;
-
-  slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
-
   # aka., pgp-tools
   simplescreenrecorder = libsForQt5.callPackage ../applications/video/simplescreenrecorder { };
 
@@ -3789,10 +3486,6 @@ with pkgs;
 
   spoof-mac = python3Packages.callPackage ../tools/networking/spoof-mac { };
 
-  stm32loader = with python3Packages; toPythonApplication stm32loader;
-
-  solc-select = with python3Packages; toPythonApplication solc-select;
-
   splot = haskell.lib.compose.justStaticExecutables haskellPackages.splot;
 
   sshfs = sshfs-fuse; # added 2017-08-14
@@ -3814,8 +3507,6 @@ with pkgs;
     openssl = openssl.override { withZlib = true; };
   };
 
-  staticjinja = with python3.pkgs; toPythonApplication staticjinja;
-
   stoken = callPackage ../tools/security/stoken (config.stoken or { });
 
   stutter = haskell.lib.compose.justStaticExecutables haskellPackages.stutter;
@@ -3828,8 +3519,6 @@ with pkgs;
 
   su = shadow.su;
 
-  subzerod = with python3Packages; toPythonApplication subzerod;
-
   system-config-printer = callPackage ../tools/misc/system-config-printer {
     libxml2 = libxml2Python;
   };
@@ -3882,22 +3571,12 @@ with pkgs;
 
   trackma-qt = trackma.override { withQT = true; };
 
-  trezorctl = with python3Packages; toPythonApplication trezor;
-
-  trezor-agent = with python3Packages; toPythonApplication trezor-agent;
-
-  ttp = with python3.pkgs; toPythonApplication ttp;
-
   trace-cmd = callPackage ../os-specific/linux/trace-cmd { };
 
   kernelshark = qt6Packages.callPackage ../os-specific/linux/trace-cmd/kernelshark.nix { };
 
   translatelocally-models = recurseIntoAttrs (callPackages ../misc/translatelocally-models { });
 
-  translatepy = with python3.pkgs; toPythonApplication translatepy;
-
-  trytond = with python3Packages; toPythonApplication trytond;
-
   ttfautohint-nox = ttfautohint.override { enableGUI = false; };
 
   twilight = callPackage ../tools/graphics/twilight {
@@ -3915,10 +3594,6 @@ with pkgs;
 
   unetbootin = libsForQt5.callPackage ../tools/cd-dvd/unetbootin { };
 
-  unrpa = with python3Packages; toPythonApplication unrpa;
-
-  usort = with python3Packages; toPythonApplication usort;
-
   vacuum = libsForQt5.callPackage ../applications/networking/instant-messengers/vacuum { };
 
   video2midi = callPackage ../tools/audio/video2midi {
@@ -4027,8 +3702,6 @@ with pkgs;
   varnishPackages = varnish77Packages;
   varnish = varnishPackages.varnish;
 
-  vncdo = with python3Packages; toPythonApplication vncdo;
-
   # An alias to work around the splicing incidents
   # Related:
   # https://github.com/NixOS/nixpkgs/issues/204303
@@ -4052,8 +3725,6 @@ with pkgs;
 
   xdeltaUnstable = callPackage ../tools/compression/xdelta/unstable.nix { };
 
-  xdot = with python3Packages; toPythonApplication xdot;
-
   libxfs = xfsprogs.dev;
 
   xmlto = callPackage ../tools/typesetting/xmlto {
@@ -4066,8 +3737,6 @@ with pkgs;
     inherit (texFunctions) fontsConf;
   };
 
-  yapf = with python3Packages; toPythonApplication yapf;
-
   yarn-berry_4 = yarn-berry.override { berryVersion = 4; };
   yarn-berry_4-fetcher = callPackage ../by-name/ya/yarn-berry/fetcher {
     yarn-berry = yarn-berry_4;
@@ -4086,8 +3755,6 @@ with pkgs;
     fixup_yarn_lock
     ;
 
-  yamllint = with python3Packages; toPythonApplication yamllint;
-
   # To expose more packages for Yi, override the extraPackages arg.
   yi = callPackage ../applications/editors/yi/wrapper.nix { };
 
@@ -4125,8 +3792,6 @@ with pkgs;
 
   fishPlugins = recurseIntoAttrs (callPackage ../shells/fish/plugins { });
 
-  powerline = with python3Packages; toPythonApplication powerline;
-
   ### DEVELOPMENT / COMPILERS
   temurin-bin-25 = javaPackages.compiler.temurin-bin.jdk-25;
   temurin-jre-bin-25 = javaPackages.compiler.temurin-bin.jre-25;
@@ -4259,8 +3924,6 @@ with pkgs;
     else
       callPackage ../development/compilers/fbc { };
 
-  filecheck = with python3Packages; toPythonApplication filecheck;
-
   flutterPackages-bin = recurseIntoAttrs (callPackage ../development/compilers/flutter { });
   flutterPackages-source = recurseIntoAttrs (
     callPackage ../development/compilers/flutter { useNixpkgsEngine = true; }
@@ -5182,15 +4845,11 @@ with pkgs;
     icu = icu67;
   };
 
-  vcard = python3Packages.toPythonApplication python3Packages.vcard;
-
   inherit (callPackage ../development/compilers/vala { })
     vala_0_56
     vala
     ;
 
-  vyper = with python3Packages; toPythonApplication vyper;
-
   wrapCCWith =
     {
       cc,
@@ -5682,12 +5341,8 @@ with pkgs;
 
   pythonDocs = recurseIntoAttrs (callPackage ../development/interpreters/python/cpython/docs { });
 
-  svg2tikz = with python3.pkgs; toPythonApplication svg2tikz;
-
   poetryPlugins = recurseIntoAttrs poetry.plugins;
 
-  pipx = with python3.pkgs; toPythonApplication pipx;
-
   pipewire = callPackage ../development/libraries/pipewire {
     # ffmpeg depends on SDL2 which depends on pipewire by default.
     # Break the cycle by depending on ffmpeg-headless.
@@ -5841,12 +5496,6 @@ with pkgs;
     alloy
     ;
 
-  anybadge = with python3Packages; toPythonApplication anybadge;
-
-  ansible = python3Packages.toPythonApplication python3Packages.ansible-core;
-
-  ansible-builder = with python3Packages; toPythonApplication ansible-builder;
-
   yakut = python3Packages.callPackage ../development/tools/misc/yakut { };
 
   ### DEVELOPMENT / TOOLS / LANGUAGE-SERVERS
@@ -5886,8 +5535,6 @@ with pkgs;
 
   libastyle = astyle.override { asLibrary = true; };
 
-  aws-adfs = with python3Packages; toPythonApplication aws-adfs;
-
   electron-source = callPackage ../development/tools/electron { };
 
   inherit (callPackages ../development/tools/electron/binary { })
@@ -5934,8 +5581,6 @@ with pkgs;
 
   automake118x = callPackage ../development/tools/misc/automake/automake-1.18.x.nix { };
 
-  bandit = with python3Packages; toPythonApplication bandit;
-
   bazel = bazel_7;
 
   bazel_7 = callPackage ../by-name/ba/bazel_7/package.nix {
@@ -6035,10 +5680,6 @@ with pkgs;
     wrapGas = true;
   };
 
-  black = with python3Packages; toPythonApplication black;
-
-  black-macchiato = with python3Packages; toPythonApplication black-macchiato;
-
   buck = callPackage ../development/tools/build-managers/buck {
     python3 = python311;
   };
@@ -6066,8 +5707,6 @@ with pkgs;
   libbpf = callPackage ../os-specific/linux/libbpf { };
   libbpf_0 = callPackage ../os-specific/linux/libbpf/0.x.nix { };
 
-  bundlewrap = with python3.pkgs; toPythonApplication bundlewrap;
-
   # Wrapper that works as gcc or g++
   # It can be used by setting in nixpkgs config like this, for example:
   #    replaceStdenv = { pkgs }: pkgs.ccacheStdenv;
@@ -6129,8 +5768,6 @@ with pkgs;
 
   chruby = callPackage ../development/tools/misc/chruby { rubies = null; };
 
-  cookiecutter = with python3Packages; toPythonApplication cookiecutter;
-
   ctags = callPackage ../development/tools/misc/ctags { };
 
   ctagsWrapped = callPackage ../development/tools/misc/ctags/wrapped.nix { };
@@ -6158,14 +5795,10 @@ with pkgs;
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
-  credstash = with python3Packages; toPythonApplication credstash;
-
   creduce = callPackage ../development/tools/misc/creduce {
     inherit (llvmPackages_18) llvm libclang;
   };
 
-  css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
-
   cvise = python3Packages.callPackage ../development/tools/misc/cvise {
     # cvise needs a port to latest llvm-21:
     #   https://github.com/marxin/cvise/issues/340
@@ -6177,8 +5810,6 @@ with pkgs;
     includeUnfree = true;
   };
 
-  dbt = with python3Packages; toPythonApplication dbt-core;
-
   devbox = callPackage ../development/tools/devbox { buildGoModule = buildGo124Module; };
 
   libcxx = llvmPackages.libcxx;
@@ -6230,12 +5861,6 @@ with pkgs;
         binutils = binutils;
       };
 
-  docutils = with python3Packages; toPythonApplication docutils;
-
-  doit = with python3Packages; toPythonApplication doit;
-
-  dot2tex = with python3.pkgs; toPythonApplication dot2tex;
-
   doxygen = callPackage ../development/tools/documentation/doxygen {
     qt6 = null;
   };
@@ -6284,8 +5909,6 @@ with pkgs;
   gradle_9 = gradle-packages.gradle_9.wrapped;
   gradle = gradle-packages.gradle.wrapped;
 
-  griffe = with python3Packages; toPythonApplication griffe;
-
   gwrap = g-wrap;
   g-wrap = callPackage ../by-name/g-/g-wrap/package.nix {
     guile = guile_2_2;
@@ -6314,8 +5937,6 @@ with pkgs;
     inochi-session
     ;
 
-  jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
-
   kustomize = callPackage ../development/tools/kustomize { };
 
   kustomize_3 = callPackage ../development/tools/kustomize/3.nix { };
@@ -6334,8 +5955,6 @@ with pkgs;
     inherit (darwin) sigtool;
   };
 
-  lit = with python3Packages; toPythonApplication lit;
-
   massif-visualizer = libsForQt5.callPackage ../development/tools/analysis/massif-visualizer { };
 
   maven3 = maven;
@@ -6345,19 +5964,9 @@ with pkgs;
 
   meraki-cli = python3Packages.callPackage ../tools/admin/meraki-cli { };
 
-  python-matter-server =
-    with python3Packages;
-    toPythonApplication (
-      python-matter-server.overridePythonAttrs (oldAttrs: {
-        dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.server;
-      })
-    );
-
   minizinc = callPackage ../development/tools/minizinc { };
   minizincide = qt6Packages.callPackage ../development/tools/minizinc/ide.nix { };
 
-  mkdocs = with python3Packages; toPythonApplication mkdocs;
-
   mold = wrapBintoolsWith {
     bintools = mold-unwrapped;
     extraBuildCommands = ''
@@ -6395,10 +6004,6 @@ with pkgs;
 
   obelisk = callPackage ../development/tools/ocaml/obelisk { menhir = ocamlPackages.menhir; };
 
-  openai = with python3Packages; toPythonApplication openai;
-
-  openai-whisper = with python3.pkgs; toPythonApplication openai-whisper;
-
   openocd-rp2040 = openocd.overrideAttrs (old: {
     pname = "openocd-rp2040";
     src = fetchFromGitHub {
@@ -6429,8 +6034,6 @@ with pkgs;
 
   patchelfUnstable = lowPrio (callPackage ../development/tools/misc/patchelf/unstable.nix { });
 
-  pgcli = with pkgs.python3Packages; toPythonApplication pgcli;
-
   pkgconf-unwrapped = libpkgconf;
 
   pkgconf = callPackage ../build-support/pkg-config-wrapper {
@@ -6452,18 +6055,12 @@ with pkgs;
 
   portableService = callPackage ../build-support/portable-service { };
 
-  pyprof2calltree = with python3Packages; toPythonApplication pyprof2calltree;
-
   premake4 = callPackage ../development/tools/misc/premake { };
 
   premake5 = callPackage ../development/tools/misc/premake/5.nix { };
 
   premake = premake4;
 
-  pycobertura = with python3Packages; toPythonApplication pycobertura;
-
-  pycritty = with python3Packages; toPythonApplication pycritty;
-
   qtcreator = qt6Packages.callPackage ../development/tools/qtcreator {
     llvmPackages = llvmPackages_21;
     stdenv = llvmPackages_21.stdenv;
@@ -6492,8 +6089,6 @@ with pkgs;
 
   inherit (regclient) regbot regctl regsync;
 
-  reno = with python3Packages; toPythonApplication reno;
-
   replace-secret = callPackage ../build-support/replace-secret/replace-secret.nix { };
 
   inherit (callPackage ../development/tools/replay-io { })
@@ -6505,8 +6100,6 @@ with pkgs;
     rescript-editor-analysis = vscode-extensions.chenglou92.rescript-vscode.rescript-editor-analysis;
   };
 
-  rnginline = with python3Packages; toPythonApplication rnginline;
-
   rr = callPackage ../development/tools/analysis/rr { };
 
   muonStandalone = muon.override {
@@ -6541,8 +6134,6 @@ with pkgs;
   # pandoc takes long to build and documentation isn't needed for just running the cli
   shellcheck-minimal = haskell.lib.compose.justStaticExecutables shellcheck.unwrapped;
 
-  speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
-
   splint = callPackage ../development/tools/analysis/splint {
     flex = flex_2_5_35;
   };
@@ -6556,10 +6147,6 @@ with pkgs;
     protobuf = protobuf_21;
   };
 
-  sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
-
-  sqlmap = with python3Packages; toPythonApplication sqlmap;
-
   c0 = callPackage ../development/compilers/c0 {
     stdenv = if stdenv.hostPlatform.isDarwin then gccStdenv else stdenv;
   };
@@ -6647,14 +6234,6 @@ with pkgs;
 
   xxdiff-tip = xxdiff;
 
-  yq = python3.pkgs.toPythonApplication python3.pkgs.yq;
-
-  mypy = with python3Packages; toPythonApplication mypy;
-
-  mypy-protobuf = with python3Packages; toPythonApplication mypy-protobuf;
-
-  basedmypy = with python3Packages; toPythonApplication basedmypy;
-
   ### DEVELOPMENT / LIBRARIES
 
   abseil-cpp_202103 = callPackage ../development/libraries/abseil-cpp/202103.nix { };
@@ -6671,12 +6250,8 @@ with pkgs;
   allegro4 = callPackage ../development/libraries/allegro { };
   allegro5 = callPackage ../development/libraries/allegro/5.nix { };
 
-  ansi2html = with python3.pkgs; toPythonApplication ansi2html;
-
   appstream = callPackage ../development/libraries/appstream { };
 
-  argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;
-
   asio_1_32_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.32.0"; };
   asio_1_36_0 = callPackage ../by-name/as/asio/package.nix { asioVersion = "1.36.0"; };
 
@@ -6963,8 +6538,6 @@ with pkgs;
     inherit (darwin) DarwinTools;
   };
 
-  ghp-import = with python3Packages; toPythonApplication ghp-import;
-
   ghcid = haskellPackages.ghcid.bin;
 
   graphia = qt6Packages.callPackage ../applications/science/misc/graphia { };
@@ -7295,8 +6868,6 @@ with pkgs;
 
   icu = icu76;
 
-  idasen = with python3Packages; toPythonApplication idasen;
-
   imlib2Full = imlib2.override {
     # Compilation error on Darwin with librsvg. For more information see:
     # https://github.com/NixOS/nixpkgs/pull/166452#issuecomment-1090725613
@@ -7504,8 +7075,6 @@ with pkgs;
     inherit (lomiri) cmake-extras;
   };
 
-  libretranslate = with python3.pkgs; toPythonApplication libretranslate;
-
   librsb = callPackage ../development/libraries/librsb {
     # Taken from https://build.opensuse.org/package/view_file/science/librsb/librsb.spec
     memHierarchy = "L3:16/64/8192K,L2:16/64/2048K,L1:8/64/16K";
@@ -7815,8 +7384,6 @@ with pkgs;
 
   mpeg2dec = libmpeg2;
 
-  msoffcrypto-tool = with python3.pkgs; toPythonApplication msoffcrypto-tool;
-
   mpich = callPackage ../development/libraries/mpich {
     automake = automake116x;
     ch4backend = libfabric;
@@ -7827,8 +7394,6 @@ with pkgs;
     withPm = [ ];
   };
 
-  mygpoclient = with python3.pkgs; toPythonApplication mygpoclient;
-
   nanovna-saver = libsForQt5.callPackage ../applications/science/electronics/nanovna-saver { };
 
   nemo-qml-plugin-dbus = libsForQt5.callPackage ../development/libraries/nemo-qml-plugin-dbus { };
@@ -7945,90 +7510,417 @@ with pkgs;
   opencolorio = callPackage ../development/libraries/opencolorio { };
   opencolorio_1 = callPackage ../development/libraries/opencolorio/1.x.nix { };
 
+  # keep-sorted start
+  Fabric = with python3Packages; toPythonApplication fabric;
+  acquire = with python3Packages; toPythonApplication acquire;
+  actdiag = with python3Packages; toPythonApplication actdiag;
   aggregate6 = with python3Packages; toPythonApplication aggregate6;
+  aioblescan = with python3Packages; toPythonApplication aioblescan;
+  androguard = with python3Packages; toPythonApplication androguard;
+  ansi2html = with python3Packages; toPythonApplication ansi2html;
+  ansible = with python3Packages; toPythonApplication ansible-core;
+  ansible-builder = with python3Packages; toPythonApplication ansible-builder;
+  anybadge = with python3Packages; toPythonApplication anybadge;
+  aocd = with python3Packages; toPythonApplication aocd;
+  apprise = with python3Packages; toPythonApplication apprise;
+  arelle = with python3Packages; toPythonApplication arelle;
+  argparse-manpage = with python3Packages; toPythonApplication argparse-manpage;
   atopile = with python3Packages; toPythonApplication atopile;
+  auditwheel = with python3Packages; toPythonApplication auditwheel;
+  autoflake = with python3Packages; toPythonApplication autoflake;
+  aws-adfs = with python3Packages; toPythonApplication aws-adfs;
   badsecrets = with python3Packages; toPythonApplication badsecrets;
-  bump-my-version = with python3Packages; toPythonApplication bump-my-version;
+  bandit = with python3Packages; toPythonApplication bandit;
+  basedmypy = with python3Packages; toPythonApplication basedmypy;
+  beancount = with python3Packages; toPythonApplication beancount;
+  beancount-black = with python3Packages; toPythonApplication beancount-black;
+  beancount_2 = with python3Packages; toPythonApplication beancount_2;
+  beanhub-cli = with python3Packages; toPythonApplication beanhub-cli;
+  beanquery = with python3Packages; toPythonApplication beanquery;
+  beautysh = with python3Packages; toPythonApplication beautysh;
   beets = with python3Packages; toPythonApplication beets;
   beets-minimal = with python3Packages; toPythonApplication beets-minimal;
+  behave = with python3Packages; toPythonApplication behave;
+  biliass = with python3Packages; toPythonApplication biliass;
+  black = with python3Packages; toPythonApplication black;
+  black-macchiato = with python3Packages; toPythonApplication black-macchiato;
+  blacken-docs = with python3Packages; toPythonApplication blacken-docs;
   ble-serial = with python3Packages; toPythonApplication ble-serial;
-  cardimpose = with python3Packages; toPythonApplication cardimpose;
+  blockdiag = with python3Packages; toPythonApplication blockdiag;
+  blocksat-cli = with python3Packages; toPythonApplication blocksat-cli;
+  bloodhound-py = with python3Packages; toPythonApplication bloodhound-py;
+  breezy = with python3Packages; toPythonApplication breezy;
+  buildcatrust = with python3Packages; toPythonApplication buildcatrust;
+  bump-my-version = with python3Packages; toPythonApplication bump-my-version;
+  bump2version = with python3Packages; toPythonApplication bump2version;
+  bundlewrap = with python3Packages; toPythonApplication bundlewrap;
   cairosvg = with python3Packages; toPythonApplication cairosvg;
+  cardimpose = with python3Packages; toPythonApplication cardimpose;
+  cdxj-indexer = with python3Packages; toPythonApplication cdxj-indexer;
   certbot = with python3Packages; toPythonApplication certbot;
+  certipy = with python3Packages; toPythonApplication certipy-ad;
+  cffconvert = with python3Packages; toPythonApplication cffconvert;
+  circus = with python3Packages; toPythonApplication circus;
+  cleanit = with python3Packages; toPythonApplication cleanit;
+  clevercsv = with python3Packages; toPythonApplication clevercsv;
+  clickgen = with python3Packages; toPythonApplication clickgen;
+  clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
   cloudcheck = with python3Packages; toPythonApplication cloudcheck;
   colcon = with python3Packages; toPythonApplication colcon;
-  controku = with python3Packages; toPythonApplication (controku.override { buildApplication = true; });
-  copier = with python3Packages; toPythonApplication python3Packages.copier;
+  coloredlogs = with python3Packages; toPythonApplication coloredlogs;
+  cookiecutter = with python3Packages; toPythonApplication cookiecutter;
+  copier = with python3Packages; toPythonApplication copier;
+  corsair = with python3Packages; toPythonApplication corsair-scan;
+  cot = with python3Packages; toPythonApplication cot;
+  credstash = with python3Packages; toPythonApplication credstash;
   crewai = with python3Packages; toPythonApplication crewai;
+  crossplane = with python3Packages; toPythonApplication crossplane;
   crypt4gh = with python3Packages; toPythonApplication crypt4gh;
   cryptolyzer = with python3Packages; toPythonApplication cryptolyzer;
   csaf-tool = with python3Packages; toPythonApplication csaf-tool;
+  css-html-js-minify = with python3Packages; toPythonApplication css-html-js-minify;
+  csv2md = with python3Packages; toPythonApplication csv2md;
+  cve = with python3Packages; toPythonApplication cvelib;
   cynthion = with python3Packages; toPythonApplication cynthion;
+  dataclass-wizard = with python3Packages; toPythonApplication dataclass-wizard;
+  datalad = with python3Packages; toPythonApplication datalad;
+  datalad-gooey = with python3Packages; toPythonApplication datalad-gooey;
   datamodel-code-generator = with python3Packages; toPythonApplication datamodel-code-generator;
+  datasette = with python3Packages; toPythonApplication datasette;
+  dbt = with python3Packages; toPythonApplication dbt-core;
+  deep-translator = with python3Packages; toPythonApplication deep-translator;
+  deepdiff = with python3Packages; toPythonApplication deepdiff;
+  dehinter = with python3Packages; toPythonApplication dehinter;
+  detect-secrets = with python3Packages; toPythonApplication detect-secrets;
+  diceware = with python3Packages; toPythonApplication diceware;
+  dinghy = with python3Packages; toPythonApplication dinghy;
+  dkimpy = with python3Packages; toPythonApplication dkimpy;
+  dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
   docling = with python3Packages; toPythonApplication docling;
+  docutils = with python3Packages; toPythonApplication docutils;
+  dodgy = with python3Packages; toPythonApplication dodgy;
+  doit = with python3Packages; toPythonApplication doit;
+  dot2tex = with python3Packages; toPythonApplication dot2tex;
+  duden = with python3Packages; toPythonApplication duden;
+  dvc = with python3Packages; toPythonApplication dvc;
+  easyocr = with python3Packages; toPythonApplication easyocr;
+  executor = with python3Packages; toPythonApplication executor;
   eyed3 = with python3Packages; toPythonApplication eyed3;
-  fava = with python3Packages; toPythonApplication fava;
   fastapi-cli = with python3Packages; toPythonApplication fastapi-cli;
+  fava = with python3Packages; toPythonApplication fava;
   fava-investor = with python3Packages; toPythonApplication fava-investor;
+  filecheck = with python3Packages; toPythonApplication filecheck;
   files-to-prompt = with python3Packages; toPythonApplication files-to-prompt;
   flask-unsign = with python3Packages; toPythonApplication flask-unsign;
+  font-v = with python3Packages; toPythonApplication font-v;
+  fontbakery = with python3Packages; toPythonApplication fontbakery;
+  foxdot = with python3Packages; toPythonApplication foxdot;
+  gawd = with python3Packages; toPythonApplication gawd;
+  gdown = with python3Packages; toPythonApplication gdown;
   gfal2-util = with python3Packages; toPythonApplication gfal2-util;
+  ghp-import = with python3Packages; toPythonApplication ghp-import;
+  ghrepo-stats = with python3Packages; toPythonApplication ghrepo-stats;
+  gibberish-detector = with python3Packages; toPythonApplication gibberish-detector;
+  gistyc = with python3Packages; toPythonApplication gistyc;
+  git-filter-repo = with python3Packages; toPythonApplication git-filter-repo;
+  git-revise = with python3Packages; toPythonApplication git-revise;
+  github-to-sqlite = with python3Packages; toPythonApplication github-to-sqlite;
   gitingest = with python3Packages; toPythonApplication gitingest;
+  google-compute-engine = with python3Packages; toPythonApplication google-compute-engine;
+  gprof2dot = with python3Packages; toPythonApplication gprof2dot;
   granian = with python3Packages; toPythonApplication granian;
+  griffe = with python3Packages; toPythonApplication griffe;
+  gruut = with python3Packages; toPythonApplication gruut;
+  gruut-ipa = with python3Packages; toPythonApplication gruut-ipa;
+  gvm-tools = with python3Packages; toPythonApplication gvm-tools;
+  hachoir = with python3Packages; toPythonApplication hachoir;
+  hassil = with python3Packages; toPythonApplication hassil;
+  hjson = with python3Packages; toPythonApplication hjson;
+  hledger-utils = with python3Packages; toPythonApplication hledger-utils;
+  hocr-tools = with python3Packages; toPythonApplication hocr-tools;
+  hpccm = with python3Packages; toPythonApplication hpccm;
+  httpie = with python3Packages; toPythonApplication httpie;
+  humanfriendly = with python3Packages; toPythonApplication humanfriendly;
+  hwi = with python3Packages; toPythonApplication hwi;
+  hy = with python3Packages; toPythonApplication hy;
+  hyperglot = with python3Packages; toPythonApplication hyperglot;
+  i-pi = with python3Packages; toPythonApplication i-pi;
   icdiff = with python3Packages; toPythonApplication icdiff;
+  idasen = with python3Packages; toPythonApplication idasen;
+  img2pdf = with python3Packages; toPythonApplication img2pdf;
+  indexed-bzip2 = with python3Packages; toPythonApplication indexed-bzip2;
+  intensity-normalization = with python3Packages; toPythonApplication intensity-normalization;
+  internetarchive = with python3Packages; toPythonApplication internetarchive;
+  iocextract = with python3Packages; toPythonApplication iocextract;
+  iocsearcher = with python3Packages; toPythonApplication iocsearcher;
   isort = with python3Packages; toPythonApplication isort;
+  j2lint = with python3Packages; toPythonApplication j2lint;
+  jc = with python3Packages; toPythonApplication jc;
+  jello = with python3Packages; toPythonApplication jello;
+  jenkins-job-builder = with python3Packages; toPythonApplication jenkins-job-builder;
+  jpylyzer = with python3Packages; toPythonApplication jpylyzer;
+  jsbeautifier = with python3Packages; toPythonApplication jsbeautifier;
   json-repair = with python3Packages; toPythonApplication json-repair;
+  json-schema-for-humans = with python3Packages; toPythonApplication json-schema-for-humans;
+  kaggle = with python3Packages; toPythonApplication kaggle;
+  keepkey-agent = with python3Packages; toPythonApplication keepkey-agent;
+  klaus = with python3Packages; toPythonApplication klaus;
   kubernetes-validate = with python3Packages; toPythonApplication kubernetes-validate;
   langgraph-cli = with python3Packages; toPythonApplication langgraph-cli;
   lastversion = with python3Packages; toPythonApplication lastversion;
+  latex2mathml = with python3Packages; toPythonApplication latex2mathml;
+  ldapdomaindump = with python3Packages; toPythonApplication ldapdomaindump;
+  leanblueprint = with python3Packages; toPythonApplication leanblueprint;
+  ledger-agent = with python3Packages; toPythonApplication ledger-agent;
+  lexicon = with python3Packages; toPythonApplication dns-lexicon;
+  libfx2 = with python3Packages; toPythonApplication fx2;
+  libretranslate = with python3Packages; toPythonApplication libretranslate;
+  liquidctl = with python3Packages; toPythonApplication liquidctl;
+  lit = with python3Packages; toPythonApplication lit;
   litestar = with python3Packages; toPythonApplication litestar;
+  luddite = with python3Packages; toPythonApplication luddite;
+  m2r = with python3Packages; toPythonApplication m2r;
+  maestral = with python3Packages; toPythonApplication maestral;
+  magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
+  magika = with python3Packages; toPythonApplication magika;
   mallard-ducktype = with python3Packages; toPythonApplication mallard-ducktype;
+  marimo = with python3Packages; toPythonApplication marimo;
   mat2 = with python3Packages; toPythonApplication mat2;
+  materialx = with python3Packages; toPythonApplication materialx;
+  maubot = with python3Packages; toPythonApplication maubot;
   mcdreforged = with python3Packages; toPythonApplication mcdreforged;
+  mcstatus = with python3Packages; toPythonApplication mcstatus;
+  md2gemini = with python3Packages; toPythonApplication md2gemini;
+  md2pdf = with python3Packages; toPythonApplication md2pdf;
   mike = with python3Packages; toPythonApplication mike;
+  minari = with python3Packages; toPythonApplication minari;
+  mitmproxy = with python3Packages; toPythonApplication mitmproxy;
+  mkdocs = with python3Packages; toPythonApplication mkdocs;
+  molbar = with python3Packages; toPythonApplication molbar;
+  molecule = with python3Packages; toPythonApplication molecule;
+  msoffcrypto-tool = with python3Packages; toPythonApplication msoffcrypto-tool;
+  mullvad-closest = with python3Packages; toPythonApplication mullvad-closest;
+  myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
+  mygpoclient = with python3Packages; toPythonApplication mygpoclient;
   myjwt = with python3Packages; toPythonApplication myjwt;
+  mypy = with python3Packages; toPythonApplication mypy;
+  mypy-protobuf = with python3Packages; toPythonApplication mypy-protobuf;
+  nanoemoji = with python3Packages; toPythonApplication nanoemoji;
   nipap = with python3Packages; toPythonApplication nipap;
+  nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
+  nixpkgs-pytools = with python3Packages; toPythonApplication nixpkgs-pytools;
   nodeenv = with python3Packages; toPythonApplication nodeenv;
+  nodepy-runtime = with python3Packages; toPythonApplication nodepy-runtime;
   nose2pytest = with python3Packages; toPythonApplication nose2pytest;
+  notus-scanner = with python3Packages; toPythonApplication notus-scanner;
+  nsz = with python3Packages; toPythonApplication nsz;
+  nth = with python3Packages; toPythonApplication name-that-hash;
+  nwdiag = with python3Packages; toPythonApplication nwdiag;
+  ocrmypdf = with python3Packages; toPythonApplication ocrmypdf;
   oddsprout = with python3Packages; toPythonApplication oddsprout;
+  oletools = with python3Packages; toPythonApplication oletools;
+  ome_zarr = with python3Packages; toPythonApplication ome-zarr;
+  online-judge-tools = with python3Packages; toPythonApplication online-judge-tools;
   online-judge-verify-helper = with python3Packages; toPythonApplication online-judge-verify-helper;
+  open-interpreter = with python3Packages; toPythonApplication open-interpreter;
+  openai = with python3Packages; toPythonApplication openai;
+  openai-whisper = with python3Packages; toPythonApplication openai-whisper;
+  openrazer-daemon = with python3Packages; toPythonApplication openrazer-daemon;
+  papis = with python3Packages; toPythonApplication papis;
+  patool = with python3Packages; toPythonApplication patool;
+  pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
+  pdfminer = with python3Packages; toPythonApplication pdfminer-six;
+  pgcli = with python3Packages; toPythonApplication pgcli;
   phart = with python3Packages; toPythonApplication phart;
+  philipstv = with python3Packages; toPythonApplication philipstv;
+  pijuice = with python3Packages; toPythonApplication pijuice;
+  pinboard = with python3Packages; toPythonApplication pinboard;
+  pipx = with python3Packages; toPythonApplication pipx;
+  pixcat = with python3Packages; toPythonApplication pixcat;
+  pnglatex = with python3Packages; toPythonApplication pnglatex;
+  powerline = with python3Packages; toPythonApplication powerline;
+  protonup-ng = with python3Packages; toPythonApplication protonup-ng;
+  pwntools = with python3Packages; toPythonApplication pwntools;
+  py-wacz = with python3Packages; toPythonApplication wacz;
+  py65 = with python3Packages; toPythonApplication py65;
+  py7zr = with python3Packages; toPythonApplication py7zr;
+  pycflow2dot = with python3Packages; toPythonApplication pycflow2dot;
+  pycobertura = with python3Packages; toPythonApplication pycobertura;
+  pycoin = with python3Packages; toPythonApplication pycoin;
+  pycritty = with python3Packages; toPythonApplication pycritty;
+  pydeps = with python3Packages; toPythonApplication pydeps;
   pyglossary = with python3Packages; toPythonApplication (pyglossary.override { enableCmd = true; });
-  pyglossary-gui = with python3Packages; toPythonApplication (pyglossary.override { enableGui = true; enableCmd = true; });
+  pyinfra = with python3Packages; toPythonApplication pyinfra;
+  pylint = with python3Packages; toPythonApplication pylint;
   pynitrokey = with python3Packages; toPythonApplication pynitrokey;
+  pyocd = with python3Packages; toPythonApplication pyocd;
+  pypass = with python3Packages; toPythonApplication pypass;
+  pypiserver = with python3Packages; toPythonApplication pypiserver;
+  pyprof2calltree = with python3Packages; toPythonApplication pyprof2calltree;
+  pyupgrade = with python3Packages; toPythonApplication pyupgrade;
+  pywal = with python3Packages; toPythonApplication pywal;
+  rainbowstream = with python3Packages; toPythonApplication rainbowstream;
+  rapidgzip = with python3Packages; toPythonApplication rapidgzip;
+  ratarmount = with python3Packages; toPythonApplication ratarmount;
   rdbtools = with python3Packages; toPythonApplication rdbtools;
+  readmdict = with python3Packages; toPythonApplication readmdict;
+  remarshal = with python3Packages; toPythonApplication remarshal;
   rembg = with python3Packages; toPythonApplication (rembg.override { withCli = true; });
+  reno = with python3Packages; toPythonApplication reno;
+  reptor = with python3Packages; toPythonApplication reptor;
+  reuse = with python3Packages; toPythonApplication reuse;
+  rnginline = with python3Packages; toPythonApplication rnginline;
   rns = with python3Packages; toPythonApplication rns;
+  ropgadget = with python3Packages; toPythonApplication ropgadget;
+  rst2pdf = with python3Packages; toPythonApplication rst2pdf;
+  rstcheck = with python3Packages; toPythonApplication rstcheck;
+  s3-credentials = with python3Packages; toPythonApplication s3-credentials;
+  safety-cli = with python3Packages; toPythonApplication safety;
   sarif-tools = with python3Packages; toPythonApplication sarif-tools;
   sbom2dot = with python3Packages; toPythonApplication sbom2dot;
   sbom4files = with python3Packages; toPythonApplication sbom4files;
+  scalene = with python3Packages; toPythonApplication scalene;
+  scour = with python3Packages; toPythonApplication scour;
   scspell = with python3Packages; toPythonApplication scspell;
+  sdkmanager = with python3Packages; toPythonApplication sdkmanager;
+  semgrep = with python3Packages; toPythonApplication semgrep;
+  seqdiag = with python3Packages; toPythonApplication seqdiag;
+  sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
+  shaperglot = with python3Packages; toPythonApplication shaperglot;
+  shiv = with python3Packages; toPythonApplication shiv;
+  sieveshell = with python3Packages; toPythonApplication managesieve;
+  slither-analyzer = with python3Packages; toPythonApplication slither-analyzer;
   snappy-topology = with python3Packages; toPythonApplication snappy;
+  snscrape = with python3Packages; toPythonApplication snscrape;
+  socialscan = with python3Packages; toPythonApplication socialscan;
+  solc-select = with python3Packages; toPythonApplication solc-select;
+  speedtest-cli = with python3Packages; toPythonApplication speedtest-cli;
+  sphinx = with python3Packages; toPythonApplication sphinx;
+  sphinx-autobuild = with python3Packages; toPythonApplication sphinx-autobuild;
+  sphinx-serve = with python3Packages; toPythonApplication sphinx-serve;
+  spyder = with python3Packages; toPythonApplication spyder;
+  sqlite-utils = with python3Packages; toPythonApplication sqlite-utils;
+  sqlmap = with python3Packages; toPythonApplication sqlmap;
+  staticjinja = with python3Packages; toPythonApplication staticjinja;
+  stm32loader = with python3Packages; toPythonApplication stm32loader;
+  streamlit = with python3Packages; toPythonApplication streamlit;
+  subzerod = with python3Packages; toPythonApplication subzerod;
+  svg2tikz = with python3Packages; toPythonApplication svg2tikz;
+  tabview = with python3Packages; toPythonApplication tabview;
+  taxi-cli = with python3Packages; toPythonApplication taxi;
+  terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
   touying = with python3Packages; toPythonApplication touying;
+  translatepy = with python3Packages; toPythonApplication translatepy;
   trevorproxy = with python3Packages; toPythonApplication trevorproxy;
-  unicodeit = with python3Packages; toPythonApplication unicodeit;
+  trezor-agent = with python3Packages; toPythonApplication trezor-agent;
+  trezorctl = with python3Packages; toPythonApplication trezor;
+  trytond = with python3Packages; toPythonApplication trytond;
+  ttp = with python3Packages; toPythonApplication ttp;
+  twine = with python3Packages; toPythonApplication twine;
+  ueberzug = with python3Packages; toPythonApplication ueberzug;
   ufmt = with python3Packages; toPythonApplication ufmt;
+  ufolint = with python3Packages; toPythonApplication ufolint;
+  unicodeit = with python3Packages; toPythonApplication unicodeit;
+  unify = with python3Packages; toPythonApplication unify;
+  unrpa = with python3Packages; toPythonApplication unrpa;
+  update-dotdee = with python3Packages; toPythonApplication update-dotdee;
+  usort = with python3Packages; toPythonApplication usort;
+  vcard = with python3Packages; toPythonApplication vcard;
+  vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
+  virtualenv = with python3Packages; toPythonApplication virtualenv;
+  virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
+  vivisect = with python3Packages; toPythonApplication (vivisect.override { withGui = true; });
+  vncdo = with python3Packages; toPythonApplication vncdo;
+  vprof = with python3Packages; toPythonApplication vprof;
+  vyper = with python3Packages; toPythonApplication vyper;
+  webssh = with python3Packages; toPythonApplication webssh;
+  wfuzz = with python3Packages; toPythonApplication wfuzz;
+  whispers = with python3Packages; toPythonApplication whispers;
   whisperx = with python3Packages; toPythonApplication whisperx;
-  zpp = with python3Packages; toPythonApplication zpp;
+  xdot = with python3Packages; toPythonApplication xdot;
+  xkcdpass = with python3Packages; toPythonApplication xkcdpass;
+  xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
+  xml2rfc = with python3Packages; toPythonApplication xml2rfc;
+  yamale = with python3Packages; toPythonApplication yamale;
   yamlfix = with python3Packages; toPythonApplication yamlfix;
+  yamllint = with python3Packages; toPythonApplication yamllint;
+  yapf = with python3Packages; toPythonApplication yapf;
+  ydiff = with python3Packages; toPythonApplication ydiff;
+  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
+  youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
+  yq = with python3Packages; toPythonApplication yq;
+  zpp = with python3Packages; toPythonApplication zpp;
+  # keep-sorted end
+
+  # Temporarily use python 3.12
+  # See: https://github.com/vllm-project/vllm/issues/12083
+  vllm = with python312Packages; toPythonApplication vllm;
+  # Pinned to python 3.12 while python313Packages.future does not evaluate and
+  # until https://github.com/CZ-NIC/pyoidc/issues/649 is resolved
+  rucio = with python312Packages; toPythonApplication rucio;
+  coconut = with python312Packages; toPythonApplication coconut;
+  napari = with python312Packages; toPythonApplication napari;
+  j2cli = with python311Packages; toPythonApplication j2cli;
 
-  openstackclient = with python313Packages; toPythonApplication python-openstackclient;
-  openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
-    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
-  });
   barbicanclient = with python313Packages; toPythonApplication python-barbicanclient;
   glanceclient = with python313Packages; toPythonApplication python-glanceclient;
   heatclient = with python313Packages; toPythonApplication python-heatclient;
   ironicclient = with python313Packages; toPythonApplication python-ironicclient;
   magnumclient = with python313Packages; toPythonApplication python-magnumclient;
   manilaclient = with python313Packages; toPythonApplication python-manilaclient;
-  mistralclient = with python313Packages; toPythonApplication python-mistralclient;
   neutronclient = with python313Packages; toPythonApplication python-neutronclient;
+  mistralclient = with python313Packages; toPythonApplication python-mistralclient;
+  openstackclient = with python313Packages; toPythonApplication python-openstackclient;
   swiftclient = with python313Packages; toPythonApplication python-swiftclient;
   troveclient = with python313Packages; toPythonApplication python-troveclient;
   watcherclient = with python313Packages; toPythonApplication python-watcherclient;
   zunclient = with python313Packages; toPythonApplication python-zunclient;
 
+  pyglossary-gui =
+    with python3Packages;
+    toPythonApplication (
+      pyglossary.override {
+        enableGui = true;
+        enableCmd = true;
+      }
+    );
+
+  napalm =
+    with python3Packages;
+    toPythonApplication (
+      napalm.overridePythonAttrs (attrs: {
+        # add community frontends that depend on the napalm python package
+        propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
+          napalm-hp-procurve
+        ];
+      })
+    );
+
+  controku =
+    with python3Packages;
+    toPythonApplication (controku.override { buildApplication = true; });
+
+  nvchecker =
+    with python3Packages;
+    toPythonApplication (
+      nvchecker.overridePythonAttrs (oldAttrs: {
+        propagatedBuildInputs =
+          oldAttrs.dependencies ++ lib.concatAttrValues oldAttrs.optional-dependencies;
+      })
+    );
+
+  python-matter-server =
+    with python3Packages;
+    toPythonApplication (
+      python-matter-server.overridePythonAttrs (oldAttrs: {
+        dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.server;
+      })
+    );
+
+  openstackclient-full = openstackclient.overridePythonAttrs (oldAttrs: {
+    dependencies = oldAttrs.dependencies ++ oldAttrs.optional-dependencies.cli-plugins;
+  });
+
   inherit (callPackages ../by-name/li/libressl { })
     libressl_4_1
     libressl_4_2
@@ -8234,8 +8126,6 @@ with pkgs;
 
   readline = callPackage ../development/libraries/readline/8.3.nix { };
 
-  readmdict = with python3Packages; toPythonApplication readmdict;
-
   kissfftFloat = kissfft.override {
     datatype = "float";
   };
@@ -8329,8 +8219,6 @@ with pkgs;
 
   sigdigger = libsForQt5.callPackage ../applications/radio/sigdigger { };
 
-  sev-snp-measure = with python3Packages; toPythonApplication sev-snp-measure;
-
   graphite2 = callPackage ../development/libraries/silgraphite/graphite2.nix { };
 
   simavr = callPackage ../development/tools/simavr {
@@ -8413,12 +8301,6 @@ with pkgs;
     fftw = fftwFloat;
   };
 
-  sphinx = with python3Packages; toPythonApplication sphinx;
-
-  sphinx-autobuild = with python3Packages; toPythonApplication sphinx-autobuild;
-
-  sphinx-serve = with python3Packages; toPythonApplication sphinx-serve;
-
   inherit (python3Packages) sphinxHook;
 
   suwidgets = libsForQt5.callPackage ../applications/radio/suwidgets { };
@@ -8491,10 +8373,6 @@ with pkgs;
     hdf5 = hdf5.override { usev110Api = true; };
   };
 
-  # Temporarily use python 3.12
-  # See: https://github.com/vllm-project/vllm/issues/12083
-  vllm = with python312Packages; toPythonApplication vllm;
-
   vte-gtk4 = vte.override {
     gtkVersion = "4";
   };
@@ -8994,8 +8872,6 @@ with pkgs;
   dnsutils = bind.dnsutils;
   dig = lib.addMetaAttrs { mainProgram = "dig"; } bind.dnsutils;
 
-  clickhouse-cli = with python3Packages; toPythonApplication clickhouse-cli;
-
   couchdb3 = callPackage ../servers/http/couchdb/3.nix {
     erlang = beamMinimalPackages.erlang;
   };
@@ -9015,8 +8891,6 @@ with pkgs;
 
   diod = callPackage ../servers/diod { lua = lua5_1; };
 
-  dodgy = with python3Packages; toPythonApplication dodgy;
-
   prosody = callPackage ../servers/xmpp/prosody {
     withExtraLibs = [ ];
     withExtraLuaPackages = _: [ ];
@@ -9175,19 +9049,6 @@ with pkgs;
     mullvad
     ;
 
-  mullvad-closest = with python3Packages; toPythonApplication mullvad-closest;
-
-  napalm =
-    with python3Packages;
-    toPythonApplication (
-      napalm.overridePythonAttrs (attrs: {
-        # add community frontends that depend on the napalm python package
-        propagatedBuildInputs = attrs.propagatedBuildInputs ++ [
-          napalm-hp-procurve
-        ];
-      })
-    );
-
   nginx = nginxStable;
 
   nginxStable = callPackage ../servers/http/nginx/stable.nix {
@@ -9497,8 +9358,6 @@ with pkgs;
 
   spf-engine = python3.pkgs.callPackage ../servers/mail/spf-engine { };
 
-  pypiserver = with python3Packages; toPythonApplication pypiserver;
-
   qremotecontrol-server = libsForQt5.callPackage ../servers/misc/qremotecontrol-server { };
 
   rabbitmq-server = callPackage ../by-name/ra/rabbitmq-server/package.nix {
@@ -9528,8 +9387,6 @@ with pkgs;
 
   sambaFull = samba4Full;
 
-  scalene = with python3Packages; toPythonApplication scalene;
-
   shairplay = callPackage ../servers/shairplay { avahi = avahi-compat; };
 
   shairport-sync-airplay2 = shairport-sync.override {
@@ -9564,10 +9421,6 @@ with pkgs;
 
   tomcat = tomcat11;
 
-  virtualenv = with python3Packages; toPythonApplication virtualenv;
-
-  virtualenv-clone = with python3Packages; toPythonApplication virtualenv-clone;
-
   quartz-wm = callPackage ../servers/x11/quartz-wm {
     stdenv = clangStdenv;
   };
@@ -10183,8 +10036,6 @@ with pkgs;
     useQt6 = true;
   };
 
-  androguard = with python3.pkgs; toPythonApplication androguard;
-
   dejavu_fonts = lowPrio (callPackage ../data/fonts/dejavu-fonts { });
 
   # solve collision for nix-env before https://github.com/NixOS/nix/pull/815
@@ -10317,8 +10168,6 @@ with pkgs;
 
   openmoji-black = callPackage ../data/fonts/openmoji { fontFormats = [ "glyf" ]; };
 
-  papis = with python3Packages; toPythonApplication papis;
-
   polychromatic = qt6Packages.callPackage ../applications/misc/polychromatic { };
 
   ricochet-refresh = callPackage ../by-name/ri/ricochet-refresh/package.nix {
@@ -10369,8 +10218,6 @@ with pkgs;
 
   xkeyboard_config = xkeyboard-config;
 
-  xlsx2csv = with python3Packages; toPythonApplication xlsx2csv;
-
   ### APPLICATIONS / GIS
 
   qgis-ltr = callPackage ../applications/gis/qgis/ltr.nix { };
@@ -10424,8 +10271,6 @@ with pkgs;
   apngasm = callPackage ../applications/graphics/apngasm { };
   apngasm_2 = callPackage ../applications/graphics/apngasm/2.nix { };
 
-  arelle = with python3Packages; toPythonApplication arelle;
-
   astroid = callPackage ../applications/networking/mailreaders/astroid {
     vim = vim-full.override { features = "normal"; };
     protobuf = protobuf_21;
@@ -10496,8 +10341,6 @@ with pkgs;
     inherit (haskellPackages) ghcWithPackages;
   };
 
-  breezy = with python3Packages; toPythonApplication breezy;
-
   calcmysky = qt6Packages.callPackage ../applications/science/astronomy/calcmysky { };
 
   # calico-felix and calico-node have not been packaged due to libbpf, linking issues
@@ -10518,8 +10361,6 @@ with pkgs;
 
   cdparanoia = cdparanoiaIII;
 
-  cdxj-indexer = with python3Packages; toPythonApplication cdxj-indexer;
-
   chromium = callPackage ../applications/networking/browsers/chromium (config.chromium or { });
 
   chuck = callPackage ../applications/audio/chuck {
@@ -10942,8 +10783,6 @@ with pkgs;
 
   manuskript = libsForQt5.callPackage ../applications/editors/manuskript { };
 
-  minari = python3Packages.toPythonApplication python3Packages.minari;
-
   mindforger = libsForQt5.callPackage ../applications/editors/mindforger { };
 
   molsketch = libsForQt5.callPackage ../applications/editors/molsketch { };
@@ -10966,8 +10805,6 @@ with pkgs;
 
   guvcview = libsForQt5.callPackage ../os-specific/linux/guvcview { };
 
-  hachoir = with python3Packages; toPythonApplication hachoir;
-
   heimer = libsForQt5.callPackage ../applications/misc/heimer { };
 
   hydrogen-web-unwrapped =
@@ -10991,7 +10828,6 @@ with pkgs;
         haskell.lib.compose.justStaticExecutables
     )
       haskellPackages.hledger-web;
-  hledger-utils = with python3.pkgs; toPythonApplication hledger-utils;
 
   hpack = haskell.lib.compose.justStaticExecutables haskellPackages.hpack;
 
@@ -11003,16 +10839,12 @@ with pkgs;
 
   hyperion-ng = libsForQt5.callPackage ../applications/video/hyperion-ng { };
 
-  hyperglot = with python3Packages; toPythonApplication hyperglot;
-
   jackline = callPackage ../applications/networking/instant-messengers/jackline {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
 
   pass2csv = python3Packages.callPackage ../tools/security/pass2csv { };
 
-  pinboard = with python3Packages; toPythonApplication pinboard;
-
   pinboard-notes-backup = haskell.lib.compose.justStaticExecutables haskellPackages.pinboard-notes-backup;
 
   pixel2svg = python310Packages.callPackage ../tools/graphics/pixel2svg { };
@@ -11186,8 +11018,6 @@ with pkgs;
     }
   );
 
-  img2pdf = with python3Packages; toPythonApplication img2pdf;
-
   inkscape = callPackage ../applications/graphics/inkscape {
     lcms = lcms2;
   };
@@ -11367,8 +11197,6 @@ with pkgs;
     openexr = openexr_2;
   };
 
-  luddite = with python3Packages; toPythonApplication luddite;
-
   lutris-unwrapped = python3.pkgs.callPackage ../applications/misc/lutris {
     inherit (pkgs) meson;
   };
@@ -11382,8 +11210,6 @@ with pkgs;
 
   lyx = libsForQt5.callPackage ../applications/misc/lyx { };
 
-  magic-wormhole = with python3Packages; toPythonApplication magic-wormhole;
-
   magnetophonDSP = recurseIntoAttrs {
     CharacterCompressor = callPackage ../applications/audio/magnetophonDSP/CharacterCompressor { };
     CompBus = callPackage ../applications/audio/magnetophonDSP/CompBus { };
@@ -11535,8 +11361,6 @@ with pkgs;
 
   pcmanfm-qt = lxqt.pcmanfm-qt;
 
-  pijuice = with python3Packages; toPythonApplication pijuice;
-
   pinegrow6 = callPackage ../applications/editors/pinegrow { pinegrowVersion = "6"; };
 
   pinegrow = callPackage ../applications/editors/pinegrow { };
@@ -11547,8 +11371,6 @@ with pkgs;
 
   pleroma-bot = python3Packages.callPackage ../development/python-modules/pleroma-bot { };
 
-  pnglatex = with python3Packages; toPythonApplication pnglatex;
-
   polybarFull = polybar.override {
     alsaSupport = true;
     githubSupport = true;
@@ -11576,8 +11398,6 @@ with pkgs;
     softmaker-office-nx
     ;
 
-  taxi-cli = with python3Packages; toPythonApplication taxi;
-
   imapfilter = callPackage ../applications/networking/mailreaders/imapfilter.nix {
     lua = lua5;
   };
@@ -11659,8 +11479,6 @@ with pkgs;
 
   organicmaps = qt6Packages.callPackage ../applications/misc/organicmaps { };
 
-  openrazer-daemon = python3Packages.toPythonApplication python3Packages.openrazer-daemon;
-
   orpie = callPackage ../applications/misc/orpie {
     ocamlPackages = ocaml-ng.ocamlPackages_4_14;
   };
@@ -11939,12 +11757,8 @@ with pkgs;
 
   dropbox-cli = callPackage ../applications/networking/dropbox/cli.nix { };
 
-  maestral = with python3Packages; toPythonApplication maestral;
-
   maestral-gui = qt6Packages.callPackage ../applications/networking/maestral-qt { };
 
-  myfitnesspal = with python3Packages; toPythonApplication myfitnesspal;
-
   libstrangle = callPackage ../tools/X11/libstrangle {
     stdenv = stdenv_32bit;
   };
@@ -11975,8 +11789,6 @@ with pkgs;
 
   super-slicer-latest = super-slicer.latest;
 
-  socialscan = with python3.pkgs; toPythonApplication socialscan;
-
   squeezelite-pulse = callPackage ../by-name/sq/squeezelite/package.nix {
     audioBackend = "pulse";
   };
@@ -12079,8 +11891,6 @@ with pkgs;
 
   termdown = python3Packages.callPackage ../applications/misc/termdown { };
 
-  terminaltexteffects = with python3Packages; toPythonApplication terminaltexteffects;
-
   inherit
     (callPackage ../applications/graphics/tesseract {
     })
@@ -12188,8 +11998,6 @@ with pkgs;
 
   typstPackages = typst.packages;
 
-  ueberzug = with python3Packages; toPythonApplication ueberzug;
-
   uefitoolPackages = recurseIntoAttrs (callPackage ../tools/system/uefitool/variants.nix { });
   uefitool = uefitoolPackages.new-engine;
 
@@ -12210,8 +12018,6 @@ with pkgs;
 
   valentina = libsForQt5.callPackage ../applications/misc/valentina { };
 
-  vdirsyncer = with python3Packages; toPythonApplication vdirsyncer;
-
   vim = vimUtils.makeCustomizable (
     callPackage ../applications/editors/vim {
     }
@@ -12370,8 +12176,6 @@ with pkgs;
   kiro-fhs = kiro.fhs;
   kiro-fhsWithPackages = kiro.fhsWithPackages;
 
-  whispers = with python3Packages; toPythonApplication whispers;
-
   # Should always be the version with the most features
   w3m-full = w3m;
 
@@ -12414,8 +12218,6 @@ with pkgs;
     stdenv = if stdenv.cc.isClang then gccStdenv else stdenv;
   };
 
-  webssh = with python3Packages; toPythonApplication webssh;
-
   wrapWeechat = callPackage ../applications/networking/irc/weechat/wrapper.nix { };
 
   weechat-unwrapped = callPackage ../applications/networking/irc/weechat {
@@ -12524,16 +12326,10 @@ with pkgs;
 
   xygrib = libsForQt5.callPackage ../applications/misc/xygrib { };
 
-  ydiff = with python3.pkgs; toPythonApplication ydiff;
-
   yokadi = python3Packages.callPackage ../applications/misc/yokadi { };
 
   your-editor = callPackage ../applications/editors/your-editor { stdenv = gccStdenv; };
 
-  youtube-dl = with python3Packages; toPythonApplication youtube-dl;
-
-  youtube-dl-light = with python3Packages; toPythonApplication youtube-dl-light;
-
   yt-dlp-light = yt-dlp.override {
     atomicparsleySupport = false;
     ffmpegSupport = false;
@@ -12619,14 +12415,8 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  ledger-agent = with python3Packages; toPythonApplication ledger-agent;
-
-  napari = with python312Packages; toPythonApplication napari;
-
   nano-wallet = libsForQt5.callPackage ../applications/blockchains/nano-wallet { };
 
-  pycoin = with python3Packages; toPythonApplication pycoin;
-
   inherit (callPackages ../applications/blockchains/teos { })
     teos
     teos-watchtower-plugin
@@ -12643,18 +12433,8 @@ with pkgs;
     stdenv = llvmPackages.stdenv;
   };
 
-  beancount = with python3.pkgs; toPythonApplication beancount;
-
-  beancount_2 = with python3.pkgs; toPythonApplication beancount_2;
-
-  beancount-black = with python3.pkgs; toPythonApplication beancount-black;
-
-  beanhub-cli = with python3.pkgs; toPythonApplication beanhub-cli;
-
   bean-add = callPackage ../applications/office/beancount/bean-add.nix { };
 
-  beanquery = with python3.pkgs; toPythonApplication beanquery;
-
   bench =
     # TODO: Erroneous references to GHC on aarch64-darwin: https://github.com/NixOS/nixpkgs/issues/318013
     (
@@ -12955,8 +12735,6 @@ with pkgs;
 
   steamback = python3.pkgs.callPackage ../tools/games/steamback { };
 
-  protonup-ng = with python3Packages; toPythonApplication protonup-ng;
-
   stuntrally = callPackage ../games/stuntrally { boost = boost183; };
 
   the-powder-toy = callPackage ../by-name/th/the-powder-toy/package.nix {
@@ -13144,8 +12922,6 @@ with pkgs;
 
   libxc_7 = pkgs.libxc.override { version = "7.0.0"; };
 
-  molbar = with python3Packages; toPythonApplication molbar;
-
   nwchem = callPackage ../applications/science/chemistry/nwchem {
     blas = blas-ilp64;
     lapack = lapack-ilp64;
@@ -13154,8 +12930,6 @@ with pkgs;
 
   autodock-vina = callPackage ../applications/science/chemistry/autodock-vina { };
 
-  pdb2pqr = with python3Packages; toPythonApplication pdb2pqr;
-
   quantum-espresso = callPackage ../applications/science/chemistry/quantum-espresso {
     hdf5 = hdf5-fortran;
   };
@@ -13174,10 +12948,6 @@ with pkgs;
     inherit (llvmPackages) openmp;
   };
 
-  deepdiff = with python3Packages; toPythonApplication deepdiff;
-
-  deep-translator = with python3Packages; toPythonApplication deep-translator;
-
   hh-suite = callPackage ../applications/science/biology/hh-suite {
     inherit (llvmPackages) openmp;
   };
@@ -13197,10 +12967,6 @@ with pkgs;
 
   raxml-mpi = raxml.override { useMpi = true; };
 
-  ### SCIENCE/MACHINE LEARNING
-
-  streamlit = with python3Packages; toPythonApplication streamlit;
-
   ### SCIENCE/MATH
 
   blas-ilp64 = blas.override { isILP64 = true; };
@@ -13211,8 +12977,6 @@ with pkgs;
 
   liblapack = lapack-reference;
 
-  notus-scanner = with python3Packages; toPythonApplication notus-scanner;
-
   openblas = callPackage ../development/libraries/science/math/openblas {
     inherit (llvmPackages) openmp;
   };
@@ -13589,8 +13353,6 @@ with pkgs;
     inherit (ocaml-ng.ocamlPackages_4_14) ocaml;
   };
 
-  spyder = with python3.pkgs; toPythonApplication spyder;
-
   tulip = libsForQt5.callPackage ../applications/science/misc/tulip {
     python3 = python312; # fails to build otherwise
   };
@@ -13670,16 +13432,10 @@ with pkgs;
 
   hplipWithPlugin = hplip.override { withPlugin = true; };
 
-  hjson = with python3Packages; toPythonApplication hjson;
-
   libjack2 = jack2.override { prefix = "lib"; };
 
   jack_autoconnect = jack-autoconnect;
 
-  j2cli = with python311Packages; toPythonApplication j2cli;
-
-  j2lint = with python3Packages; toPythonApplication j2lint;
-
   kmonad = haskellPackages.kmonad.bin;
 
   # In general we only want keep the last three minor versions around that
@@ -13859,8 +13615,6 @@ with pkgs;
   nix-info = callPackage ../tools/nix/info { };
   nix-info-tested = nix-info.override { doCheck = true; };
 
-  nix-prefetch-github = with python3Packages; toPythonApplication nix-prefetch-github;
-
   inherit (callPackages ../tools/package-management/nix-prefetch-scripts { })
     nix-prefetch-bzr
     nix-prefetch-cvs
@@ -13910,12 +13664,6 @@ with pkgs;
 
   pgadmin4-desktopmode = pgadmin4.override { server-mode = false; };
 
-  philipstv = with python3Packages; toPythonApplication philipstv;
-
-  pyupgrade = with python3Packages; toPythonApplication pyupgrade;
-
-  pwntools = with python3Packages; toPythonApplication pwntools;
-
   putty = callPackage ../applications/networking/remote/putty {
     gtk3 = if stdenv.hostPlatform.isDarwin then gtk3-x11 else gtk3;
   };
@@ -13955,8 +13703,6 @@ with pkgs;
 
   sane-frontends = callPackage ../applications/graphics/sane/frontends.nix { };
 
-  snscrape = with python3Packages; toPythonApplication snscrape;
-
   sourceAndTags = callPackage ../misc/source-and-tags {
     hasktags = haskellPackages.hasktags;
   };
@@ -13989,10 +13735,6 @@ with pkgs;
 
   vimb = wrapFirefox vimb-unwrapped { };
 
-  vivisect = with python3Packages; toPythonApplication (vivisect.override { withGui = true; });
-
-  py-wacz = with python3Packages; toPythonApplication wacz;
-
   wibo = pkgsi686Linux.callPackage ../applications/emulators/wibo { };
 
   winePackagesFor =
@@ -14055,8 +13797,6 @@ with pkgs;
     }
   );
 
-  yamale = with python3Packages; toPythonApplication yamale;
-
   zap-chip-gui = zap-chip.override { withGui = true; };
 
   myEnvFun = callPackage ../misc/my-env {
@@ -14092,8 +13832,6 @@ with pkgs;
 
   nitrokey-app2 = python3Packages.callPackage ../tools/security/nitrokey-app2 { };
 
-  hy = with python3Packages; toPythonApplication hy;
-
   ghc-standalone-archive = callPackage ../os-specific/darwin/ghc-standalone-archive { };
 
   vdr = callPackage ../applications/video/vdr { };
@@ -14119,10 +13857,6 @@ with pkgs;
 
   compressDrvWeb = callPackage ../build-support/compress-drv/web.nix { };
 
-  diceware = with python3Packages; toPythonApplication diceware;
-
-  xml2rfc = with python3Packages; toPythonApplication xml2rfc;
-
   ape = callPackage ../applications/misc/ape { };
   attemptoClex = callPackage ../applications/misc/ape/clex.nix { };
   apeClex = callPackage ../applications/misc/ape/apeclex.nix { };
@@ -14168,16 +13902,10 @@ with pkgs;
     nanoizeNewlib = true;
   };
 
-  wfuzz = with python3Packages; toPythonApplication wfuzz;
-
-  sieveshell = with python3.pkgs; toPythonApplication managesieve;
-
   swift-corelibs-libdispatch = swiftPackages.Dispatch;
 
   tidal-dl = python3Packages.callPackage ../tools/audio/tidal-dl { };
 
-  duden = python3Packages.toPythonApplication python3Packages.duden;
-
   yaziPlugins = recurseIntoAttrs (callPackage ../by-name/ya/yazi/plugins { });
 
   dillo = callPackage ../by-name/di/dillo/package.nix {
