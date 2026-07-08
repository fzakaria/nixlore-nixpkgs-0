From: =?utf-8?q?Oliver_J=C3=B5gar?= <me@treier.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] ocp: init at 3.5.0
Date: Wed, 08 Jul 2026 20:33:30 +0000
Message-ID: <539709.patch.c220c8709b9f@nixpkgs.nixlore.dev>
In-Reply-To: <539709@nixpkgs.nixlore.dev>
References: <539709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539709/commits/c220c8709b9f83543b919097ca5d15edf3e69470
X-GitHub-Login: treierxyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/oc/ocp/package.nix | 112 ++++++++++++++++++++++++++++++++
 1 file changed, 112 insertions(+)
 create mode 100644 pkgs/by-name/oc/ocp/package.nix

diff --git a/pkgs/by-name/oc/ocp/package.nix b/pkgs/by-name/oc/ocp/package.nix
new file mode 100644
index 000000000000..aa34b6060202
--- /dev/null
+++ b/pkgs/by-name/oc/ocp/package.nix
@@ -0,0 +1,112 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  pkg-config,
+  xa,
+  perl,
+  hexdump,
+  shared-mime-info,
+  desktop-file-utils,
+  ncurses,
+  zlib,
+  bzip2,
+  sdl3,
+  freetype,
+  libdiscid,
+  libpng,
+  libjpeg_turbo,
+  libogg,
+  libvorbis,
+  libopus,
+  game-music-emu,
+  libmad,
+  flac,
+  cjson,
+  alsa-lib,
+  speex,
+  wavpack,
+  ancient,
+  unifont,
+
+  withDefaultSoundfont ? true,
+  timidity,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "ocp";
+  version = "3.5.0";
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "mywave82";
+    repo = "opencubicplayer";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-9LY4yIWdzfy6eHBX0Jkv2814+BBwzGVvY/cZwdV3naA=";
+    fetchSubmodules = true;
+  };
+
+  strictDeps = true;
+
+  nativeBuildInputs = [
+    pkg-config
+    xa
+    perl
+    hexdump
+    shared-mime-info
+    desktop-file-utils
+  ];
+
+  buildInputs = [
+    ncurses
+    zlib
+    bzip2
+    sdl3
+    freetype
+    libdiscid
+    libpng
+    libjpeg_turbo
+    libogg
+    libvorbis
+    libopus
+    game-music-emu
+    libmad
+    flac
+    cjson
+    alsa-lib
+    speex
+    wavpack
+    ancient
+  ];
+
+  configureFlags = [
+    "--with-builtin=core"
+    "--without-update-desktop-database"
+    "--with-unifont-otf=${unifont}/share/fonts/opentype/unifont/unifont.otf"
+    "--with-unifont-csur-otf=${unifont}/share/fonts/opentype/unifont/unifont_csur.otf"
+    "--with-unifont-upper-otf=${unifont}/share/fonts/opentype/unifont/unifont_upper.otf"
+  ]
+  ++ lib.optionals withDefaultSoundfont [
+    "--with-timidity-default-path=${timidity}/share/timidity"
+  ];
+
+  postPatch = ''
+    patchShebangs --build playsndh/psgplay-git/script/tos
+  '';
+
+  meta = {
+    description = "Text-based music file player";
+    longDescription = ''
+      Open Cubic Player plays and visualizes various tracked
+      music formats (Amiga modules, S3M, IT), chiptunes and other
+      formats related to the demoscene. Visual output can be done through
+      nCurses, Linux console (VCSA + FrameBuffer) or SDL.
+    '';
+    homepage = "https://github.com/mywave82/opencubicplayer";
+    changelog = "https://github.com/mywave82/opencubicplayer/blob/v${finalAttrs.src.tag}/Changelog";
+    license = lib.licenses.gpl2Plus;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ treierxyz ];
+    mainProgram = "ocp";
+  };
+})
