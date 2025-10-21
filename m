From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/32] deadbeef: modernize, move to by-name/
Date: Tue, 21 Oct 2025 00:10:41 +0000
Message-ID: <454032.patch.c15953764848@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/c159537648488d972f6acfed73c107f5d0fa0dec
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/deadbeef/default.nix | 170 -------------------
 pkgs/by-name/de/deadbeef/package.nix         | 168 ++++++++++++++++++
 pkgs/top-level/all-packages.nix              |   2 -
 3 files changed, 168 insertions(+), 172 deletions(-)
 delete mode 100644 pkgs/applications/audio/deadbeef/default.nix
 create mode 100644 pkgs/by-name/de/deadbeef/package.nix

diff --git a/pkgs/applications/audio/deadbeef/default.nix b/pkgs/applications/audio/deadbeef/default.nix
deleted file mode 100644
index afcd574395f4..000000000000
--- a/pkgs/applications/audio/deadbeef/default.nix
+++ /dev/null
@@ -1,170 +0,0 @@
-{
-  lib,
-  config,
-  clangStdenv,
-  fetchFromGitHub,
-  autoreconfHook,
-  libtool,
-  intltool,
-  pkg-config,
-  jansson,
-  swift-corelibs-libdispatch,
-  gtk3,
-  gsettings-desktop-schemas,
-  wrapGAppsHook3,
-  # input plugins
-  vorbisSupport ? true,
-  libvorbis,
-  mp123Support ? true,
-  libmad,
-  flacSupport ? true,
-  flac,
-  wavSupport ? true,
-  libsndfile,
-  cdaSupport ? true,
-  libcdio,
-  libcddb,
-  aacSupport ? true,
-  faad2,
-  opusSupport ? true,
-  opusfile,
-  wavpackSupport ? false,
-  wavpack,
-  ffmpegSupport ? false,
-  ffmpeg,
-  apeSupport ? true,
-  yasm,
-  # misc plugins
-  zipSupport ? true,
-  libzip,
-  artworkSupport ? true,
-  imlib2,
-  hotkeysSupport ? true,
-  libX11,
-  osdSupport ? true,
-  dbus,
-  # output plugins
-  alsaSupport ? true,
-  alsa-lib,
-  pulseSupport ? config.pulseaudio or true,
-  libpulseaudio,
-  pipewireSupport ? true,
-  pipewire,
-  # effect plugins
-  resamplerSupport ? true,
-  libsamplerate,
-  overloadSupport ? true,
-  zlib,
-  # transports
-  remoteSupport ? true,
-  curl,
-}:
-
-let
-  inherit (lib) optionals;
-
-  version = "1.10.0";
-in
-clangStdenv.mkDerivation {
-  pname = "deadbeef";
-  inherit version;
-
-  src = fetchFromGitHub {
-    owner = "DeaDBeeF-Player";
-    repo = "deadbeef";
-    fetchSubmodules = true;
-    rev = version;
-    hash = "sha256-qa0ULmE15lV2vkyXPNW9kSISQZEANrjwJwykTiifk5Q=";
-  };
-
-  buildInputs = [
-    jansson
-    swift-corelibs-libdispatch
-    gtk3
-    gsettings-desktop-schemas
-  ]
-  ++ optionals vorbisSupport [
-    libvorbis
-  ]
-  ++ optionals mp123Support [
-    libmad
-  ]
-  ++ optionals flacSupport [
-    flac
-  ]
-  ++ optionals wavSupport [
-    libsndfile
-  ]
-  ++ optionals cdaSupport [
-    libcdio
-    libcddb
-  ]
-  ++ optionals aacSupport [
-    faad2
-  ]
-  ++ optionals opusSupport [
-    opusfile
-  ]
-  ++ optionals zipSupport [
-    libzip
-  ]
-  ++ optionals ffmpegSupport [
-    ffmpeg
-  ]
-  ++ optionals apeSupport [
-    yasm
-  ]
-  ++ optionals artworkSupport [
-    imlib2
-  ]
-  ++ optionals hotkeysSupport [
-    libX11
-  ]
-  ++ optionals osdSupport [
-    dbus
-  ]
-  ++ optionals alsaSupport [
-    alsa-lib
-  ]
-  ++ optionals pulseSupport [
-    libpulseaudio
-  ]
-  ++ optionals pipewireSupport [
-    pipewire
-  ]
-  ++ optionals resamplerSupport [
-    libsamplerate
-  ]
-  ++ optionals overloadSupport [
-    zlib
-  ]
-  ++ optionals wavpackSupport [
-    wavpack
-  ]
-  ++ optionals remoteSupport [
-    curl
-  ];
-
-  nativeBuildInputs = [
-    autoreconfHook
-    intltool
-    libtool
-    pkg-config
-    wrapGAppsHook3
-  ];
-
-  enableParallelBuilding = true;
-
-  meta = with lib; {
-    description = "Ultimate Music Player for GNU/Linux";
-    mainProgram = "deadbeef";
-    homepage = "http://deadbeef.sourceforge.net/";
-    downloadPage = "https://github.com/DeaDBeeF-Player/deadbeef";
-    license = licenses.gpl2;
-    platforms = [
-      "x86_64-linux"
-      "i686-linux"
-    ];
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/by-name/de/deadbeef/package.nix b/pkgs/by-name/de/deadbeef/package.nix
new file mode 100644
index 000000000000..6179b42afcad
--- /dev/null
+++ b/pkgs/by-name/de/deadbeef/package.nix
@@ -0,0 +1,168 @@
+{
+  lib,
+  config,
+  clangStdenv,
+  fetchFromGitHub,
+  autoreconfHook,
+  libtool,
+  intltool,
+  pkg-config,
+  jansson,
+  swift-corelibs-libdispatch,
+  gtk3,
+  gsettings-desktop-schemas,
+  wrapGAppsHook3,
+  # input plugins
+  vorbisSupport ? true,
+  libvorbis,
+  mp123Support ? true,
+  libmad,
+  flacSupport ? true,
+  flac,
+  wavSupport ? true,
+  libsndfile,
+  cdaSupport ? true,
+  libcdio,
+  libcddb,
+  aacSupport ? true,
+  faad2,
+  opusSupport ? true,
+  opusfile,
+  wavpackSupport ? false,
+  wavpack,
+  ffmpegSupport ? false,
+  ffmpeg,
+  apeSupport ? true,
+  yasm,
+  # misc plugins
+  zipSupport ? true,
+  libzip,
+  artworkSupport ? true,
+  imlib2,
+  hotkeysSupport ? true,
+  libX11,
+  osdSupport ? true,
+  dbus,
+  # output plugins
+  alsaSupport ? true,
+  alsa-lib,
+  pulseSupport ? config.pulseaudio or true,
+  libpulseaudio,
+  pipewireSupport ? true,
+  pipewire,
+  # effect plugins
+  resamplerSupport ? true,
+  libsamplerate,
+  overloadSupport ? true,
+  zlib,
+  # transports
+  remoteSupport ? true,
+  curl,
+}:
+
+let
+  inherit (lib) optionals;
+in
+clangStdenv.mkDerivation (finalAttrs: {
+  pname = "deadbeef";
+  version = "1.10.0";
+
+  src = fetchFromGitHub {
+    owner = "DeaDBeeF-Player";
+    repo = "deadbeef";
+    fetchSubmodules = true;
+    tag = finalAttrs.version;
+    hash = "sha256-qa0ULmE15lV2vkyXPNW9kSISQZEANrjwJwykTiifk5Q=";
+  };
+
+  buildInputs = [
+    jansson
+    swift-corelibs-libdispatch
+    gtk3
+    gsettings-desktop-schemas
+  ]
+  ++ optionals vorbisSupport [
+    libvorbis
+  ]
+  ++ optionals mp123Support [
+    libmad
+  ]
+  ++ optionals flacSupport [
+    flac
+  ]
+  ++ optionals wavSupport [
+    libsndfile
+  ]
+  ++ optionals cdaSupport [
+    libcdio
+    libcddb
+  ]
+  ++ optionals aacSupport [
+    faad2
+  ]
+  ++ optionals opusSupport [
+    opusfile
+  ]
+  ++ optionals zipSupport [
+    libzip
+  ]
+  ++ optionals ffmpegSupport [
+    ffmpeg
+  ]
+  ++ optionals apeSupport [
+    yasm
+  ]
+  ++ optionals artworkSupport [
+    imlib2
+  ]
+  ++ optionals hotkeysSupport [
+    libX11
+  ]
+  ++ optionals osdSupport [
+    dbus
+  ]
+  ++ optionals alsaSupport [
+    alsa-lib
+  ]
+  ++ optionals pulseSupport [
+    libpulseaudio
+  ]
+  ++ optionals pipewireSupport [
+    pipewire
+  ]
+  ++ optionals resamplerSupport [
+    libsamplerate
+  ]
+  ++ optionals overloadSupport [
+    zlib
+  ]
+  ++ optionals wavpackSupport [
+    wavpack
+  ]
+  ++ optionals remoteSupport [
+    curl
+  ];
+
+  nativeBuildInputs = [
+    autoreconfHook
+    intltool
+    libtool
+    pkg-config
+    wrapGAppsHook3
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "Ultimate Music Player for GNU/Linux";
+    mainProgram = "deadbeef";
+    homepage = "http://deadbeef.sourceforge.net/";
+    downloadPage = "https://github.com/DeaDBeeF-Player/deadbeef";
+    license = lib.licenses.gpl2;
+    platforms = [
+      "x86_64-linux"
+      "i686-linux"
+    ];
+    maintainers = [ ];
+  };
+})
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 4fe3da820ac4..68af85ebbdb7 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10900,8 +10900,6 @@ with pkgs;
     inherit (darwin) autoSignDarwinBinariesHook;
   };
 
-  deadbeef = callPackage ../applications/audio/deadbeef { };
-
   deadbeefPlugins = {
     headerbar-gtk3 = callPackage ../applications/audio/deadbeef/plugins/headerbar-gtk3.nix { };
     lyricbar = callPackage ../applications/audio/deadbeef/plugins/lyricbar.nix { };
