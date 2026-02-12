From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openal-soft: rename from openalSoft
Date: Thu, 12 Feb 2026 04:18:03 +0000
Message-ID: <489668.patch.bb620fb5302c@nixpkgs.nixlore.dev>
In-Reply-To: <489668@nixpkgs.nixlore.dev>
References: <489668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489668/commits/bb620fb5302c3ddcb3cac20a58175ac377453b32
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fit attrname to pname
---
 .../telegram/telegram-desktop/unwrapped.nix   |  4 +-
 pkgs/by-name/mp/mpv-unwrapped/package.nix     |  4 +-
 pkgs/by-name/op/openal-soft/package.nix       | 73 +++++++++++++++++++
 pkgs/by-name/op/openalSoft/package.nix        | 73 -------------------
 pkgs/by-name/sc/scorched3d/package.nix        |  4 +-
 pkgs/by-name/wa/warzone2100/package.nix       |  4 +-
 pkgs/games/dwarf-fortress/unfuck.nix          |  4 +-
 pkgs/top-level/aliases.nix                    |  1 +
 pkgs/top-level/all-packages.nix               |  2 +-
 9 files changed, 85 insertions(+), 84 deletions(-)
 create mode 100644 pkgs/by-name/op/openal-soft/package.nix
 delete mode 100644 pkgs/by-name/op/openalSoft/package.nix

diff --git a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
index 0d93c3d9b056..ff4d63fb7d9c 100644
--- a/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
+++ b/pkgs/applications/networking/instant-messengers/telegram/telegram-desktop/unwrapped.nix
@@ -18,7 +18,7 @@
   xxHash,
   ffmpeg_6,
   protobuf,
-  openalSoft,
+  openal-soft,
   minizip,
   range-v3,
   tl-expected,
