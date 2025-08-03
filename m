From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] mpd: move to pkgs/by-name
Date: Sun, 03 Aug 2025 17:00:22 +0000
Message-ID: <430697.patch.0d6026023e39@nixpkgs.nixlore.dev>
In-Reply-To: <430697@nixpkgs.nixlore.dev>
References: <430697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430697/commits/0d6026023e39eadcf4f2ef60669c6cc7432a2eb8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd/package.nix | 289 ++++++++++++++++++++++++++++++++
 pkgs/servers/mpd/default.nix    | 289 --------------------------------
 pkgs/top-level/all-packages.nix |   2 -
 3 files changed, 289 insertions(+), 291 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpd/package.nix
 delete mode 100644 pkgs/servers/mpd/default.nix

diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
new file mode 100644
index 000000000000..7a152517ff9b
--- /dev/null
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -0,0 +1,289 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  meson,
+  ninja,
+  pkg-config,
+  glib,
+  systemd,
+  fmt,
+  buildPackages,
+  # Inputs
+  curl,
+  libcdio,
+  libcdio-paranoia,
+  libmms,
+  libnfs,
+  liburing,
+  samba,
+  # Archive support
+  bzip2,
+  zziplib,
+  # Codecs
+  audiofile,
+  faad2,
+  ffmpeg,
+  flac,
+  fluidsynth,
+  game-music-emu,
+  libmad,
+  libmikmod,
+  mpg123,
+  libopus,
+  libvorbis,
+  lame,
+  # Filters
+  libsamplerate,
+  soxr,
+  # Outputs
+  alsa-lib,
+  libao,
+  libjack2,
+  libpulseaudio,
+  libshout,
+  pipewire,
+  # Misc
+  icu,
+  sqlite,
+  avahi,
+  dbus,
+  pcre2,
+  libgcrypt,
+  expat,
+  nlohmann_json,
+  zlib,
+  libupnp,
+  # Client support
+  libmpdclient,
+  # Tag support
+  libid3tag,
+  nixosTests,
+  # For documentation
+  doxygen,
+  python3Packages, # for sphinx-build
+  # For tests
+  gtest,
+  zip,
+  # Features list
+  features ? null,
+}:
+
+let
+  concatAttrVals = nameList: set: lib.concatMap (x: set.${x} or [ ]) nameList;
+
+  featureDependencies = {
+    # Storage plugins
+    udisks = [ dbus ];
+    webdav = [
+      curl
+      expat
+    ];
+    # Input plugins
+    cdio_paranoia = [
+      libcdio
+      libcdio-paranoia
+    ];
+    curl = [ curl ];
+    io_uring = [ liburing ];
+    mms = [ libmms ];
+    nfs = [ libnfs ];
+    smbclient = [ samba ];
+    # Archive support
+    bzip2 = [ bzip2 ];
+    zzip = [ zziplib ];
+    # Decoder plugins
+    audiofile = [ audiofile ];
+    faad = [ faad2 ];
+    ffmpeg = [ ffmpeg ];
+    flac = [ flac ];
+    fluidsynth = [ fluidsynth ];
+    gme = [ game-music-emu ];
+    mad = [ libmad ];
+    mikmod = [ libmikmod ];
+    mpg123 = [
+      libid3tag
+      mpg123
+    ];
+    opus = [ libopus ];
+    vorbis = [ libvorbis ];
+    # Encoder plugins
+    vorbisenc = [ libvorbis ];
+    lame = [ lame ];
+    # Filter plugins
+    libsamplerate = [ libsamplerate ];
+    soxr = [ soxr ];
+    # Output plugins
+    alsa = [ alsa-lib ];
+    ao = [ libao ];
+    jack = [ libjack2 ];
+    pipewire = [ pipewire ];
+    pulse = [ libpulseaudio ];
+    shout = [ libshout ];
+    # Commercial services
+    qobuz = [
+      curl
+      libgcrypt
+      nlohmann_json
+    ];
+    # Client support
+    libmpdclient = [ libmpdclient ];
+    # Tag support
+    id3tag = [
+      libid3tag
+      zlib
+    ];
+    # Misc
+    dbus = [ dbus ];
+    expat = [ expat ];
+    icu = [ icu ];
+    pcre = [ pcre2 ];
+    sqlite = [ sqlite ];
+    syslog = [ ];
+    systemd = [ systemd ];
+    zeroconf = [
+      avahi
+      dbus
+    ];
+  };
+
+  nativeFeatureDependencies = {
+    documentation = [
+      doxygen
+      python3Packages.sphinx
+    ];
+  };
+
+  # Disable platform specific features if needed
+  # using libmad to decode mp3 files on darwin is causing a segfault -- there
+  # is probably a solution, but I'm disabling it for now
+  platformMask =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      "mad"
+      "pulse"
+      "jack"
+      "smbclient"
+    ]
+    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+      "alsa"
+      "pipewire"
+      "io_uring"
+      "systemd"
+      "syslog"
+    ];
+
+  knownFeatures =
+    builtins.attrNames featureDependencies ++ builtins.attrNames nativeFeatureDependencies;
+  platformFeatures = lib.subtractLists platformMask knownFeatures;
+
+  features_ =
+    if (features == null) then
+      platformFeatures
+    else
+      let
+        unknown = lib.subtractLists knownFeatures features;
+      in
+      if (unknown != [ ]) then
+        throw "Unknown feature(s): ${lib.concatStringsSep " " unknown}"
+      else
+        let
+          unsupported = lib.subtractLists platformFeatures features;
+        in
+        if (unsupported != [ ]) then
+          throw "Feature(s) ${lib.concatStringsSep " " unsupported} are not supported on ${stdenv.hostPlatform.system}"
+        else
+          features;
+
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mpd";
+  version = "0.24.5";
+
+  src = fetchFromGitHub {
+    owner = "MusicPlayerDaemon";
+    repo = "MPD";
+    rev = "v${finalAttrs.version}";
+    sha256 = "sha256-MgepOQeOl+n65+7b8zXe2u0fCHFAviSqL1aNu2iSXiM=";
+  };
+
+  buildInputs = [
+    glib
+    fmt
+    # According to the configurePhase of meson, gtest is considered a
+    # runtime dependency. Quoting:
+    #
+    #    Run-time dependency GTest found: YES 1.10.0
+    gtest
+    libupnp
+  ]
+  ++ concatAttrVals features_ featureDependencies;
+
+  nativeBuildInputs = [
+    meson
+    ninja
+    pkg-config
+  ]
+  ++ concatAttrVals features_ nativeFeatureDependencies;
+
+  depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+  postPatch =
+    lib.optionalString
+      (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0")
+      ''
+        substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
+          --replace kAudioObjectPropertyElement{Main,Master} \
+          --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
+      '';
+
+  # Otherwise, the meson log says:
+  #
+  #    Program zip found: NO
+  nativeCheckInputs = [ zip ];
+
+  doCheck = true;
+
+  mesonAutoFeatures = "disabled";
+
+  outputs = [
+    "out"
+    "doc"
+  ]
+  ++ lib.optional (builtins.elem "documentation" features_) "man";
+
+  CXXFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
+    "-D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0"
+  ];
+
+  mesonFlags = [
+    "-Dtest=true"
+    "-Dmanpages=true"
+    "-Dhtml_manual=true"
+  ]
+  ++ map (x: "-D${x}=enabled") features_
+  ++ map (x: "-D${x}=disabled") (lib.subtractLists features_ knownFeatures)
+  ++ lib.optional (builtins.elem "zeroconf" features_) (
+    "-Dzeroconf=" + (if stdenv.hostPlatform.isDarwin then "bonjour" else "avahi")
+  )
+  ++ lib.optional (builtins.elem "systemd" features_) "-Dsystemd_system_unit_dir=etc/systemd/system"
+  ++ lib.optional (builtins.elem "qobuz" features_) "-Dnlohmann_json=enabled";
+
+  passthru.tests.nixos = nixosTests.mpd;
+
+  meta = {
+    description = "Flexible, powerful daemon for playing music";
+    homepage = "https://www.musicpd.org/";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [
+      tobim
+    ];
+    platforms = lib.platforms.unix;
+    mainProgram = "mpd";
+
+    longDescription = ''
+      Music Player Daemon (MPD) is a flexible, powerful daemon for playing
+      music. Through plugins and libraries it can play a variety of sound
+      files while being controlled by its network protocol.
+    '';
+  };
+})
diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
deleted file mode 100644
index 7a152517ff9b..000000000000
--- a/pkgs/servers/mpd/default.nix
+++ /dev/null
@@ -1,289 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  meson,
-  ninja,
-  pkg-config,
-  glib,
-  systemd,
-  fmt,
-  buildPackages,
-  # Inputs
-  curl,
-  libcdio,
-  libcdio-paranoia,
-  libmms,
-  libnfs,
-  liburing,
-  samba,
-  # Archive support
-  bzip2,
-  zziplib,
-  # Codecs
-  audiofile,
-  faad2,
-  ffmpeg,
-  flac,
-  fluidsynth,
-  game-music-emu,
-  libmad,
-  libmikmod,
-  mpg123,
-  libopus,
-  libvorbis,
-  lame,
-  # Filters
-  libsamplerate,
-  soxr,
-  # Outputs
-  alsa-lib,
-  libao,
-  libjack2,
-  libpulseaudio,
-  libshout,
-  pipewire,
-  # Misc
-  icu,
-  sqlite,
-  avahi,
-  dbus,
-  pcre2,
-  libgcrypt,
-  expat,
-  nlohmann_json,
-  zlib,
-  libupnp,
-  # Client support
-  libmpdclient,
-  # Tag support
-  libid3tag,
-  nixosTests,
-  # For documentation
-  doxygen,
-  python3Packages, # for sphinx-build
-  # For tests
-  gtest,
-  zip,
-  # Features list
-  features ? null,
-}:
-
-let
-  concatAttrVals = nameList: set: lib.concatMap (x: set.${x} or [ ]) nameList;
-
-  featureDependencies = {
-    # Storage plugins
-    udisks = [ dbus ];
-    webdav = [
-      curl
-      expat
-    ];
-    # Input plugins
-    cdio_paranoia = [
-      libcdio
-      libcdio-paranoia
-    ];
-    curl = [ curl ];
-    io_uring = [ liburing ];
-    mms = [ libmms ];
-    nfs = [ libnfs ];
-    smbclient = [ samba ];
-    # Archive support
-    bzip2 = [ bzip2 ];
-    zzip = [ zziplib ];
-    # Decoder plugins
-    audiofile = [ audiofile ];
-    faad = [ faad2 ];
-    ffmpeg = [ ffmpeg ];
-    flac = [ flac ];
-    fluidsynth = [ fluidsynth ];
-    gme = [ game-music-emu ];
-    mad = [ libmad ];
-    mikmod = [ libmikmod ];
-    mpg123 = [
-      libid3tag
-      mpg123
-    ];
-    opus = [ libopus ];
-    vorbis = [ libvorbis ];
-    # Encoder plugins
-    vorbisenc = [ libvorbis ];
-    lame = [ lame ];
-    # Filter plugins
-    libsamplerate = [ libsamplerate ];
-    soxr = [ soxr ];
-    # Output plugins
-    alsa = [ alsa-lib ];
-    ao = [ libao ];
-    jack = [ libjack2 ];
-    pipewire = [ pipewire ];
-    pulse = [ libpulseaudio ];
-    shout = [ libshout ];
-    # Commercial services
-    qobuz = [
-      curl
-      libgcrypt
-      nlohmann_json
-    ];
-    # Client support
-    libmpdclient = [ libmpdclient ];
-    # Tag support
-    id3tag = [
-      libid3tag
-      zlib
-    ];
-    # Misc
-    dbus = [ dbus ];
-    expat = [ expat ];
-    icu = [ icu ];
-    pcre = [ pcre2 ];
-    sqlite = [ sqlite ];
-    syslog = [ ];
-    systemd = [ systemd ];
-    zeroconf = [
-      avahi
-      dbus
-    ];
-  };
-
-  nativeFeatureDependencies = {
-    documentation = [
-      doxygen
-      python3Packages.sphinx
-    ];
-  };
-
-  # Disable platform specific features if needed
-  # using libmad to decode mp3 files on darwin is causing a segfault -- there
-  # is probably a solution, but I'm disabling it for now
-  platformMask =
-    lib.optionals stdenv.hostPlatform.isDarwin [
-      "mad"
-      "pulse"
-      "jack"
-      "smbclient"
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-      "alsa"
-      "pipewire"
-      "io_uring"
-      "systemd"
-      "syslog"
-    ];
-
-  knownFeatures =
-    builtins.attrNames featureDependencies ++ builtins.attrNames nativeFeatureDependencies;
-  platformFeatures = lib.subtractLists platformMask knownFeatures;
-
-  features_ =
-    if (features == null) then
-      platformFeatures
-    else
-      let
-        unknown = lib.subtractLists knownFeatures features;
-      in
-      if (unknown != [ ]) then
-        throw "Unknown feature(s): ${lib.concatStringsSep " " unknown}"
-      else
-        let
-          unsupported = lib.subtractLists platformFeatures features;
-        in
-        if (unsupported != [ ]) then
-          throw "Feature(s) ${lib.concatStringsSep " " unsupported} are not supported on ${stdenv.hostPlatform.system}"
-        else
-          features;
-
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mpd";
-  version = "0.24.5";
-
-  src = fetchFromGitHub {
-    owner = "MusicPlayerDaemon";
-    repo = "MPD";
-    rev = "v${finalAttrs.version}";
-    sha256 = "sha256-MgepOQeOl+n65+7b8zXe2u0fCHFAviSqL1aNu2iSXiM=";
-  };
-
-  buildInputs = [
-    glib
-    fmt
-    # According to the configurePhase of meson, gtest is considered a
-    # runtime dependency. Quoting:
-    #
-    #    Run-time dependency GTest found: YES 1.10.0
-    gtest
-    libupnp
-  ]
-  ++ concatAttrVals features_ featureDependencies;
-
-  nativeBuildInputs = [
-    meson
-    ninja
-    pkg-config
-  ]
-  ++ concatAttrVals features_ nativeFeatureDependencies;
-
-  depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-  postPatch =
-    lib.optionalString
-      (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0")
-      ''
-        substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
-          --replace kAudioObjectPropertyElement{Main,Master} \
-          --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
-      '';
-
-  # Otherwise, the meson log says:
-  #
-  #    Program zip found: NO
-  nativeCheckInputs = [ zip ];
-
-  doCheck = true;
-
-  mesonAutoFeatures = "disabled";
-
-  outputs = [
-    "out"
-    "doc"
-  ]
-  ++ lib.optional (builtins.elem "documentation" features_) "man";
-
-  CXXFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
-    "-D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0"
-  ];
-
-  mesonFlags = [
-    "-Dtest=true"
-    "-Dmanpages=true"
-    "-Dhtml_manual=true"
-  ]
-  ++ map (x: "-D${x}=enabled") features_
-  ++ map (x: "-D${x}=disabled") (lib.subtractLists features_ knownFeatures)
-  ++ lib.optional (builtins.elem "zeroconf" features_) (
-    "-Dzeroconf=" + (if stdenv.hostPlatform.isDarwin then "bonjour" else "avahi")
-  )
-  ++ lib.optional (builtins.elem "systemd" features_) "-Dsystemd_system_unit_dir=etc/systemd/system"
-  ++ lib.optional (builtins.elem "qobuz" features_) "-Dnlohmann_json=enabled";
-
-  passthru.tests.nixos = nixosTests.mpd;
-
-  meta = {
-    description = "Flexible, powerful daemon for playing music";
-    homepage = "https://www.musicpd.org/";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [
-      tobim
-    ];
-    platforms = lib.platforms.unix;
-    mainProgram = "mpd";
-
-    longDescription = ''
-      Music Player Daemon (MPD) is a flexible, powerful daemon for playing
-      music. Through plugins and libraries it can play a variety of sound
-      files while being controlled by its network protocol.
-    '';
-  };
-})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18a08f3ff2ad..fd0148711a83 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10220,8 +10220,6 @@ with pkgs;
 
   mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
 
-  mpd = callPackage ../servers/mpd { };
-
   mtprotoproxy = python3.pkgs.callPackage ../servers/mtprotoproxy { };
 
   moodle = callPackage ../servers/web-apps/moodle { };
