From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/32] espeak-ng: move to by-name/
Date: Tue, 21 Oct 2025 00:10:45 +0000
Message-ID: <454032.patch.5376c4415b7b@nixpkgs.nixlore.dev>
In-Reply-To: <454032@nixpkgs.nixlore.dev>
References: <454032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454032/commits/5376c4415b7bc074deee332dc921160f73b8be72
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/audio/espeak-ng/default.nix | 142 ------------------
 .../applications/audio/espeak-ng/mbrola.patch |  26 ----
 pkgs/by-name/es/espeak-ng/mbrola.patch        |  26 ++++
 pkgs/by-name/es/espeak-ng/package.nix         | 142 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +-
 5 files changed, 169 insertions(+), 170 deletions(-)
 delete mode 100644 pkgs/applications/audio/espeak-ng/default.nix
 delete mode 100644 pkgs/applications/audio/espeak-ng/mbrola.patch
 create mode 100644 pkgs/by-name/es/espeak-ng/mbrola.patch
 create mode 100644 pkgs/by-name/es/espeak-ng/package.nix

diff --git a/pkgs/applications/audio/espeak-ng/default.nix b/pkgs/applications/audio/espeak-ng/default.nix
deleted file mode 100644
index 0afba656b601..000000000000
--- a/pkgs/applications/audio/espeak-ng/default.nix
+++ /dev/null
@@ -1,142 +0,0 @@
-{
-  stdenv,
-  lib,
-  fetchFromGitHub,
-  fetchpatch,
-  replaceVars,
-
-  # build system
-  autoconf,
-  automake,
-  cmake,
-  libtool,
-  makeWrapper,
-  ninja,
-  pkg-config,
-  ronn,
-  which,
-
-  # dependencies
-  alsa-plugins,
-  asyncSupport ? true,
-  klattSupport ? true,
-  mbrola,
-  mbrolaSupport ? true,
-  pcaudiolib,
-  pcaudiolibSupport ? true,
-  sonic,
-  sonicSupport ? true,
-  speechPlayerSupport ? true,
-  ucdSupport ? false,
-  buildPackages,
-}:
-
-let
-  version = "1.52.0.1-unstable-2025-09-09";
-
-  src = fetchFromGitHub {
-    owner = "espeak-ng";
-    repo = "espeak-ng";
-    rev = "0d451f8c1c6ae837418b823bd9c4cbc574ea9ff5";
-    hash = "sha256-wpPi+YjSLhsEWfE3KEbL4A7o48qtz9fLRZ/u4xGOM2g=";
-  };
-
-  ucd-tools = stdenv.mkDerivation {
-    pname = "ucd-tools";
-    inherit version src;
-
-    sourceRoot = "${src.name}/src/ucd-tools";
-
-    # fix compatibility with CMake (https://cmake.org/cmake/help/v4.0/policy/CMP0000.html)
-    postPatch = ''
-      echo 'cmake_minimum_required(VERSION 4.0)' >> CMakeLists.txt
-    '';
-
-    nativeBuildInputs = [ cmake ];
-
-    installPhase = ''
-      runHook preInstall
-      mkdir $out
-      cp -v libucd.a $out/
-      runHook postInstall
-    '';
-  };
-in
-
-stdenv.mkDerivation rec {
-  pname = "espeak-ng";
-  inherit version src;
-
-  patches = [
-    # https://github.com/espeak-ng/espeak-ng/pull/2274
-    (fetchpatch {
-      name = "libsonic.patch";
-      url = "https://github.com/espeak-ng/espeak-ng/commit/83e646e711af608fafa8c01dd812cd29e073f644.patch";
-      hash = "sha256-UHuURyqRy/JVYYJH5EI5J2cpBfCNeTE24sMmheb+D2Q=";
-    })
-  ]
-  ++ lib.optionals mbrolaSupport [
-    # Hardcode correct mbrola paths.
-    (replaceVars ./mbrola.patch {
-      inherit mbrola;
-    })
-  ];
-
-  postPatch = lib.optionalString ucdSupport ''
-    ln -s ${ucd-tools}/libucd.a src/ucd-tools/libucd.a
-  '';
-
-  nativeBuildInputs = [
-    autoconf
-    automake
-    cmake
-    libtool
-    ninja
-    pkg-config
-    ronn
-    makeWrapper
-    which
-  ]
-  # Provide a native espeak-ng when cross compiling so intonations can be built
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    buildPackages.espeak-ng
-  ];
-
-  buildInputs =
-    lib.optional mbrolaSupport mbrola
-    ++ lib.optional pcaudiolibSupport pcaudiolib
-    ++ lib.optional sonicSupport sonic;
-
-  cmakeFlags = [
-    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
-    (lib.cmakeBool "USE_ASYNC" asyncSupport)
-    (lib.cmakeBool "USE_KLATT" klattSupport)
-    (lib.cmakeBool "USE_LIBPCAUDIO" pcaudiolibSupport)
-    (lib.cmakeBool "USE_LIBSONIC" sonicSupport)
-    (lib.cmakeBool "USE_MBROLA" mbrolaSupport)
-    (lib.cmakeBool "USE_SPEECHPLAYER" speechPlayerSupport)
-  ]
-  # Point CMake to the native build’s binary dir when cross compiling
-  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
-    "-DNativeBuild_DIR=${buildPackages.espeak-ng}/bin/"
-  ];
-
-  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
-    wrapProgram $out/bin/espeak-ng \
-      --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib
-  '';
-
-  passthru = {
-    inherit mbrolaSupport ucd-tools;
-  };
-
-  meta = {
-    description = "Speech synthesizer that supports more than hundred languages and accents";
-    homepage = "https://github.com/espeak-ng/espeak-ng";
-    changelog = "https://github.com/espeak-ng/espeak-ng/blob/${src.rev}/ChangeLog.md";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ aske ];
-    platforms = lib.platforms.all;
-    mainProgram = "espeak-ng";
-  };
-}
diff --git a/pkgs/applications/audio/espeak-ng/mbrola.patch b/pkgs/applications/audio/espeak-ng/mbrola.patch
deleted file mode 100644
index 47a1560ee569..000000000000
--- a/pkgs/applications/audio/espeak-ng/mbrola.patch
+++ /dev/null
@@ -1,26 +0,0 @@
-diff --git a/src/libespeak-ng/mbrowrap.c b/src/libespeak-ng/mbrowrap.c
-index e3e4b702..de06dd21 100644
---- a/src/libespeak-ng/mbrowrap.c
-+++ b/src/libespeak-ng/mbrowrap.c
-@@ -209,7 +209,7 @@ static int start_mbrola(const char *voice_path)
- 		signal(SIGTERM, SIG_IGN);
- 
- 		snprintf(charbuf, sizeof(charbuf), "%g", mbr_volume);
--		execlp("mbrola", "mbrola", "-e", "-v", charbuf,
-+		execlp("@mbrola/bin/mbrola@", "mbrola", "-e", "-v", charbuf,
- 		       voice_path, "-", "-.wav", (char *)NULL);
- 		/* if execution reaches this point then the exec() failed */
- 		snprintf(mbr_errorbuf, sizeof(mbr_errorbuf),
-diff --git a/src/libespeak-ng/synth_mbrola.c b/src/libespeak-ng/synth_mbrola.c
-index 5f9b0458..26a05635 100644
---- a/src/libespeak-ng/synth_mbrola.c
-+++ b/src/libespeak-ng/synth_mbrola.c
-@@ -95,7 +95,7 @@ espeak_ng_STATUS LoadMbrolaTable(const char *mbrola_voice, const char *phtrans,
- 	if (!load_MBR())
- 		return ENS_MBROLA_NOT_FOUND;
- 
--	sprintf(path, "%s/mbrola/%s", path_home, mbrola_voice);
-+	sprintf(path, "%s/@mbrola@/%s", path_home, mbrola_voice);
- #if PLATFORM_POSIX
- 	// if not found, then also look in
- 	//   $data_dir/mbrola/xx, $data_dir/mbrola/xx/xx, $data_dir/mbrola/voices/xx
diff --git a/pkgs/by-name/es/espeak-ng/mbrola.patch b/pkgs/by-name/es/espeak-ng/mbrola.patch
new file mode 100644
index 000000000000..47a1560ee569
--- /dev/null
+++ b/pkgs/by-name/es/espeak-ng/mbrola.patch
@@ -0,0 +1,26 @@
+diff --git a/src/libespeak-ng/mbrowrap.c b/src/libespeak-ng/mbrowrap.c
+index e3e4b702..de06dd21 100644
+--- a/src/libespeak-ng/mbrowrap.c
++++ b/src/libespeak-ng/mbrowrap.c
+@@ -209,7 +209,7 @@ static int start_mbrola(const char *voice_path)
+ 		signal(SIGTERM, SIG_IGN);
+ 
+ 		snprintf(charbuf, sizeof(charbuf), "%g", mbr_volume);
+-		execlp("mbrola", "mbrola", "-e", "-v", charbuf,
++		execlp("@mbrola/bin/mbrola@", "mbrola", "-e", "-v", charbuf,
+ 		       voice_path, "-", "-.wav", (char *)NULL);
+ 		/* if execution reaches this point then the exec() failed */
+ 		snprintf(mbr_errorbuf, sizeof(mbr_errorbuf),
+diff --git a/src/libespeak-ng/synth_mbrola.c b/src/libespeak-ng/synth_mbrola.c
+index 5f9b0458..26a05635 100644
+--- a/src/libespeak-ng/synth_mbrola.c
++++ b/src/libespeak-ng/synth_mbrola.c
+@@ -95,7 +95,7 @@ espeak_ng_STATUS LoadMbrolaTable(const char *mbrola_voice, const char *phtrans,
+ 	if (!load_MBR())
+ 		return ENS_MBROLA_NOT_FOUND;
+ 
+-	sprintf(path, "%s/mbrola/%s", path_home, mbrola_voice);
++	sprintf(path, "%s/@mbrola@/%s", path_home, mbrola_voice);
+ #if PLATFORM_POSIX
+ 	// if not found, then also look in
+ 	//   $data_dir/mbrola/xx, $data_dir/mbrola/xx/xx, $data_dir/mbrola/voices/xx
diff --git a/pkgs/by-name/es/espeak-ng/package.nix b/pkgs/by-name/es/espeak-ng/package.nix
new file mode 100644
index 000000000000..0afba656b601
--- /dev/null
+++ b/pkgs/by-name/es/espeak-ng/package.nix
@@ -0,0 +1,142 @@
+{
+  stdenv,
+  lib,
+  fetchFromGitHub,
+  fetchpatch,
+  replaceVars,
+
+  # build system
+  autoconf,
+  automake,
+  cmake,
+  libtool,
+  makeWrapper,
+  ninja,
+  pkg-config,
+  ronn,
+  which,
+
+  # dependencies
+  alsa-plugins,
+  asyncSupport ? true,
+  klattSupport ? true,
+  mbrola,
+  mbrolaSupport ? true,
+  pcaudiolib,
+  pcaudiolibSupport ? true,
+  sonic,
+  sonicSupport ? true,
+  speechPlayerSupport ? true,
+  ucdSupport ? false,
+  buildPackages,
+}:
+
+let
+  version = "1.52.0.1-unstable-2025-09-09";
+
+  src = fetchFromGitHub {
+    owner = "espeak-ng";
+    repo = "espeak-ng";
+    rev = "0d451f8c1c6ae837418b823bd9c4cbc574ea9ff5";
+    hash = "sha256-wpPi+YjSLhsEWfE3KEbL4A7o48qtz9fLRZ/u4xGOM2g=";
+  };
+
+  ucd-tools = stdenv.mkDerivation {
+    pname = "ucd-tools";
+    inherit version src;
+
+    sourceRoot = "${src.name}/src/ucd-tools";
+
+    # fix compatibility with CMake (https://cmake.org/cmake/help/v4.0/policy/CMP0000.html)
+    postPatch = ''
+      echo 'cmake_minimum_required(VERSION 4.0)' >> CMakeLists.txt
+    '';
+
+    nativeBuildInputs = [ cmake ];
+
+    installPhase = ''
+      runHook preInstall
+      mkdir $out
+      cp -v libucd.a $out/
+      runHook postInstall
+    '';
+  };
+in
+
+stdenv.mkDerivation rec {
+  pname = "espeak-ng";
+  inherit version src;
+
+  patches = [
+    # https://github.com/espeak-ng/espeak-ng/pull/2274
+    (fetchpatch {
+      name = "libsonic.patch";
+      url = "https://github.com/espeak-ng/espeak-ng/commit/83e646e711af608fafa8c01dd812cd29e073f644.patch";
+      hash = "sha256-UHuURyqRy/JVYYJH5EI5J2cpBfCNeTE24sMmheb+D2Q=";
+    })
+  ]
+  ++ lib.optionals mbrolaSupport [
+    # Hardcode correct mbrola paths.
+    (replaceVars ./mbrola.patch {
+      inherit mbrola;
+    })
+  ];
+
+  postPatch = lib.optionalString ucdSupport ''
+    ln -s ${ucd-tools}/libucd.a src/ucd-tools/libucd.a
+  '';
+
+  nativeBuildInputs = [
+    autoconf
+    automake
+    cmake
+    libtool
+    ninja
+    pkg-config
+    ronn
+    makeWrapper
+    which
+  ]
+  # Provide a native espeak-ng when cross compiling so intonations can be built
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    buildPackages.espeak-ng
+  ];
+
+  buildInputs =
+    lib.optional mbrolaSupport mbrola
+    ++ lib.optional pcaudiolibSupport pcaudiolib
+    ++ lib.optional sonicSupport sonic;
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_SHARED_LIBS" true)
+    (lib.cmakeBool "USE_ASYNC" asyncSupport)
+    (lib.cmakeBool "USE_KLATT" klattSupport)
+    (lib.cmakeBool "USE_LIBPCAUDIO" pcaudiolibSupport)
+    (lib.cmakeBool "USE_LIBSONIC" sonicSupport)
+    (lib.cmakeBool "USE_MBROLA" mbrolaSupport)
+    (lib.cmakeBool "USE_SPEECHPLAYER" speechPlayerSupport)
+  ]
+  # Point CMake to the native build’s binary dir when cross compiling
+  ++ lib.optionals (stdenv.hostPlatform != stdenv.buildPlatform) [
+    "-DNativeBuild_DIR=${buildPackages.espeak-ng}/bin/"
+  ];
+
+  postInstall = lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/espeak-ng \
+      --set ALSA_PLUGIN_DIR ${alsa-plugins}/lib/alsa-lib
+  '';
+
+  passthru = {
+    inherit mbrolaSupport ucd-tools;
+  };
+
+  meta = {
+    description = "Speech synthesizer that supports more than hundred languages and accents";
+    homepage = "https://github.com/espeak-ng/espeak-ng";
+    changelog = "https://github.com/espeak-ng/espeak-ng/blob/${src.rev}/ChangeLog.md";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ aske ];
+    platforms = lib.platforms.all;
+    mainProgram = "espeak-ng";
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 45b2ee319010..681e5213b1fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10997,8 +10997,7 @@ with pkgs;
 
   espeak-classic = callPackage ../applications/audio/espeak { };
 
-  espeak-ng = callPackage ../applications/audio/espeak-ng { };
-  espeak = res.espeak-ng;
+  espeak = espeak-ng;
 
   espeakedit = callPackage ../applications/audio/espeak/edit.nix { };
 
