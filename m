From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mumble: move to pkgs/by-name
Date: Wed, 10 Jun 2026 23:03:09 +0000
Message-ID: <530537.patch.822021d43d6a@nixpkgs.nixlore.dev>
In-Reply-To: <530537@nixpkgs.nixlore.dev>
References: <530537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530537/commits/822021d43d6a7a2d67042a1091598ffabc320854
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Move the package definition to pkgs/by-name. To keep git's rename
detection working (so `git log --follow` traces the file's history), the
old multi-output default.nix is moved to mumble/package.nix with its text
kept intact: the `generic`/`client`/`source` helpers are preserved and the
file simply returns the client derivation instead of an attribute set
(85% similarity).

The server and overlay outputs become their own by-name packages, murmur
and mumble_overlay. The two client patches are moved alongside mumble, and
the now-redundant all-packages.nix entries are dropped.

The follow-up commit refactors mumble into a single parametrized
derivation and expresses murmur/mumble_overlay as `mumble.override`; it is
kept separate so this move stays a detectable rename.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 .../networking/mumble/default.nix             | 237 ------------------
 .../networking/mumble/fix-plugin-copy.patch   |  13 -
 pkgs/by-name/mu/mumble/fix-plugin-copy.patch  |  13 +
 pkgs/by-name/mu/mumble/package.nix            | 199 +++++++++++++++
 pkgs/by-name/mu/mumble_overlay/package.nix    |  85 +++++++
 pkgs/by-name/mu/murmur/package.nix            |  96 +++++++
 pkgs/top-level/all-packages.nix               |  16 --
 7 files changed, 393 insertions(+), 266 deletions(-)
 delete mode 100644 pkgs/applications/networking/mumble/default.nix
 delete mode 100644 pkgs/applications/networking/mumble/fix-plugin-copy.patch
 create mode 100644 pkgs/by-name/mu/mumble/fix-plugin-copy.patch
 create mode 100644 pkgs/by-name/mu/mumble/package.nix
 create mode 100644 pkgs/by-name/mu/mumble_overlay/package.nix
 create mode 100644 pkgs/by-name/mu/murmur/package.nix

diff --git a/pkgs/applications/networking/mumble/default.nix b/pkgs/applications/networking/mumble/default.nix
deleted file mode 100644
index 604b5582985e..000000000000
--- a/pkgs/applications/networking/mumble/default.nix
+++ /dev/null
@@ -1,237 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  pkg-config,
-  qt5,
-  cmake,
-  ninja,
-  avahi,
-  boost,
-  libopus,
-  libsndfile,
-  speexdsp,
-  protobuf,
-  libcap,
-  alsa-lib,
-  python3,
-  rnnoise,
-  nixosTests,
-  poco,
-  flac,
-  libogg,
-  libvorbis,
-  stdenv_32bit,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  iceSupport ? true,
-  zeroc-ice,
-  jackSupport ? false,
-  libjack2,
-  pipewireSupport ? stdenv.hostPlatform.isLinux,
-  pipewire,
-  pulseSupport ? true,
-  libpulseaudio,
-  speechdSupport ? false,
-  speechd-minimal,
-  microsoft-gsl,
-  nlohmann_json,
-  xar,
-  makeBinaryWrapper,
-}:
-
-let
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
-  server =
-    source:
-    generic {
-      type = "murmur";
-
-      cmakeFlags = [
-        "-D client=OFF"
-        (lib.cmakeBool "ice" iceSupport)
-      ]
-      ++ lib.optionals iceSupport [
-        "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
-        "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
-      ];
-
-      buildInputs = [ libcap ] ++ lib.optional iceSupport zeroc-ice;
-    } source;
-
-  overlay =
-    source:
-    generic {
-      stdenv = stdenv_32bit;
-      type = "mumble-overlay";
-
-      cmakeFlags = [
-        "-D server=OFF"
-        "-D client=OFF"
-        "-D overlay=ON"
-      ];
-    } source;
-
-  source = rec {
-    version = "1.5.901";
-
-    # Needs submodules
-    src = fetchFromGitHub {
-      owner = "mumble-voip";
-      repo = "mumble";
-      tag = "v${version}";
-      hash = "sha256-UBJH7EwfWvInuSD6ZALOKeVnWdfh/rmq8GVLG5URjOQ=";
-      fetchSubmodules = true;
-    };
-  };
-in
-{
-  mumble = lib.recursiveUpdate (client source) { meta.mainProgram = "mumble"; };
-  murmur = lib.recursiveUpdate (server source) { meta.mainProgram = "mumble-server"; };
-  overlay = overlay source;
-}
diff --git a/pkgs/applications/networking/mumble/fix-plugin-copy.patch b/pkgs/applications/networking/mumble/fix-plugin-copy.patch
deleted file mode 100644
index e8c503944b42..000000000000
--- a/pkgs/applications/networking/mumble/fix-plugin-copy.patch
+++ /dev/null
@@ -1,13 +0,0 @@
-diff --git a/macx/scripts/osxdist.py b/macx/scripts/osxdist.py
-index bdc7fcbd2..2114caf37 100755
---- a/macx/scripts/osxdist.py
-+++ b/macx/scripts/osxdist.py
-@@ -151,7 +151,7 @@ class AppBundle(object):
- 		dst = os.path.join(self.bundle, 'Contents', 'Plugins')
- 		if not os.path.exists(dst):
- 			os.makedirs(dst)
--		for plugin in glob.glob(os.path.join(options.binary_dir, 'plugins') + '/*.dylib'):
-+		for plugin in glob.glob(os.path.join(options.binary_dir, 'lib/mumble/plugins') + '/*.dylib'):
- 			shutil.copy(plugin, dst)
-
- 	def update_plist(self):
diff --git a/pkgs/by-name/mu/mumble/fix-plugin-copy.patch b/pkgs/by-name/mu/mumble/fix-plugin-copy.patch
new file mode 100644
index 000000000000..e8c503944b42
--- /dev/null
+++ b/pkgs/by-name/mu/mumble/fix-plugin-copy.patch
@@ -0,0 +1,13 @@
+diff --git a/macx/scripts/osxdist.py b/macx/scripts/osxdist.py
+index bdc7fcbd2..2114caf37 100755
+--- a/macx/scripts/osxdist.py
++++ b/macx/scripts/osxdist.py
+@@ -151,7 +151,7 @@ class AppBundle(object):
+ 		dst = os.path.join(self.bundle, 'Contents', 'Plugins')
+ 		if not os.path.exists(dst):
+ 			os.makedirs(dst)
+-		for plugin in glob.glob(os.path.join(options.binary_dir, 'plugins') + '/*.dylib'):
++		for plugin in glob.glob(os.path.join(options.binary_dir, 'lib/mumble/plugins') + '/*.dylib'):
+ 			shutil.copy(plugin, dst)
+
+ 	def update_plist(self):
diff --git a/pkgs/by-name/mu/mumble/package.nix b/pkgs/by-name/mu/mumble/package.nix
new file mode 100644
index 000000000000..53006f47cef2
--- /dev/null
+++ b/pkgs/by-name/mu/mumble/package.nix
@@ -0,0 +1,199 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  qt5,
+  cmake,
+  ninja,
+  avahi,
+  boost,
+  libopus,
+  libsndfile,
+  speexdsp,
+  protobuf,
+  alsa-lib,
+  python3,
+  rnnoise,
+  nixosTests,
+  poco,
+  flac,
+  libogg,
+  libvorbis,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  jackSupport ? false,
+  libjack2,
+  pipewireSupport ? stdenv.hostPlatform.isLinux,
+  pipewire,
+  pulseSupport ? true,
+  libpulseaudio,
+  speechdSupport ? false,
+  speechd-minimal,
+  microsoft-gsl,
+  nlohmann_json,
+  xar,
+  makeBinaryWrapper,
+}:
+
+let
+  generic =
+    overrides: source:
+    (overrides.stdenv or stdenv).mkDerivation (
+      source
+      // overrides
+      // {
+        pname = overrides.type;
+        version = source.version;
+
+        nativeBuildInputs = [
+          cmake
+          ninja
+          pkg-config
+          python3
+          qt5.wrapQtAppsHook
+          qt5.qttools
+          makeBinaryWrapper
+        ]
+        ++ (overrides.nativeBuildInputs or [ ]);
+
+        buildInputs = [
+          boost
+          poco
+          protobuf
+          microsoft-gsl
+          nlohmann_json
+        ]
+        ++ lib.optionals stdenv.hostPlatform.isLinux [ avahi ]
+        ++ (overrides.buildInputs or [ ]);
+
+        cmakeFlags = [
+          "-D g15=OFF"
+          "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
+          "-D BUILD_NUMBER=${lib.versions.patch source.version}"
+          "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
+          "-D bundled-gsl=OFF"
+          "-D bundled-json=OFF"
+          "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
+          "-D use-timestamps=OFF"
+        ]
+        ++ (overrides.cmakeFlags or [ ]);
+
+        preConfigure = ''
+          patchShebangs scripts
+        '';
+
+        passthru.tests.connectivity = nixosTests.mumble;
+
+        meta = {
+          description = "Low-latency, high quality voice chat software";
+          homepage = "https://mumble.info";
+          license = lib.licenses.bsd3;
+          maintainers = with lib.maintainers; [
+            felixsinger
+            hax404
+            lilacious
+          ];
+          platforms = lib.platforms.linux ++ (overrides.platforms or [ ]);
+        };
+      }
+    );
+
+  client =
+    source:
+    generic {
+      type = "mumble";
+
+      platforms = lib.platforms.darwin;
+      nativeBuildInputs = [
+        qt5.qttools
+      ];
+
+      buildInputs = [
+        flac
+        libogg
+        libopus
+        libsndfile
+        libvorbis
+        speexdsp
+        qt5.qtsvg
+        rnnoise
+      ]
+      ++ lib.optional (!jackSupport && alsaSupport) alsa-lib
+      ++ lib.optional jackSupport libjack2
+      ++ lib.optional speechdSupport speechd-minimal
+      ++ lib.optional pulseSupport libpulseaudio
+      ++ lib.optional pipewireSupport pipewire
+      ++ lib.optionals stdenv.hostPlatform.isDarwin [
+        xar
+      ];
+
+      cmakeFlags = [
+        "-D server=OFF"
+        "-D bundled-speex=OFF"
+        "-D bundle-qt-translations=OFF"
+        "-D update=OFF"
+        "-D overlay-xcompile=OFF"
+        "-D oss=OFF"
+        "-D warnings-as-errors=OFF" # `std::wstring_convert` deprecation workaround
+        # building the overlay on darwin does not work in nipxkgs (yet)
+        # also see the patch below to disable scripts the build option misses
+        # see https://github.com/mumble-voip/mumble/issues/6816
+        (lib.cmakeBool "overlay" (!stdenv.hostPlatform.isDarwin))
+        (lib.cmakeBool "speechd" speechdSupport)
+        (lib.cmakeBool "pulseaudio" pulseSupport)
+        (lib.cmakeBool "pipewire" pipewireSupport)
+        (lib.cmakeBool "jackaudio" jackSupport)
+        (lib.cmakeBool "alsa" (!jackSupport && alsaSupport))
+      ];
+
+      env.NIX_CFLAGS_COMPILE = lib.optionalString speechdSupport "-I${speechd-minimal}/include/speech-dispatcher";
+
+      patches = [
+        ./fix-plugin-copy.patch
+      ];
+
+      postInstall = lib.optionalString stdenv.hostPlatform.isDarwin ''
+        # The build erraneously marks the *.dylib as executable
+        # which causes the qt-hook to wrap it, which then prevents the app from loading it
+        chmod -x $out/lib/mumble/plugins/*.dylib
+
+        # Post-processing for the app bundle
+        $NIX_BUILD_TOP/source/macx/scripts/osxdist.py \
+          --source-dir=$NIX_BUILD_TOP/source/ \
+          --binary-dir=$out \
+          --only-appbundle \
+          --no-overlay \
+          --version "${source.version}"
+
+        mkdir -p $out/Applications $out/bin
+        mv $out/Mumble.app $out/Applications/Mumble.app
+
+        # ensure that the app can be started from the shell
+        makeBinaryWrapper $out/Applications/Mumble.app/Contents/MacOS/mumble $out/bin/mumble
+      '';
+
+      postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+        wrapProgramBinary $out/bin/mumble \
+          --prefix LD_LIBRARY_PATH : "${
+            lib.makeLibraryPath (
+              lib.optional pulseSupport libpulseaudio ++ lib.optional pipewireSupport pipewire
+            )
+          }"
+      '';
+
+    } source;
+
+  source = rec {
+    version = "1.5.901";
+
+    # Needs submodules
+    src = fetchFromGitHub {
+      owner = "mumble-voip";
+      repo = "mumble";
+      tag = "v${version}";
+      hash = "sha256-UBJH7EwfWvInuSD6ZALOKeVnWdfh/rmq8GVLG5URjOQ=";
+      fetchSubmodules = true;
+    };
+  };
+in
+lib.recursiveUpdate (client source) { meta.mainProgram = "mumble"; }
diff --git a/pkgs/by-name/mu/mumble_overlay/package.nix b/pkgs/by-name/mu/mumble_overlay/package.nix
new file mode 100644
index 000000000000..3bc451f46d16
--- /dev/null
+++ b/pkgs/by-name/mu/mumble_overlay/package.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  stdenv_32bit,
+  fetchFromGitHub,
+  pkg-config,
+  qt5,
+  cmake,
+  ninja,
+  avahi,
+  boost,
+  protobuf,
+  python3,
+  nixosTests,
+  poco,
+  microsoft-gsl,
+  nlohmann_json,
+  makeBinaryWrapper,
+}:
+
+let
+  version = "1.5.857";
+in
+stdenv_32bit.mkDerivation {
+  pname = "mumble-overlay";
+  inherit version;
+
+  # Needs submodules
+  src = fetchFromGitHub {
+    owner = "mumble-voip";
+    repo = "mumble";
+    tag = "v${version}";
+    hash = "sha256-4ySak2nzT8p48waMgBc9kLrvFB8716e7p0G4trzuh1k=";
+    fetchSubmodules = true;
+  };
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
+  ++ lib.optionals stdenv_32bit.hostPlatform.isLinux [ avahi ];
+
+  cmakeFlags = [
+    "-D g15=OFF"
+    "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
+    "-D BUILD_NUMBER=${lib.versions.patch version}"
+    "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
+    "-D bundled-gsl=OFF"
+    "-D bundled-json=OFF"
+    "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
+    "-D server=OFF"
+    "-D client=OFF"
+    "-D overlay=ON"
+  ];
+
+  preConfigure = ''
+    patchShebangs scripts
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
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/by-name/mu/murmur/package.nix b/pkgs/by-name/mu/murmur/package.nix
new file mode 100644
index 000000000000..fb01ba4ae3fd
--- /dev/null
+++ b/pkgs/by-name/mu/murmur/package.nix
@@ -0,0 +1,96 @@
+{
+  lib,
+  stdenv,
+  config,
+  fetchFromGitHub,
+  pkg-config,
+  qt5,
+  cmake,
+  ninja,
+  # avahi-compat is used to avoid pulling the full avahi (and its dbus dependency)
+  avahi-compat,
+  boost,
+  protobuf,
+  libcap,
+  python3,
+  nixosTests,
+  poco,
+  microsoft-gsl,
+  nlohmann_json,
+  makeBinaryWrapper,
+  iceSupport ? config.murmur.iceSupport or true,
+  zeroc-ice,
+}:
+
+let
+  version = "1.5.857";
+in
+stdenv.mkDerivation {
+  pname = "murmur";
+  inherit version;
+
+  # Needs submodules
+  src = fetchFromGitHub {
+    owner = "mumble-voip";
+    repo = "mumble";
+    tag = "v${version}";
+    hash = "sha256-4ySak2nzT8p48waMgBc9kLrvFB8716e7p0G4trzuh1k=";
+    fetchSubmodules = true;
+  };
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
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ avahi-compat ]
+  ++ [ libcap ]
+  ++ lib.optional iceSupport zeroc-ice;
+
+  cmakeFlags = [
+    "-D g15=OFF"
+    "-D CMAKE_CXX_STANDARD=17" # protobuf >22 requires C++ 17
+    "-D BUILD_NUMBER=${lib.versions.patch version}"
+    "-D CMAKE_UNITY_BUILD=ON" # Upstream uses this in their build pipeline to speed up builds
+    "-D bundled-gsl=OFF"
+    "-D bundled-json=OFF"
+    "-D warnings-as-errors=OFF" # protobuf 34.x `[[nodiscard]]` workaround https://github.com/mumble-voip/mumble/issues/7102
+    "-D client=OFF"
+    (lib.cmakeBool "ice" iceSupport)
+  ]
+  ++ lib.optionals iceSupport [
+    "-D Ice_HOME=${lib.getDev zeroc-ice};${lib.getLib zeroc-ice}"
+    "-D Ice_SLICE_DIR=${lib.getDev zeroc-ice}/share/ice/slice"
+  ];
+
+  preConfigure = ''
+    patchShebangs scripts
+  '';
+
+  passthru.tests.connectivity = nixosTests.mumble;
+
+  meta = {
+    description = "Low-latency, high quality voice chat software";
+    homepage = "https://mumble.info";
+    license = lib.licenses.bsd3;
+    mainProgram = "mumble-server";
+    maintainers = with lib.maintainers; [
+      felixsinger
+      hax404
+      lilacious
+    ];
+    platforms = lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index faeef8563850..59325b3dfc74 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9179,22 +9179,6 @@ with pkgs;
 
   mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
 
-  murmur =
-    (callPackages ../applications/networking/mumble {
-      avahi = avahi-compat;
-      pulseSupport = config.pulseaudio or false;
-      iceSupport = config.murmur.iceSupport or true;
-    }).murmur;
-
-  mumble =
-    (callPackages ../applications/networking/mumble {
-      avahi = avahi-compat;
-      jackSupport = config.mumble.jackSupport or false;
-      speechdSupport = config.mumble.speechdSupport or false;
-    }).mumble;
-
-  mumble_overlay = (callPackages ../applications/networking/mumble { }).overlay;
-
   netmaker = callPackage ../applications/networking/netmaker { subPackages = [ "." ]; };
   netmaker-full = callPackage ../applications/networking/netmaker { };
 
