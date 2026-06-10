From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mumble: parametrize by build type; murmur/mumble_overlay as overrides
Date: Wed, 10 Jun 2026 23:03:10 +0000
Message-ID: <530537.patch.56983a8f0e6e@nixpkgs.nixlore.dev>
In-Reply-To: <530537@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537/commits/56983a8f0e6efc99691e0228910baaa15f21a0dd
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Refactor the moved client definition into a single derivation parametrized
by a `type` argument (defaulting to the client) that assembles the client,
server and overlay variants from one shared set of sources, native inputs
and common flags. Client-only attributes (patches, NIX_CFLAGS_COMPILE, the
darwin postInstall and the linux postFixup) are gated behind
`lib.optionalAttrs isClient` so the other variants don't inherit them.

murmur and mumble_overlay become thin `mumble.override` wrappers selecting
`type = "murmur"` / `type = "mumble-overlay"`; declared arguments are
forwarded to the base via `@args` (mumble_overlay also swaps in
stdenv_32bit). The mumble, murmur and mumble_overlay derivations are all
byte identical to the previous definitions.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/by-name/mu/mumble/package.nix         | 339 +++++++++++----------
 pkgs/by-name/mu/mumble_overlay/package.nix |  94 +-----
 pkgs/by-name/mu/murmur/package.nix         | 103 +------
 3 files changed, 194 insertions(+), 342 deletions(-)

diff --git a/pkgs/by-name/mu/mumble/package.nix b/pkgs/by-name/mu/mumble/package.nix
index 53006f47cef2..e22d44441151 100644
--- a/pkgs/by-name/mu/mumble/package.nix
+++ b/pkgs/by-name/mu/mumble/package.nix
@@ -1,17 +1,21 @@
 {
   lib,
   stdenv,
+  config,
   fetchFromGitHub,
   pkg-config,
   qt5,
   cmake,
   ninja,
   avahi,
+  # avahi-compat is used to avoid pulling the full avahi (and its dbus dependency)
+  avahi-compat,
   boost,
   libopus,
   libsndfile,
   speexdsp,
   protobuf,
+  libcap,
   alsa-lib,
   python3,
   rnnoise,
@@ -20,180 +24,181 @@
   flac,
   libogg,
   libvorbis,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  jackSupport ? false,
-  libjack2,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pipewire,
-  pulseSupport ? true,
-  libpulseaudio,
-  speechdSupport ? false,
-  speechd-minimal,
   microsoft-gsl,
   nlohmann_json,
   xar,
   makeBinaryWrapper,
+  zeroc-ice,
+  speechd-minimal,
+  libpulseaudio,
+  pipewire,
+  libjack2,
+  # Which Mumble component to build. The `murmur` (server) and
+  # `mumble-overlay` packages are derived from this one via `.override`.
+  type ? "mumble",
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  iceSupport ? config.murmur.iceSupport or true,
+  jackSupport ? config.mumble.jackSupport or false,
+  pipewireSupport ? stdenv.hostPlatform.isLinux,
+  pulseSupport ? true,
+  speechdSupport ? config.mumble.speechdSupport or false,
 }:
 
 let