@@ -70,7 +70,7 @@ stdenv.mkDerivation (finalAttrs: {
     lz4
     xxHash
     ffmpeg_6
-    openalSoft
+    openal-soft
     minizip
     range-v3
     tl-expected
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
index bb33b4791262..6a6c72d2b299 100644
--- a/pkgs/by-name/mp/mpv-unwrapped/package.nix
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -45,7 +45,7 @@
   ninja,
   nixosTests,
   nv-codec-headers-11,
-  openalSoft,
+  openal-soft,
   pipewire,
   pkg-config,
   python3,
@@ -197,7 +197,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ lib.optionals jackaudioSupport [ libjack2 ]
   ++ lib.optionals javascriptSupport [ mujs ]
-  ++ lib.optionals openalSupport [ openalSoft ]
+  ++ lib.optionals openalSupport [ openal-soft ]
   ++ lib.optionals pipewireSupport [ pipewire ]
   ++ lib.optionals pulseSupport [ libpulseaudio ]
   ++ lib.optionals rubberbandSupport [ rubberband ]
diff --git a/pkgs/by-name/op/openal-soft/package.nix b/pkgs/by-name/op/openal-soft/package.nix
new file mode 100644
index 000000000000..76430b24fede
--- /dev/null
+++ b/pkgs/by-name/op/openal-soft/package.nix
@@ -0,0 +1,73 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  pkg-config,
+  removeReferencesTo,
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  alsa-lib,
+  dbusSupport ? !stdenv.hostPlatform.isDarwin,
+  dbus,
+  pipewireSupport ? !stdenv.hostPlatform.isDarwin,
+  pipewire,
+  pulseSupport ? !stdenv.hostPlatform.isDarwin,
+  libpulseaudio,
+  nix-update-script,
+  testers,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "openal-soft";
+  version = "1.24.3";
+
+  src = fetchFromGitHub {
+    owner = "kcat";
+    repo = "openal-soft";
+    tag = finalAttrs.version;
+    hash = "sha256-VQa3FD9NyvDv/+VbU+5lmV0LteiioJHpRkr1lnCn1g4=";
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+    removeReferencesTo
+  ];
+
+  buildInputs =
+    lib.optional alsaSupport alsa-lib
+    ++ lib.optional dbusSupport dbus
+    ++ lib.optional pipewireSupport pipewire
+    ++ lib.optional pulseSupport libpulseaudio;
+
+  cmakeFlags = [
+    # Automatically links dependencies without having to rely on dlopen, thus
+    # removes the need for NIX_LDFLAGS.
+    (lib.cmakeBool "ALSOFT_DLOPEN" false)
+    # allow oal-soft to find its own data files (e.g. HRTF profiles)
+    (lib.cmakeBool "ALSOFT_SEARCH_INSTALL_DATADIR" true)
+  ];
+
+  passthru = {
+    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
+
+    updateScript = nix-update-script {
+      extraArgs = [
+        "--version-regex"
+        "^(\\d+\\.\\d+\\.\\d+)$"
+      ];
+    };
+  };
+
+  meta = {
+    description = "OpenAL alternative";
+    homepage = "https://openal-soft.org/";
+    changelog = "https://github.com/kcat/openal-soft/blob/master/ChangeLog";
+    license = lib.licenses.lgpl2;
+    pkgConfigModules = [ "openal" ];
+    maintainers = with lib.maintainers; [ ftrvxmtrx ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/op/openalSoft/package.nix b/pkgs/by-name/op/openalSoft/package.nix
deleted file mode 100644
index 76430b24fede..000000000000
--- a/pkgs/by-name/op/openalSoft/package.nix
+++ /dev/null
@@ -1,73 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  pkg-config,
-  removeReferencesTo,
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  alsa-lib,
-  dbusSupport ? !stdenv.hostPlatform.isDarwin,
-  dbus,
-  pipewireSupport ? !stdenv.hostPlatform.isDarwin,
-  pipewire,
-  pulseSupport ? !stdenv.hostPlatform.isDarwin,
-  libpulseaudio,
-  nix-update-script,
-  testers,
-}:
-
-stdenv.mkDerivation (finalAttrs: {
-  pname = "openal-soft";
-  version = "1.24.3";
-
-  src = fetchFromGitHub {
-    owner = "kcat";
-    repo = "openal-soft";
-    tag = finalAttrs.version;
-    hash = "sha256-VQa3FD9NyvDv/+VbU+5lmV0LteiioJHpRkr1lnCn1g4=";
-  };
-
-  strictDeps = true;
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-    removeReferencesTo
-  ];
-
-  buildInputs =
-    lib.optional alsaSupport alsa-lib
-    ++ lib.optional dbusSupport dbus
-    ++ lib.optional pipewireSupport pipewire
-    ++ lib.optional pulseSupport libpulseaudio;
-
-  cmakeFlags = [
-    # Automatically links dependencies without having to rely on dlopen, thus
-    # removes the need for NIX_LDFLAGS.
-    (lib.cmakeBool "ALSOFT_DLOPEN" false)
-    # allow oal-soft to find its own data files (e.g. HRTF profiles)
-    (lib.cmakeBool "ALSOFT_SEARCH_INSTALL_DATADIR" true)
-  ];
-
-  passthru = {
-    tests.pkg-config = testers.testMetaPkgConfig finalAttrs.finalPackage;
-
-    updateScript = nix-update-script {
-      extraArgs = [
-        "--version-regex"
-        "^(\\d+\\.\\d+\\.\\d+)$"
-      ];
-    };
-  };
-
-  meta = {
-    description = "OpenAL alternative";
-    homepage = "https://openal-soft.org/";
-    changelog = "https://github.com/kcat/openal-soft/blob/master/ChangeLog";
-    license = lib.licenses.lgpl2;
-    pkgConfigModules = [ "openal" ];
-    maintainers = with lib.maintainers; [ ftrvxmtrx ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/by-name/sc/scorched3d/package.nix b/pkgs/by-name/sc/scorched3d/package.nix
index 8d781d15d676..d2669a36eb24 100644
--- a/pkgs/by-name/sc/scorched3d/package.nix
+++ b/pkgs/by-name/sc/scorched3d/package.nix
@@ -6,7 +6,7 @@
   libGL,
   glew,
   pkg-config,
-  openalSoft,
+  openal-soft,
   freealut,
   wxGTK32,
   libogg,
@@ -32,7 +32,7 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     libGL
     glew
-    openalSoft
+    openal-soft
     freealut
     wxGTK32
     libogg
diff --git a/pkgs/by-name/wa/warzone2100/package.nix b/pkgs/by-name/wa/warzone2100/package.nix
index 707e9a4872d4..1c48eedffb30 100644
--- a/pkgs/by-name/wa/warzone2100/package.nix
+++ b/pkgs/by-name/wa/warzone2100/package.nix
@@ -14,7 +14,7 @@
   libvorbis,
   libopus,
   openal,
-  openalSoft,
+  openal-soft,
   physfs,
   miniupnpc,
   libsodium,
@@ -63,7 +63,7 @@ stdenv.mkDerivation (finalAttrs: {
     libvorbis
     libopus
     openal
-    openalSoft
+    openal-soft
     physfs
     miniupnpc
     libsodium
diff --git a/pkgs/games/dwarf-fortress/unfuck.nix b/pkgs/games/dwarf-fortress/unfuck.nix
index fc0077124475..5d41bf65c60b 100644
--- a/pkgs/games/dwarf-fortress/unfuck.nix
+++ b/pkgs/games/dwarf-fortress/unfuck.nix
@@ -10,7 +10,7 @@
   SDL_image,
   SDL_ttf,
   glew,
-  openalSoft,
+  openal-soft,
   ncurses,
   glib,
   gtk2,
@@ -95,7 +95,7 @@ stdenv.mkDerivation {
     SDL_image
     SDL_ttf
     glew
-    openalSoft
+    openal-soft
     ncurses
     libsndfile
     zlib
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 8823598b6f53..e0aae9319de9 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -1432,6 +1432,7 @@ mapAliases {
   openafs_1_8 = throw "'openafs_1_8' has been renamed to/replaced by 'openafs'"; # Converted to throw 2025-10-27
   openai-triton-llvm = throw "'openai-triton-llvm' has been renamed to/replaced by 'triton-llvm'"; # Converted to throw 2025-10-27
   openai-whisper-cpp = throw "'openai-whisper-cpp' has been renamed to/replaced by 'whisper-cpp'"; # Converted to throw 2025-10-27
+  openalSoft = warnAlias "'openalSoft' has been renamed to 'openal-soft'" openal-soft; # Added 2026-02-09
   openbabel2 = throw "openbabel2 has been removed, as it was unused and unmaintained upstream; please use openbabel"; # Added 2025-09-17
   openbabel3 = openbabel; # Added 2025-09-17
   openbsdCross = throw "'openbsdCross' has been renamed to/replaced by 'openbsd'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 02cfd9bc8bbc..7bae0860166a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7251,7 +7251,7 @@ with pkgs;
 
   ogre = ogre_14;
 
-  openal = openalSoft;
+  openal = openal-soft;
 
   opencascade-occt_7_6 = opencascade-occt.overrideAttrs rec {
     pname = "opencascade-occt";
