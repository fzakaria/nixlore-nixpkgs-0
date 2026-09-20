From: "Corey O'Connor" <coreyoconnor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] delete all my unmaintained packages
Date: Sun, 20 Sep 2026 04:17:29 +0000
Message-ID: <565128.patch.6be7f9ddbb42@nixpkgs.nixlore.dev>
In-Reply-To: <565128@nixpkgs.nixlore.dev>
References: <565128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565128/commits/6be7f9ddbb42ef59ada9b03cea739066afac8918
X-GitHub-Login: coreyoconnor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix                     |  1 -
 nixos/tests/transmission.nix                  | 28 -------
 pkgs/by-name/gu/guvcview/package.nix          | 78 -------------------
 pkgs/by-name/ht/htmlunit-driver/package.nix   | 30 -------
 pkgs/by-name/me/memcached/package.nix         | 43 ----------
 .../se/selenium-server-standalone/package.nix | 51 ------------
 pkgs/by-name/tr/traverso/package.nix          | 73 -----------------
 pkgs/top-level/aliases.nix                    |  5 ++
 8 files changed, 5 insertions(+), 304 deletions(-)
 delete mode 100644 nixos/tests/transmission.nix
 delete mode 100644 pkgs/by-name/gu/guvcview/package.nix
 delete mode 100644 pkgs/by-name/ht/htmlunit-driver/package.nix
 delete mode 100644 pkgs/by-name/me/memcached/package.nix
 delete mode 100644 pkgs/by-name/se/selenium-server-standalone/package.nix
 delete mode 100644 pkgs/by-name/tr/traverso/package.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index b76170e0e6e9..9e64a4137d57 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1933,7 +1933,6 @@ in
   trailbase = runTest ./trailbase;
   tranquil-pds = runTest ./tranquil-pds.nix;
   transfer-sh = runTest ./transfer-sh.nix;
-  transmission_4 = runTest ./transmission.nix;
   trezord = runTest ./trezord.nix;
   trickster = runTest ./trickster.nix;
   trilium-server = runTestOn [ "x86_64-linux" ] ./trilium-server.nix;
