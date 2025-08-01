From: "Tobias Mayer" <tobim@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mpd: move to by-name
Date: Fri, 01 Aug 2025 06:44:22 +0000
Message-ID: <430039.patch.88b13f6a4679@nixpkgs.nixlore.dev>
In-Reply-To: <430039@nixpkgs.nixlore.dev>
References: <430039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430039/commits/88b13f6a4679bbf841a36a005035661f01cd33e0
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mp/mpd/package.nix | 334 ++++++++++++++++++++++++++++++++
 pkgs/servers/mpd/default.nix    | 334 --------------------------------
 pkgs/top-level/all-packages.nix |   9 +-
 3 files changed, 336 insertions(+), 341 deletions(-)
 create mode 100644 pkgs/by-name/mp/mpd/package.nix
 delete mode 100644 pkgs/servers/mpd/default.nix

diff --git a/pkgs/by-name/mp/mpd/package.nix b/pkgs/by-name/mp/mpd/package.nix
new file mode 100644
index 000000000000..c8abd5bca2de
--- /dev/null
+++ b/pkgs/by-name/mp/mpd/package.nix
@@ -0,0 +1,334 @@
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
+  run =
+    {
+      features ? null,
+    }:
+    let
+      # Disable platform specific features if needed
+      # using libmad to decode mp3 files on darwin is causing a segfault -- there
+      # is probably a solution, but I'm disabling it for now
+      platformMask =
+        lib.optionals stdenv.hostPlatform.isDarwin [
+          "mad"
+          "pulse"
+          "jack"
+          "smbclient"
+        ]
+        ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
+          "alsa"
+          "pipewire"
+          "io_uring"
+          "systemd"
+          "syslog"
+        ];
+
+      knownFeatures =
+        builtins.attrNames featureDependencies ++ builtins.attrNames nativeFeatureDependencies;
+      platformFeatures = lib.subtractLists platformMask knownFeatures;
+
+      features_ =
+        if (features == null) then
+          platformFeatures
+        else
+          let
+            unknown = lib.subtractLists knownFeatures features;
+          in
+          if (unknown != [ ]) then
+            throw "Unknown feature(s): ${lib.concatStringsSep " " unknown}"
+          else
+            let
+              unsupported = lib.subtractLists platformFeatures features;
+            in
+            if (unsupported != [ ]) then
+              throw "Feature(s) ${lib.concatStringsSep " " unsupported} are not supported on ${stdenv.hostPlatform.system}"
+            else
+              features;
+
+    in
+    stdenv.mkDerivation rec {
+      pname = "mpd";
+      version = "0.24.4";
+
+      src = fetchFromGitHub {
+        owner = "MusicPlayerDaemon";
+        repo = "MPD";
+        rev = "v${version}";
+        sha256 = "sha256-wiQa6YtaD9/BZsC9trEIZyLcIs72kzuP99O4QVP15nQ=";
+      };
+
+      buildInputs = [
+        glib
+        fmt
+        # According to the configurePhase of meson, gtest is considered a
+        # runtime dependency. Quoting:
+        #
+        #    Run-time dependency GTest found: YES 1.10.0
+        gtest
+        libupnp
+      ]
+      ++ concatAttrVals features_ featureDependencies;
+
+      nativeBuildInputs = [
+        meson
+        ninja
+        pkg-config
+      ]
+      ++ concatAttrVals features_ nativeFeatureDependencies;
+
+      depsBuildBuild = [ buildPackages.stdenv.cc ];
+
+      postPatch =
+        lib.optionalString
+          (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0")
+          ''
+            substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
+              --replace kAudioObjectPropertyElement{Main,Master} \
+              --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
+          '';
+
+      # Otherwise, the meson log says:
+      #
+      #    Program zip found: NO
+      nativeCheckInputs = [ zip ];
+
+      doCheck = true;
+
+      mesonAutoFeatures = "disabled";
+
+      outputs = [
+        "out"
+        "doc"
+      ]
+      ++ lib.optional (builtins.elem "documentation" features_) "man";
+
+      CXXFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
+        "-D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0"
+      ];
+
+      mesonFlags = [
+        "-Dtest=true"
+        "-Dmanpages=true"
+        "-Dhtml_manual=true"
+      ]
+      ++ map (x: "-D${x}=enabled") features_
+      ++ map (x: "-D${x}=disabled") (lib.subtractLists features_ knownFeatures)
+      ++ lib.optional (builtins.elem "zeroconf" features_) (
+        "-Dzeroconf=" + (if stdenv.hostPlatform.isDarwin then "bonjour" else "avahi")
+      )
+      ++ lib.optional (builtins.elem "systemd" features_) "-Dsystemd_system_unit_dir=etc/systemd/system"
+      ++ lib.optional (builtins.elem "qobuz" features_) "-Dnlohmann_json=enabled";
+
+      passthru = {
+        tests.nixos = nixosTests.mpd;
+        withFeatures = run;
+        small = run {
+          features = [
+            "webdav"
+            "curl"
+            "mms"
+            "bzip2"
+            "zzip"
+            "nfs"
+            "audiofile"
+            "faad"
+            "flac"
+            "gme"
+            "mpg123"
+            "opus"
+            "vorbis"
+            "vorbisenc"
+            "lame"
+            "libsamplerate"
+            "shout"
+            "libmpdclient"
+            "id3tag"
+            "expat"
+            "pcre"
+            "sqlite"
+            "qobuz"
+          ]
+          ++ lib.optionals stdenv.hostPlatform.isLinux [
+            "alsa"
+            "systemd"
+            "syslog"
+            "io_uring"
+          ]
+          ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
+            "mad"
+            "jack"
+          ];
+        };
+      };
+
+      meta = with lib; {
+        description = "Flexible, powerful daemon for playing music";
+        homepage = "https://www.musicpd.org/";
+        license = licenses.gpl2Only;
+        maintainers = with maintainers; [
+          tobim
+        ];
+        platforms = platforms.unix;
+        mainProgram = "mpd";
+
+        longDescription = ''
+          Music Player Daemon (MPD) is a flexible, powerful daemon for playing
+          music. Through plugins and libraries it can play a variety of sound
+          files while being controlled by its network protocol.
+        '';
+      };
+    };
+in
+run { }
diff --git a/pkgs/servers/mpd/default.nix b/pkgs/servers/mpd/default.nix
deleted file mode 100644
index 7fa51bbfc85d..000000000000
--- a/pkgs/servers/mpd/default.nix
+++ /dev/null
@@ -1,334 +0,0 @@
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
-  run =
-    {
-      features ? null,
-    }:
-    let
-      # Disable platform specific features if needed
-      # using libmad to decode mp3 files on darwin is causing a segfault -- there
-      # is probably a solution, but I'm disabling it for now
-      platformMask =
-        lib.optionals stdenv.hostPlatform.isDarwin [
-          "mad"
-          "pulse"
-          "jack"
-          "smbclient"
-        ]
-        ++ lib.optionals (!stdenv.hostPlatform.isLinux) [
-          "alsa"
-          "pipewire"
-          "io_uring"
-          "systemd"
-          "syslog"
-        ];
-
-      knownFeatures =
-        builtins.attrNames featureDependencies ++ builtins.attrNames nativeFeatureDependencies;
-      platformFeatures = lib.subtractLists platformMask knownFeatures;
-
-      features_ =
-        if (features == null) then
-          platformFeatures
-        else
-          let
-            unknown = lib.subtractLists knownFeatures features;
-          in
-          if (unknown != [ ]) then
-            throw "Unknown feature(s): ${lib.concatStringsSep " " unknown}"
-          else
-            let
-              unsupported = lib.subtractLists platformFeatures features;
-            in
-            if (unsupported != [ ]) then
-              throw "Feature(s) ${lib.concatStringsSep " " unsupported} are not supported on ${stdenv.hostPlatform.system}"
-            else
-              features;
-
-    in
-    stdenv.mkDerivation rec {
-      pname = "mpd";
-      version = "0.24.4";
-
-      src = fetchFromGitHub {
-        owner = "MusicPlayerDaemon";
-        repo = "MPD";
-        rev = "v${version}";
-        sha256 = "sha256-wiQa6YtaD9/BZsC9trEIZyLcIs72kzuP99O4QVP15nQ=";
-      };
-
-      buildInputs = [
-        glib
-        fmt
-        # According to the configurePhase of meson, gtest is considered a
-        # runtime dependency. Quoting:
-        #
-        #    Run-time dependency GTest found: YES 1.10.0
-        gtest
-        libupnp
-      ]
-      ++ concatAttrVals features_ featureDependencies;
-
-      nativeBuildInputs = [
-        meson
-        ninja
-        pkg-config
-      ]
-      ++ concatAttrVals features_ nativeFeatureDependencies;
-
-      depsBuildBuild = [ buildPackages.stdenv.cc ];
-
-      postPatch =
-        lib.optionalString
-          (stdenv.hostPlatform.isDarwin && lib.versionOlder stdenv.hostPlatform.darwinSdkVersion "12.0")
-          ''
-            substituteInPlace src/output/plugins/OSXOutputPlugin.cxx \
-              --replace kAudioObjectPropertyElement{Main,Master} \
-              --replace kAudioHardwareServiceDeviceProperty_Virtual{Main,Master}Volume
-          '';
-
-      # Otherwise, the meson log says:
-      #
-      #    Program zip found: NO
-      nativeCheckInputs = [ zip ];
-
-      doCheck = true;
-
-      mesonAutoFeatures = "disabled";
-
-      outputs = [
-        "out"
-        "doc"
-      ]
-      ++ lib.optional (builtins.elem "documentation" features_) "man";
-
-      CXXFLAGS = lib.optionals stdenv.hostPlatform.isDarwin [
-        "-D__ASSERT_MACROS_DEFINE_VERSIONS_WITHOUT_UNDERSCORES=0"
-      ];
-
-      mesonFlags = [
-        "-Dtest=true"
-        "-Dmanpages=true"
-        "-Dhtml_manual=true"
-      ]
-      ++ map (x: "-D${x}=enabled") features_
-      ++ map (x: "-D${x}=disabled") (lib.subtractLists features_ knownFeatures)
-      ++ lib.optional (builtins.elem "zeroconf" features_) (
-        "-Dzeroconf=" + (if stdenv.hostPlatform.isDarwin then "bonjour" else "avahi")
-      )
-      ++ lib.optional (builtins.elem "systemd" features_) "-Dsystemd_system_unit_dir=etc/systemd/system"
-      ++ lib.optional (builtins.elem "qobuz" features_) "-Dnlohmann_json=enabled";
-
-      passthru.tests.nixos = nixosTests.mpd;
-
-      meta = with lib; {
-        description = "Flexible, powerful daemon for playing music";
-        homepage = "https://www.musicpd.org/";
-        license = licenses.gpl2Only;
-        maintainers = with maintainers; [
-          tobim
-        ];
-        platforms = platforms.unix;
-        mainProgram = "mpd";
-
-        longDescription = ''
-          Music Player Daemon (MPD) is a flexible, powerful daemon for playing
-          music. Through plugins and libraries it can play a variety of sound
-          files while being controlled by its network protocol.
-        '';
-      };
-    };
-in
-{
-  mpd = run { };
-  mpd-small = run {
-    features = [
-      "webdav"
-      "curl"
-      "mms"
-      "bzip2"
-      "zzip"
-      "nfs"
-      "audiofile"
-      "faad"
-      "flac"
-      "gme"
-      "mpg123"
-      "opus"
-      "vorbis"
-      "vorbisenc"
-      "lame"
-      "libsamplerate"
-      "shout"
-      "libmpdclient"
-      "id3tag"
-      "expat"
-      "pcre"
-      "sqlite"
-      "qobuz"
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isLinux [
-      "alsa"
-      "systemd"
-      "syslog"
-      "io_uring"
-    ]
-    ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
-      "mad"
-      "jack"
-    ];
-  };
-  mpdWithFeatures = run;
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6bc96152a7bb..1553f2fb2ea3 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10317,13 +10317,8 @@ with pkgs;
 
   mkchromecast = libsForQt5.callPackage ../applications/networking/mkchromecast { };
 
-  inherit
-    (callPackages ../servers/mpd {
-    })
-    mpd
-    mpd-small
-    mpdWithFeatures
-    ;
+  mpd-small = lib.warnOnInstantiate "'mpd-small' is deprecated, please use `mpd.small` instead." mpd.small; # added 2025-08-01
+  mpdWithFeatures = lib.warnOnInstantiate "'mpdWithFeatures' is deprecated, please use `mpd.withFeatures` instead." mpd.withFeatures; # added 2025-08-01
 
   mtprotoproxy = python3.pkgs.callPackage ../servers/mtprotoproxy { };
 