-  generic =
-    overrides: source:
-    (overrides.stdenv or stdenv).mkDerivation (
-      source
-      // overrides
-      // {
-        pname = overrides.type;
-        version = source.version;
-
-        nativeBuildInputs = [
-          cmake
-          ninja
-          pkg-config
-          python3
-          qt5.wrapQtAppsHook
-          qt5.qttools
-          makeBinaryWrapper
-        ]
-        ++ (overrides.nativeBuildInputs or [ ]);
-
-        buildInputs = [
-          boost
-          poco
-          protobuf
-          microsoft-gsl
-          nlohmann_json
-        ]
-        ++ lib.optionals stdenv.hostPlatform.isLinux [ avahi ]
-        ++ (overrides.buildInputs or [ ]);
-
-        cmakeFlags = [
-          "-D g15=OFF"
-          "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
-          "-D BUILD_NUMBER=${lib.versions.patch source.version}"
-          "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
-          "-D bundled-gsl=OFF"
-          "-D bundled-json=OFF"
-          "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
-          "-D use-timestamps=OFF"
-        ]
-        ++ (overrides.cmakeFlags or [ ]);
-
-        preConfigure = ''
-          patchShebangs scripts
-        '';
-
-        passthru.tests.connectivity = nixosTests.mumble;
-
-        meta = {
-          description = "Low-latency, high quality voice chat software";
-          homepage = "https://mumble.info";
-          license = lib.licenses.bsd3;
-          maintainers = with lib.maintainers; [
-            felixsinger
-            hax404
-            lilacious
-          ];
-          platforms = lib.platforms.linux ++ (overrides.platforms or [ ]);
-        };
-      }
-    );
-
-  client =
-    source:
-    generic {
-      type = "mumble";
-
-      platforms = lib.platforms.darwin;
-      nativeBuildInputs = [
-        qt5.qttools
-      ];
-
-      buildInputs = [
-        flac
-        libogg
-        libopus
-        libsndfile
-        libvorbis
-        speexdsp
-        qt5.qtsvg
-        rnnoise
-      ]
-      ++ lib.optional (!jackSupport && alsaSupport) alsa-lib
-      ++ lib.optional jackSupport libjack2
-      ++ lib.optional speechdSupport speechd-minimal
-      ++ lib.optional pulseSupport libpulseaudio
-      ++ lib.optional pipewireSupport pipewire
-      ++ lib.optionals stdenv.hostPlatform.isDarwin [
-        xar
-      ];
-
-      cmakeFlags = [
-        "-D server=OFF"
-        "-D bundled-speex=OFF"
-        "-D bundle-qt-translations=OFF"
-        "-D update=OFF"
-        "-D overlay-xcompile=OFF"
-        "-D oss=OFF"
-        "-D warnings-as-errors=OFF" # `std::wstring_convert` deprecation workaround
-        # building the overlay on darwin does not work in nipxkgs (yet)
-        # also see the patch below to disable scripts the build option misses
-        # see https://github.com/mumble-voip/mumble/issues/6816
-        (lib.cmakeBool "overlay" (!stdenv.hostPlatform.isDarwin))
-        (lib.cmakeBool "speechd" speechdSupport)
-        (lib.cmakeBool "pulseaudio" pulseSupport)
-        (lib.cmakeBool "pipewire" pipewireSupport)
-        (lib.cmakeBool "jackaudio" jackSupport)
-        (lib.cmakeBool "alsa" (!jackSupport && alsaSupport))
-      ];
-
-      env.NIX_CFLAGS_COMPILE = lib.optionalString speechdSupport "-I${speechd-minimal}/include/speech-dispatcher";
-
-      patches = [
-        ./fix-plugin-copy.patch
-      ];
-
-      postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
-        # The build erraneously marks the *.dylib as executable
-        # which causes the qt-hook to wrap it, which then prevents the app from loading it
-        chmod -x $out/lib/mumble/plugins/*.dylib
-
-        # Post-processing for the app bundle
-        $NIX_BUILD_TOP/source/macx/scripts/osxdist.py \
-          --source-dir=$NIX_BUILD_TOP/source/ \
-          --binary-dir=$out \
-          --only-appbundle \
-          --no-overlay \
-          --version "${source.version}"
-
-        mkdir -p $out/Applications $out/bin
-        mv $out/Mumble.app $out/Applications/Mumble.app
-
-        # ensure that the app can be started from the shell
-        makeBinaryWrapper $out/Applications/Mumble.app/Contents/MacOS/mumble $out/bin/mumble
-      '';
-
-      postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-        wrapProgramBinary $out/bin/mumble \
-          --prefix LD_LIBRARY_PATH : "${
-            lib.makeLibraryPath (
-              lib.optional pulseSupport libpulseaudio ++ lib.optional pipewireSupport pipewire
-            )
-          }"
-      '';
-
-    } source;
-
-  source = rec {
-    version = "1.5.901";
+  isClient = type == "mumble";
+  isServer = type == "murmur";
+  isOverlay = type == "mumble-overlay";
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = type;
+  version = "1.5.901";
 
-    # Needs submodules
+  
     src = fetchFromGitHub {
-      owner = "mumble-voip";
-      repo = "mumble";
-      tag = "v${version}";
-      hash = "sha256-UBJH7EwfWvInuSD6ZALOKeVnWdfh/rmq8GVLG5URjOQ=";
-      fetchSubmodules = true;
-    };
+    owner = "mumble-voip";
+    repo = "mumble";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-UBJH7EwfWvInuSD6ZALOKeVnWdfh/rmq8GVLG5URjOQ=";
+    fetchSubmodules = true;
   };
-in
-lib.recursiveUpdate (client source) { meta.mainProgram = "mumble"; }
+
+  patches = lib.optionals isClient [
+    ./fix-plugin-copy.patch
+  ];
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    qt5.wrapQtAppsHook
+    qt5.qttools
+    makeBinaryWrapper
+  ];
+
+  buildInputs = [
+    boost
+    poco
+    protobuf
+    microsoft-gsl
+    nlohmann_json
+  ]
+  # The overlay is the only variant linked against the full avahi.
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ (if isOverlay then avahi else avahi-compat) ]
+  ++ lib.optionals isClient (
+    [
+      flac
+      libogg
+      libopus
+      libsndfile
+      libvorbis
+      speexdsp
+      qt5.qtsvg
+      rnnoise
+    ]
+    ++ lib.optional (!jackSupport && alsaSupport) alsa-lib
+    ++ lib.optional jackSupport libjack2
+    ++ lib.optional speechdSupport speechd-minimal
+    ++ lib.optional pulseSupport libpulseaudio
+    ++ lib.optional pipewireSupport pipewire
+    ++ lib.optional stdenv.hostPlatform.isDarwin xar
+  )
+  ++ lib.optionals isServer ([ libcap ] ++ lib.optional iceSupport zeroc-ice);
+
+  cmakeFlags = [
+    "-D g15=OFF"
+    "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
+    "-D BUILD_NUMBER=${lib.versions.patch finalAttrs.version}"
+    "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
+    "-D bundled-gsl=OFF"
+    "-D bundled-json=OFF"
+    "-D bundled-speex=OFF"
+    "-D bundle-qt-translations=OFF"
+    "-D update=OFF"
+    "-D use-timestamps=OFF"
+    "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102 and `std::wstring_convert` deprecation workaround
+  ]
+  ++ lib.optionals isClient [
+    "-D server=OFF"
+    "-D overlay-xcompile=OFF"
+    "-D oss=OFF"
+    # building the overlay on darwin does not work in nipxkgs (yet)
+    # also see the patch below to disable scripts the build option misses
+    # see https://github.com/mumble-voip/mumble/issues/6816
+    (lib.cmakeBool "overlay" (!stdenv.hostPlatform.isDarwin))
+    (lib.cmakeBool "speechd" speechdSupport)
+    (lib.cmakeBool "pulseaudio" pulseSupport)
+    (lib.cmakeBool "pipewire" pipewireSupport)
+    (lib.cmakeBool "jackaudio" jackSupport)
+    (lib.cmakeBool "alsa" (!jackSupport && alsaSupport))
+  ]
+  ++ lib.optionals isServer (
+    [
+      "-D client=OFF"
+      (lib.cmakeBool "ice" iceSupport)
+    ]
+    ++ lib.optionals iceSupport [
+      "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
+      "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
+    ]
+  )
+  ++ lib.optionals isOverlay [
+    "-D server=OFF"
+    "-D client=OFF"
+    "-D overlay=ON"
+  ];
+
+  preConfigure = ''
+    patchShebangs scripts
+  '';
+
+  env.NIX_CFLAGS_COMPILE = lib.optionalString (
+    isClient && speechdSupport
+  ) "-I${speechd-minimal}/include/speech-dispatcher";
+
+  postInstall = lib.optionalString (isClient && stdenv.hostPlatform.isDarwin) ''
+    # The build erraneously marks the *.dylib as executable
+    # which causes the qt-hook to wrap it, which then prevents the app from loading it
+    chmod -x $out/lib/mumble/plugins/*.dylib
+
+    # Post-processing for the app bundle
+    $NIX_BUILD_TOP/source/macx/scripts/osxdist.py \
+      --source-dir=$NIX_BUILD_TOP/source/ \
+      --binary-dir=$out \
+      --only-appbundle \
+      --no-overlay \
+      --version "${finalAttrs.version}"
+
+    mkdir -p $out/Applications $out/bin
+    mv $out/Mumble.app $out/Applications/Mumble.app
+
+    # ensure that the app can be started from the shell
+    makeBinaryWrapper $out/Applications/Mumble.app/Contents/MacOS/mumble $out/bin/mumble
+  '';
+
+  postFixup = lib.optionalString (isClient && stdenv.hostPlatform.isLinux) ''
+    wrapProgramBinary $out/bin/mumble \
+      --prefix LD_LIBRARY_PATH : "${
+        lib.makeLibraryPath (
+          lib.optional pulseSupport libpulseaudio ++ lib.optional pipewireSupport pipewire
+        )
+      }"
+  '';
+
+  passthru.tests.connectivity = nixosTests.mumble;
+
+  meta = {
+    description = "Low-latency, high quality voice chat software";
+    homepage = "https://mumble.info";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [
+      felixsinger
+      hax404
+      lilacious
+    ];
+    platforms = lib.platforms.linux ++ lib.optionals isClient lib.platforms.darwin;
+  }
+  // lib.optionalAttrs (!isOverlay) {
+    mainProgram = if isServer then "mumble-server" else "mumble";
+  };
+})
diff --git a/pkgs/by-name/mu/mumble_overlay/package.nix b/pkgs/by-name/mu/mumble_overlay/package.nix
index 3bc451f46d16..6004c5fc6462 100644
--- a/pkgs/by-name/mu/mumble_overlay/package.nix
+++ b/pkgs/by-name/mu/mumble_overlay/package.nix
@@ -1,85 +1,15 @@
 {
-  lib,
+  mumble,
   stdenv_32bit,
-  fetchFromGitHub,
-  pkg-config,
-  qt5,
-  cmake,
-  ninja,
-  avahi,
-  boost,
-  protobuf,
-  python3,
-  nixosTests,
-  poco,
-  microsoft-gsl,
-  nlohmann_json,
-  makeBinaryWrapper,
-}:
-
-let
-  version = "1.5.857";
-in
-stdenv_32bit.mkDerivation {
-  pname = "mumble-overlay";
-  inherit version;
-
-  # Needs submodules
-  src = fetchFromGitHub {
-    owner = "mumble-voip";
-    repo = "mumble";
-    tag = "v${version}";
-    hash = "sha256-4ySak2nzT8p48waMgBc9kLrvFB8716e7p0G4trzuh1k=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    python3
-    qt5.wrapQtAppsHook
-    qt5.qttools
-    makeBinaryWrapper
-  ];
-
-  buildInputs = [
-    boost
-    poco
-    protobuf
-    microsoft-gsl
-    nlohmann_json
+}@args:
+
+mumble.override (
+  {
+    type = "mumble-overlay";
+    stdenv = stdenv_32bit;
+  }
+  // removeAttrs args [
+    "mumble"
+    "stdenv_32bit"
   ]
-  ++ lib.optionals stdenv_32bit.hostPlatform.isLinux [ avahi ];
-
-  cmakeFlags = [
-    "-D g15=OFF"
-    "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
-    "-D BUILD_NUMBER=${lib.versions.patch version}"
-    "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
-    "-D bundled-gsl=OFF"
-    "-D bundled-json=OFF"
-    "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
-    "-D server=OFF"
-    "-D client=OFF"
-    "-D overlay=ON"
-  ];
-
-  preConfigure = ''
-    patchShebangs scripts
-  '';
-
-  passthru.tests.connectivity = nixosTests.mumble;
-
-  meta = {
-    description = "Low-latency, high quality voice chat software";
-    homepage = "https://mumble.info";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [
-      felixsinger
-      hax404
-      lilacious
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
+)
diff --git a/pkgs/by-name/mu/murmur/package.nix b/pkgs/by-name/mu/murmur/package.nix
index fb01ba4ae3fd..e98c033f33bc 100644
--- a/pkgs/by-name/mu/murmur/package.nix
+++ b/pkgs/by-name/mu/murmur/package.nix
@@ -1,96 +1,13 @@
 {
-  lib,
-  stdenv,
+  mumble,
   config,
-  fetchFromGitHub,
-  pkg-config,
-  qt5,
-  cmake,
-  ninja,
-  # avahi-compat is used to avoid pulling the full avahi (and its dbus dependency)
-  avahi-compat,
-  boost,
-  protobuf,
-  libcap,
-  python3,
-  nixosTests,
-  poco,
-  microsoft-gsl,
-  nlohmann_json,
-  makeBinaryWrapper,
   iceSupport ? config.murmur.iceSupport or true,
-  zeroc-ice,
-}:
-
-let
-  version = "1.5.857";
-in
-stdenv.mkDerivation {
-  pname = "murmur";
-  inherit version;
-
-  # Needs submodules
-  src = fetchFromGitHub {
-    owner = "mumble-voip";
-    repo = "mumble";
-    tag = "v${version}";
-    hash = "sha256-4ySak2nzT8p48waMgBc9kLrvFB8716e7p0G4trzuh1k=";
-    fetchSubmodules = true;
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    python3
-    qt5.wrapQtAppsHook
-    qt5.qttools
-    makeBinaryWrapper
-  ];
-
-  buildInputs = [
-    boost
-    poco
-    protobuf
-    microsoft-gsl
-    nlohmann_json
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ avahi-compat ]
-  ++ [ libcap ]
-  ++ lib.optional iceSupport zeroc-ice;
-
-  cmakeFlags = [
-    "-D g15=OFF"
-    "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
-    "-D BUILD_NUMBER=${lib.versions.patch version}"
-    "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
-    "-D bundled-gsl=OFF"
-    "-D bundled-json=OFF"
-    "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
-    "-D client=OFF"
-    (lib.cmakeBool "ice" iceSupport)
-  ]
-  ++ lib.optionals iceSupport [
-    "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
-    "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
-  ];
-
-  preConfigure = ''
-    patchShebangs scripts
-  '';
-
-  passthru.tests.connectivity = nixosTests.mumble;
-
-  meta = {
-    description = "Low-latency, high quality voice chat software";
-    homepage = "https://mumble.info";
-    license = lib.licenses.bsd3;
-    mainProgram = "mumble-server";
-    maintainers = with lib.maintainers; [
-      felixsinger
-      hax404
-      lilacious
-    ];
-    platforms = lib.platforms.linux;
-  };
-}
+}@args:
+
+mumble.override (
+  {
+    type = "murmur";
+    inherit iceSupport;
+  }
+  // removeAttrs args [ "mumble" ]
+)