diff --git a/nixos/tests/transmission.nix b/nixos/tests/transmission.nix
deleted file mode 100644
index 406b0df8599d..000000000000
--- a/nixos/tests/transmission.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "transmission";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ coconnor ];
-  };
-
-  nodes.machine =
-    { ... }:
-    {
-      imports = [ ../modules/profiles/minimal.nix ];
-
-      networking.firewall.allowedTCPPorts = [ 9091 ];
-
-      security.apparmor.enable = true;
-
-      services.transmission.enable = true;
-    };
-
-  testScript =
-    { nodes, ... }:
-    #python
-    ''
-      start_all()
-      machine.wait_for_unit("transmission")
-      machine.shutdown()
-    '';
-}
diff --git a/pkgs/by-name/gu/guvcview/package.nix b/pkgs/by-name/gu/guvcview/package.nix
deleted file mode 100644
index af683e34bc54..000000000000
--- a/pkgs/by-name/gu/guvcview/package.nix
+++ /dev/null
@@ -1,78 +0,0 @@
-{
-  config,
-  lib,
-  stdenv,
-  fetchurl,
-  cmake,
-  intltool,
-  pkg-config,
-  portaudio,
-  SDL2,
-  ffmpeg,
-  udev,
-  libusb1,
-  libv4l,
-  alsa-lib,
-  gsl,
-  libpng,
-  sfml_2,
-  pulseaudioSupport ? config.pulseaudio or stdenv.hostPlatform.isLinux,
-  libpulseaudio,
-  useQt ? false,
-  libsForQt5,
-  # can be turned off if used as a library
-  useGtk ? true,
-  gtk3,
-  wrapGAppsHook3 ? null,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "guvcview";
-  version = "2.2.2";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/guvcview/source/guvcview-src-${finalAttrs.version}.tar.bz2";
-    hash = "sha256-ahsTSLmeedqVeg2eI3OVpUdXoJ234MCAn2wwZotp2js=";
-  };
-
-  nativeBuildInputs = [
-    intltool
-    pkg-config
-    cmake
-  ]
-  ++ lib.optionals useGtk [ wrapGAppsHook3 ]
-  ++ lib.optionals useQt [ libsForQt5.wrapQtAppsHook ];
-
-  buildInputs = [
-    SDL2
-    alsa-lib
-    ffmpeg
-    libusb1
-    libv4l
-    portaudio
-    udev
-    gsl
-    libpng
-    sfml_2
-  ]
-  ++ lib.optionals pulseaudioSupport [ libpulseaudio ]
-  ++ lib.optionals useGtk [ gtk3 ]
-  ++ lib.optionals useQt [
-    libsForQt5.qtbase
-  ];
-
-  configureFlags = [
-    "--enable-sfml"
-  ]
-  ++ lib.optionals useGtk [ "--enable-gtk3" ]
-  ++ lib.optionals useQt [ "--enable-qt5" ];
-
-  meta = {
-    description = "Simple interface for devices supported by the linux UVC driver";
-    mainProgram = "guvcview";
-    homepage = "https://guvcview.sourceforge.net";
-    maintainers = [ lib.maintainers.coconnor ];
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.linux;
-  };
-})
diff --git a/pkgs/by-name/ht/htmlunit-driver/package.nix b/pkgs/by-name/ht/htmlunit-driver/package.nix
deleted file mode 100644
index 97e3e98a23da..000000000000
--- a/pkgs/by-name/ht/htmlunit-driver/package.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "htmlunit-driver-standalone";
-  version = "2.27";
-
-  src = fetchurl {
-    url = "https://github.com/SeleniumHQ/htmlunit-driver/releases/download/${version}/htmlunit-driver-${version}-with-dependencies.jar";
-    sha256 = "1sd3cwpamcbq9pv0mvcm8x6minqrlb4i0r12q3jg91girqswm2dp";
-  };
-
-  dontUnpack = true;
-
-  installPhase = "install -D $src $out/share/lib/${pname}-${version}/${pname}-${version}.jar";
-
-  meta = {
-    homepage = "https://github.com/SeleniumHQ/htmlunit-driver";
-    description = "WebDriver server for running Selenium tests on the HtmlUnit headless browser";
-    maintainers = with lib.maintainers; [
-      coconnor
-    ];
-    platforms = lib.platforms.all;
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-  };
-}
diff --git a/pkgs/by-name/me/memcached/package.nix b/pkgs/by-name/me/memcached/package.nix
deleted file mode 100644
index e0b63e959ece..000000000000
--- a/pkgs/by-name/me/memcached/package.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  cyrus_sasl,
-  libevent,
-  nixosTests,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  version = "1.6.42";
-  pname = "memcached";
-
-  src = fetchurl {
-    url = "https://memcached.org/files/memcached-${finalAttrs.version}.tar.gz";
-    sha256 = "sha256-UPCLh51PnTbeqdkF6eqt4Vxwjjjbfppz/CHci0U5Xec=";
-  };
-
-  configureFlags = [
-    "ac_cv_c_endian=${if stdenv.hostPlatform.isBigEndian then "big" else "little"}"
-  ];
-
-  buildInputs = [
-    cyrus_sasl
-    libevent
-  ];
-
-  env.NIX_CFLAGS_COMPILE = toString (
-    [ "-Wno-error=deprecated-declarations" ] ++ lib.optional stdenv.hostPlatform.isDarwin "-Wno-error"
-  );
-
-  meta = {
-    description = "Distributed memory object caching system";
-    homepage = "http://memcached.org/";
-    license = lib.licenses.bsd3;
-    maintainers = [ lib.maintainers.coconnor ];
-    platforms = lib.platforms.linux ++ lib.platforms.darwin;
-    mainProgram = "memcached";
-  };
-  passthru.tests = {
-    smoke-tests = nixosTests.memcached;
-  };
-})
diff --git a/pkgs/by-name/se/selenium-server-standalone/package.nix b/pkgs/by-name/se/selenium-server-standalone/package.nix
deleted file mode 100644
index d6c16942ad5f..000000000000
--- a/pkgs/by-name/se/selenium-server-standalone/package.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  makeWrapper,
-  jre,
-  htmlunit-driver,
-  chromedriver,
-  chromeSupport ? true,
-}:
-
-let
-  minorVersion = "3.141";
-  patchVersion = "59";
-
-in
-stdenv.mkDerivation rec {
-  pname = "selenium-server-standalone";
-  version = "${minorVersion}.${patchVersion}";
-
-  src = fetchurl {
-    url = "https://selenium-release.storage.googleapis.com/${minorVersion}/selenium-server-standalone-${version}.jar";
-    sha256 = "1jzkx0ahsb27zzzfvjqv660x9fz2pbcddgmhdzdmasxns5vipxxc";
-  };
-
-  dontUnpack = true;
-
-  nativeBuildInputs = [ makeWrapper ];
-  buildInputs = [ jre ];
-
-  installPhase = ''
-    mkdir -p $out/share/lib/${pname}-${version}
-    cp $src $out/share/lib/${pname}-${version}/${pname}-${version}.jar
-    makeWrapper ${jre}/bin/java $out/bin/selenium-server \
-      --add-flags "-cp $out/share/lib/${pname}-${version}/${pname}-${version}.jar:${htmlunit-driver}/share/lib/${htmlunit-driver.name}/${htmlunit-driver.name}.jar" \
-      ${lib.optionalString chromeSupport "--add-flags -Dwebdriver.chrome.driver=${chromedriver}/bin/chromedriver"} \
-      --add-flags "org.openqa.grid.selenium.GridLauncherV3"
-  '';
-
-  meta = {
-    homepage = "http://www.seleniumhq.org/";
-    description = "Selenium Server for remote WebDriver";
-    sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
-    license = lib.licenses.asl20;
-    maintainers = with lib.maintainers; [
-      coconnor
-    ];
-    mainProgram = "selenium-server";
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/by-name/tr/traverso/package.nix b/pkgs/by-name/tr/traverso/package.nix
deleted file mode 100644
index d17f129eed4f..000000000000
--- a/pkgs/by-name/tr/traverso/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchgit,
-  cmake,
-  pkg-config,
-  alsa-lib,
-  fftw,
-  flac,
-  lame,
-  libjack2,
-  libmad,
-  libpulseaudio,
-  libsamplerate,
-  libsndfile,
-  libvorbis,
-  portaudio,
-  qt6,
-  wavpack,
-}:
-stdenv.mkDerivation {
-  pname = "traverso";
-  version = "0-unstable-2024-09-28";
-
-  src = fetchgit {
-    url = "https://git.savannah.nongnu.org/git/traverso.git";
-    rev = "f34717623a8d19dd7c04d9604ef4468734140abc";
-    hash = "sha256-eobQFJohndwQjXRXBAehkTWS9jR/1bQOjrOF1XJN5L4=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    qt6.wrapQtAppsHook
-  ];
-  buildInputs = [
-    alsa-lib
-    fftw
-    flac.dev
-    libjack2
-    lame
-    libmad
-    libpulseaudio
-    libsamplerate.dev
-    libsndfile.dev
-    libvorbis
-    portaudio
-    qt6.qtbase
-    wavpack
-  ];
-
-  cmakeFlags = [
-    "-DWANT_PORTAUDIO=1"
-    "-DWANT_PULSEAUDIO=1"
-    "-DWANT_MP3_ENCODE=1"
-    "-DWANT_LV2=0"
-  ];
-
-  meta = {
-    description = "Cross-platform multitrack audio recording and audio editing suite";
-    mainProgram = "traverso";
-    homepage = "https://savannah.nongnu.org/projects/traverso";
-    license = with lib.licenses; [
-      gpl2Plus
-      lgpl21Plus
-    ];
-    platforms = lib.platforms.all;
-    broken = stdenv.hostPlatform.isDarwin || stdenv.hostPlatform.isAarch64;
-    maintainers = with lib.maintainers; [ coconnor ];
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 9ca94a35b3c5..eaebf6c55021 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1127,6 +1127,7 @@ mapAliases {
   guile-sdl = throw "guile-sdl has been removed, as it was broken"; # Added 2025-08-25
   gupnp = throw "'gupnp' (version 1.4) has been removed as it was unmaintained upstream and depended on libsoup 2.4. Consider using 'gupnp_1_6' instead"; # Added 2026-06-07
   gutenprintBin = gutenprint-bin; # Added 2025-08-21
+  guvcview = throw "'guvcview' has been removed"; # 2026-09-19
   gvolicon = throw "'gvolicon' has been removed because upstream archived the project in January 2018."; # Added 2026-09-02
   gwc = throw "'gwc' has been removed, as it relies on gtk2"; # Added 2026-09-03
   gwrap = warnAlias "The 'gwrap' alias has been removed. The correct name of the package is 'g-wrap'" g-wrap; # Added 2026-01-25
@@ -1158,6 +1159,7 @@ mapAliases {
   hspellDicts = throw "'hspellDicts' has been removed due to being broken for more than a year; see RFC 180"; # Added 2026-02-05
   htb-toolkit = throw "'htb-toolkit' has been removed as its upstream repository was deleted."; # Added 2026-09-04
   hterm = throw "'hterm' has been removed as it depended on the deprecated GTK 2 engine."; # Added 2026-08-13
+  html-unit-driver = throw "'html-unit-driver' has been removed"; # Added 2026-09-19
   http-prompt = throw "'http-prompt' has been removed as it was broken and unmaintained upstream"; # Added 2025-11-26
   httperf = throw "'httperf' has been removed as it was unmaintained and broken"; # Added 2026-05-04
   httpfs2 = throw "'httpfs2' has been removed as it was unmaintained upstream"; # Added 2026-05-31
@@ -1689,6 +1691,7 @@ mapAliases {
   mdt = throw "'mdt' has been renamed to/replaced by 'md-tui'"; # Converted to throw 2025-10-27
   mediastreamer = throw "'mediastreamer' has been moved to 'linphonePackages.mediastreamer2'"; # Added 2025-09-20
   mediastreamer-openh264 = throw "'mediastreamer-openh264' has been moved to 'linphonePackages.msopenh264'"; # Added 2025-09-20
+  memcached = throw "'memcached' has been removed"; # Added 2026-09-19
   meilisearch_1_11 = throw "'meilisearch_1_11' has been removed, as it is no longer supported"; # Added 2025-10-03
   mellowplayer = throw "'mellowplayer' has been removed as it was discontinued upstream in 2021."; # Added 2026-02-10
   melmatcheq.lv2 = melmatcheq-lv2; # Added 2025-09-27
@@ -2301,6 +2304,7 @@ mapAliases {
   seafile-server = throw "'seafile-server' has been removed as it is unmaintained"; # Added 2025-08-21
   seahub = throw "'seahub' has been removed as it is unmaintained"; # Added 2025-08-21
   securefs = throw "'securefs' has been removed as it depends on fuse2"; # Added 2026-05-05
+  selenium-server-standalone = throw "'selenium-server-standalone' has been removed"; # Added 2026-09-19
   semantik = throw "'semantik' has been removed as it depended on EOL qt5 webengine"; # Added 2026-04-17
   semiphemeral = throw "'semiphemeral' has been removed as it is archived upstream"; # Added 2025-11-06
   seq24 = throw "'seq24' has been removed as it was unmaintained upsteam and depended on the deprecated GTK 2 engine."; # Added 2026-08-03
@@ -2574,6 +2578,7 @@ mapAliases {
   transmission_3_noSystemd = throw "transmission_3_noSystemd has been removed in favour of transmission_4. Note that upgrade caused data loss for some users so backup is recommended (see NixOS 24.11 release notes for details)"; # Added 2025-10-26
   transmission_4-qt5 = lib.warnOnInstantiate "'transmission_4-qt5' has been removed in favour of 'transmission_4-qt'" transmission_4-qt; # Added 2026-06-25
   transmission_4-qt6 = lib.warnOnInstantiate "'transmission_4-qt6' has been renamed to 'transmission_4-qt'" transmission_4-qt; # Added 2026-06-25
+  traverso = throw "'traverso' has been removed"; # 2026-09-19
   travis = throw "'travis' has been removed because upstream has stopped maintaining it, and it contains dependencies with security vulnerabilities."; # Added 2026-02-14
   treefmt2 = throw "'treefmt2' has been renamed to/replaced by 'treefmt'"; # Converted to throw 2025-10-27
   tremor = throw "'tremor' has been removed because it is unmaintained"; # Added 2026-08-27
