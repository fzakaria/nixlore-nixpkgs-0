From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.dosbox: 0-unstable-2026-09-05 -> 0-unstable-2026-09-28
Date: Thu, 12 Nov 2026 10:07:33 +0000
Message-ID: <587105.patch.f07aff4e1c84@nixpkgs.nixlore.dev>
In-Reply-To: <587105@nixpkgs.nixlore.dev>
References: <587105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587105/commits/f07aff4e1c8485e973eb98c1acb338a8f6750e3f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream rebased the core on dosbox-core, moving the build to
libretro/Makefile.libretro, which builds bundled fluidsynth and munt
with cmake and ninja. Build the audio codecs and libsndfile against
nixpkgs instead of the bundled copies (which need autotools), and add
the SDL_net cflags and libsndfile libs that the Makefile leaves out.

The old gnu++11 workaround is no longer needed, as upstream now
builds with gnu++17. Add an install check that every symbol of the
core resolves.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 .../li/libretroPackages/cores/dosbox.nix      | 71 +++++++++++++++++--
 1 file changed, 67 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
index 82ab31c51be2..d42bcce98118 100644
--- a/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/dosbox.nix
@@ -2,19 +2,82 @@
   lib,
   fetchFromGitHub,
   mkLibretroCore,
+  alsa-lib,
+  cmake,
+  flac,
+  libogg,
+  libopus,
+  libsndfile,
+  libvorbis,
+  mpg123,
+  ninja,
+  opusfile,
+  pkg-config,
+  SDL,
+  SDL_net,
 }:
 mkLibretroCore {
   core = "dosbox";
-  version = "0-unstable-2026-09-05";
+  version = "0-unstable-2026-09-28";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "dosbox-libretro";
-    rev = "988aa330d10b1423873ebfd8dcb6106df2538c44";
-    hash = "sha256-yRipBvCzDyceBI35iHFMZPpl7md5fImRAQ8Azr7z9Rs=";
+    rev = "a563bb5e9753f207d74e9d8c417d793b784fa4be";
+    hash = "sha256-Gs1AV1gRBeTsqMCHiQjDRNXQGFPDsjDSuKDooevRydo=";
   };
 
-  env.CXXFLAGS = "-std=gnu++11";
+  # cmake and ninja are only used by Makefile.libretro to build the
+  # bundled fluidsynth and munt
+  extraNativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+  ];
+  dontUseCmakeConfigure = true;
+  dontUseNinjaBuild = true;
+  dontUseNinjaInstall = true;
+  dontUseNinjaCheck = true;
+
+  extraBuildInputs = [
+    alsa-lib
+    flac
+    libogg
+    libopus
+    libsndfile
+    libvorbis
+    mpg123
+    opusfile
+    SDL
+    SDL_net
+  ];
+
+  # Use the audio codecs and libsndfile from nixpkgs instead of the bundled copies
+  makeFlags = [
+    "BUNDLED_AUDIO_CODECS=0"
+    "BUNDLED_LIBSNDFILE=0"
+  ];
+
+  # Makefile.libretro only asks pkg-config for SDL_net's libs, not its cflags.
+  # The bundled static fluidsynth needs libsndfile, which its .pc file only
+  # lists in Requires.private, so link it explicitly.
+  preBuild = ''
+    export CXXFLAGS="$CXXFLAGS $(pkg-config --cflags SDL_net)"
+    export LDFLAGS="$LDFLAGS $(pkg-config --libs sndfile)"
+    cd libretro
+  '';
+
+  doInstallCheck = true;
+  installCheckPhase = ''
+    runHook preInstallCheck
+
+    # make sure every symbol of the core resolves
+    if ldd -r $out/lib/retroarch/cores/dosbox_libretro.so 2>&1 | grep 'undefined symbol'; then
+      exit 1
+    fi
+
+    runHook postInstallCheck
+  '';
 
   meta = {
     description = "Port of DOSBox to libretro";
