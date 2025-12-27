From: "SchweGELBin" <abramjannikmichael06@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mpv{,-unwrapped,Scripts}: move to by-name
Date: Sat, 27 Dec 2025 17:11:16 +0000
Message-ID: <474601.patch.58c1eb6eae88@nixpkgs.nixlore.dev>
In-Reply-To: <474601@nixpkgs.nixlore.dev>
References: <474601@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474601/commits/58c1eb6eae88d3c523cf880bb6cf27690dd314c7
X-GitHub-Login: SchweGELBin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 ci/OWNERS                                     |   4 +-
 doc/release-notes/rl-2605.section.md          |   2 +-
 pkgs/applications/video/mpv/default.nix       | 336 ------------------
 pkgs/applications/video/mpv/scripts.nix       | 128 -------
 .../video/mpv/scripts/autosub.nix             |  34 --
 .../video/mpv/scripts/autosubsync-mpv.nix     |  38 --
 .../video/mpv/scripts/bdanmaku.nix            |  36 --
 .../video/mpv/scripts/buildLua.nix            | 107 ------
 .../video/mpv/scripts/builtins.nix            |  44 ---
 .../video/mpv/scripts/chapterskip.nix         |  30 --
 .../video/mpv/scripts/convert.nix             |  49 ---
 .../video/mpv/scripts/convert.patch           | 102 ------
 .../applications/video/mpv/scripts/cutter.nix |  48 ---
 .../video/mpv/scripts/dynamic-crop.nix        |  27 --
 .../video/mpv/scripts/easycrop.nix            |  44 ---
 .../applications/video/mpv/scripts/eisa01.nix |  89 -----
 .../video/mpv/scripts/evafast.nix             |  28 --
 .../video/mpv/scripts/inhibit-gnome.nix       |  43 ---
 .../video/mpv/scripts/manga-reader.nix        |  29 --
 pkgs/applications/video/mpv/scripts/memo.nix  |  27 --
 .../video/mpv/scripts/modernx-zydezu.nix      |  44 ---
 .../video/mpv/scripts/modernx.nix             |  40 ---
 .../video/mpv/scripts/modernz.nix             |  40 ---
 pkgs/applications/video/mpv/scripts/mpris.nix |  51 ---
 .../video/mpv/scripts/mpv-cheatsheet.nix      |  46 ---
 .../video/mpv/scripts/mpv-discord.nix         |  44 ---
 .../video/mpv/scripts/mpv-gallery-view.nix    |  77 ----
 .../video/mpv/scripts/mpv-image-viewer.nix    |  58 ---
 .../video/mpv/scripts/mpv-notify-send.nix     |  35 --
 .../video/mpv/scripts/mpv-osc-modern.nix      |  40 ---
 .../video/mpv/scripts/mpv-osc-tethys.nix      |  27 --
 .../video/mpv/scripts/mpv-playlistmanager.nix |  33 --
 .../video/mpv/scripts/mpv-slicing.nix         |  34 --
 .../video/mpv/scripts/mpv-subtitle-lines.nix  |  27 --
 .../video/mpv/scripts/mpv-webm.nix            |  35 --
 .../video/mpv/scripts/mpvacious.nix           |  46 ---
 .../video/mpv/scripts/occivink.nix            |  62 ----
 pkgs/applications/video/mpv/scripts/quack.nix |  33 --
 .../video/mpv/scripts/quality-menu.nix        |  30 --
 .../applications/video/mpv/scripts/reload.nix |  31 --
 .../video/mpv/scripts/simple-mpv-webui.nix    |  44 ---
 .../video/mpv/scripts/skipsilence.nix         |  27 --
 .../mpv/scripts/sponsorblock-minimal.nix      |  37 --
 .../video/mpv/scripts/sponsorblock.nix        |  52 ---
 .../video/mpv/scripts/thumbfast.nix           |  34 --
 .../video/mpv/scripts/thumbnail.nix           |  37 --
 .../video/mpv/scripts/twitch-chat.nix         |  35 --
 pkgs/applications/video/mpv/scripts/uosc.nix  |  49 ---
 .../video/mpv/scripts/videoclip.nix           |  44 ---
 .../video/mpv/scripts/visualizer.nix          |  24 --
 .../video/mpv/scripts/vr-reversal.nix         |  42 ---
 .../video/mpv/scripts/webtorrent-mpv-hook.nix | 108 ------
 .../video/mpv/scripts/youtube-chat.nix        |  41 ---
 .../video/mpv/scripts/youtube-upnext.nix      |  33 --
 pkgs/applications/video/mpv/wrapper.nix       | 163 ---------
 pkgs/by-name/mp/mpv-unwrapped/package.nix     | 335 +++++++++++++++++
 pkgs/by-name/mp/mpv/package.nix               | 154 ++++++++
 pkgs/by-name/mp/mpv/scripts.nix               | 128 +++++++
 pkgs/by-name/mp/mpv/scripts/autosub.nix       |  34 ++
 .../mp/mpv/scripts/autosubsync-mpv.nix        |  38 ++
 pkgs/by-name/mp/mpv/scripts/bdanmaku.nix      |  36 ++
 pkgs/by-name/mp/mpv/scripts/buildLua.nix      | 107 ++++++
 pkgs/by-name/mp/mpv/scripts/builtins.nix      |  44 +++
 pkgs/by-name/mp/mpv/scripts/chapterskip.nix   |  30 ++
 pkgs/by-name/mp/mpv/scripts/convert.nix       |  49 +++
 pkgs/by-name/mp/mpv/scripts/convert.patch     | 102 ++++++
 pkgs/by-name/mp/mpv/scripts/cutter.nix        |  48 +++
 pkgs/by-name/mp/mpv/scripts/dynamic-crop.nix  |  27 ++
 pkgs/by-name/mp/mpv/scripts/easycrop.nix      |  44 +++
 pkgs/by-name/mp/mpv/scripts/eisa01.nix        |  89 +++++
 pkgs/by-name/mp/mpv/scripts/evafast.nix       |  28 ++
 pkgs/by-name/mp/mpv/scripts/inhibit-gnome.nix |  43 +++
 pkgs/by-name/mp/mpv/scripts/manga-reader.nix  |  29 ++
 pkgs/by-name/mp/mpv/scripts/memo.nix          |  27 ++
 .../by-name/mp/mpv/scripts/modernx-zydezu.nix |  44 +++
 pkgs/by-name/mp/mpv/scripts/modernx.nix       |  40 +++
 pkgs/by-name/mp/mpv/scripts/modernz.nix       |  40 +++
 pkgs/by-name/mp/mpv/scripts/mpris.nix         |  51 +++
 .../by-name/mp/mpv/scripts/mpv-cheatsheet.nix |  46 +++
 pkgs/by-name/mp/mpv/scripts/mpv-discord.nix   |  44 +++
 .../mp/mpv/scripts/mpv-gallery-view.nix       |  77 ++++
 .../mp/mpv/scripts/mpv-image-viewer.nix       |  58 +++
 .../mp/mpv/scripts/mpv-notify-send.nix        |  35 ++
 .../by-name/mp/mpv/scripts/mpv-osc-modern.nix |  40 +++
 .../by-name/mp/mpv/scripts/mpv-osc-tethys.nix |  27 ++
 .../mp/mpv/scripts/mpv-playlistmanager.nix    |  33 ++
 pkgs/by-name/mp/mpv/scripts/mpv-slicing.nix   |  34 ++
 .../mp/mpv/scripts/mpv-subtitle-lines.nix     |  27 ++
 pkgs/by-name/mp/mpv/scripts/mpv-webm.nix      |  35 ++
 pkgs/by-name/mp/mpv/scripts/mpvacious.nix     |  46 +++
 pkgs/by-name/mp/mpv/scripts/occivink.nix      |  62 ++++
 pkgs/by-name/mp/mpv/scripts/quack.nix         |  33 ++
 pkgs/by-name/mp/mpv/scripts/quality-menu.nix  |  30 ++
 pkgs/by-name/mp/mpv/scripts/reload.nix        |  31 ++
 .../mp/mpv/scripts/simple-mpv-webui.nix       |  44 +++
 pkgs/by-name/mp/mpv/scripts/skipsilence.nix   |  27 ++
 .../mp/mpv/scripts/sponsorblock-minimal.nix   |  37 ++
 pkgs/by-name/mp/mpv/scripts/sponsorblock.nix  |  52 +++
 pkgs/by-name/mp/mpv/scripts/thumbfast.nix     |  34 ++
 pkgs/by-name/mp/mpv/scripts/thumbnail.nix     |  37 ++
 pkgs/by-name/mp/mpv/scripts/twitch-chat.nix   |  35 ++
 pkgs/by-name/mp/mpv/scripts/uosc.nix          |  49 +++
 pkgs/by-name/mp/mpv/scripts/videoclip.nix     |  44 +++
 pkgs/by-name/mp/mpv/scripts/visualizer.nix    |  24 ++
 pkgs/by-name/mp/mpv/scripts/vr-reversal.nix   |  42 +++
 .../mp/mpv/scripts/webtorrent-mpv-hook.nix    | 108 ++++++
 pkgs/by-name/mp/mpv/scripts/youtube-chat.nix  |  41 +++
 .../by-name/mp/mpv/scripts/youtube-upnext.nix |  33 ++
 pkgs/top-level/all-packages.nix               |   9 +-
 109 files changed, 2836 insertions(+), 2853 deletions(-)
 delete mode 100644 pkgs/applications/video/mpv/default.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/autosub.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/bdanmaku.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/buildLua.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/builtins.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/chapterskip.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/convert.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/convert.patch
 delete mode 100644 pkgs/applications/video/mpv/scripts/cutter.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/dynamic-crop.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/easycrop.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/eisa01.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/evafast.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/inhibit-gnome.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/manga-reader.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/memo.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/modernx-zydezu.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/modernx.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/modernz.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpris.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-cheatsheet.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-discord.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-osc-modern.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-slicing.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpv-webm.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/mpvacious.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/occivink.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/quack.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/quality-menu.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/reload.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/skipsilence.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/sponsorblock.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/thumbfast.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/thumbnail.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/twitch-chat.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/uosc.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/videoclip.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/visualizer.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/vr-reversal.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/youtube-chat.nix
 delete mode 100644 pkgs/applications/video/mpv/scripts/youtube-upnext.nix
 delete mode 100644 pkgs/applications/video/mpv/wrapper.nix
 create mode 100644 pkgs/by-name/mp/mpv-unwrapped/package.nix
 create mode 100644 pkgs/by-name/mp/mpv/package.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/autosub.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/autosubsync-mpv.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/buildLua.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/builtins.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/chapterskip.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/convert.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/convert.patch
 create mode 100644 pkgs/by-name/mp/mpv/scripts/cutter.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/dynamic-crop.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/easycrop.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/eisa01.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/evafast.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/inhibit-gnome.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/manga-reader.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/memo.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/modernx.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/modernz.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpris.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-discord.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-gallery-view.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-image-viewer.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-notify-send.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-osc-modern.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-slicing.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/mpvacious.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/occivink.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/quack.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/quality-menu.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/reload.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/simple-mpv-webui.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/skipsilence.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/thumbfast.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/thumbnail.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/uosc.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/videoclip.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/visualizer.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/vr-reversal.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/youtube-chat.nix
 create mode 100644 pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix

diff --git a/ci/OWNERS b/ci/OWNERS
index 85a03002e851..4f5f9eaa8ba2 100644
--- a/ci/OWNERS
+++ b/ci/OWNERS
@@ -373,8 +373,8 @@ pkgs/development/python-modules/buildcatrust/ @ajs124 @lukegb @mweinelt
 /pkgs/development/lua-modules         @NixOS/lua
 
 # mpvScripts
-/pkgs/applications/video/mpv/scripts            @uninsane
-/pkgs/applications/video/mpv/scripts.nix        @uninsane
+/pkgs/by-name/mp/mpv/scripts     @uninsane
+/pkgs/by-name/mp/mpv/scripts.nix @uninsane
 
 # Neovim
 /pkgs/applications/editors/neovim      @NixOS/neovim
diff --git a/doc/release-notes/rl-2605.section.md b/doc/release-notes/rl-2605.section.md
index b29ecaa1c829..7765ef095702 100644
--- a/doc/release-notes/rl-2605.section.md
+++ b/doc/release-notes/rl-2605.section.md
@@ -93,7 +93,7 @@
 
 ### Deprecations {#sec-nixpkgs-release-26.05-lib-deprecations}
 
-- Create the first release note entry in this section!
+- `mpv-unwrapped.scripts` and `mpv-unwrapped.wrapper` have been removed. Please use `mpvScripts` and `mpv.override` accordingly.
 
 
 ### Additions and Improvements {#sec-nixpkgs-release-26.05-lib-additions-improvements}
diff --git a/pkgs/applications/video/mpv/default.nix b/pkgs/applications/video/mpv/default.nix
deleted file mode 100644
index 0a1694877590..000000000000
--- a/pkgs/applications/video/mpv/default.nix
+++ /dev/null
@@ -1,336 +0,0 @@
-{
-  lib,
-  SDL2,
-  addDriverRunpath,
-  alsa-lib,
-  bash,
-  buildPackages,
-  callPackage,
-  config,
-  docutils,
-  fetchFromGitHub,
-  fetchpatch,
-  ffmpeg,
-  freefont_ttf,
-  freetype,
-  lcms2,
-  libGL,
-  libX11,
-  libXScrnSaver,
-  libXext,
-  libXpresent,
-  libXrandr,
-  libarchive,
-  libass,
-  libbluray,
-  libbs2b,
-  libcaca,
-  libcdio,
-  libcdio-paranoia,
-  libdrm,
-  libdisplay-info,
-  libdvdnav,
-  libjack2,
-  libplacebo,
-  libpthreadstubs,
-  libpulseaudio,
-  libsixel,
-  libuchardet,
-  libva,
-  libvdpau,
-  libxkbcommon,
-  lua,
-  makeBinaryWrapper,
-  libgbm,
-  meson,
-  mujs,
-  ninja,
-  nixosTests,
-  nv-codec-headers-11,
-  openalSoft,
-  pipewire,
-  pkg-config,
-  python3,
-  rubberband,
-  shaderc, # instead of spirv-cross
-  stdenv,
-  swift,
-  testers,
-  vapoursynth,
-  vulkan-headers,
-  vulkan-loader,
-  wayland,
-  wayland-protocols,
-  wayland-scanner,
-  zimg,
-
-  # Boolean
-  alsaSupport ? stdenv.hostPlatform.isLinux,
-  archiveSupport ? true,
-  bluraySupport ? true,
-  bs2bSupport ? true,
-  cacaSupport ? true,
-  cddaSupport ? false,
-  cmsSupport ? true,
-  drmSupport ? stdenv.hostPlatform.isLinux,
-  dvbinSupport ? stdenv.hostPlatform.isLinux,
-  dvdnavSupport ? true,
-  jackaudioSupport ? false,
-  javascriptSupport ? true,
-  openalSupport ? true,
-  pipewireSupport ? !stdenv.hostPlatform.isDarwin,
-  pulseSupport ? config.pulseaudio or (!stdenv.hostPlatform.isDarwin),
-  rubberbandSupport ? true,
-  sdl2Support ? false,
-  sixelSupport ? false,
-  vaapiSupport ? !stdenv.hostPlatform.isDarwin && (x11Support || waylandSupport),
-  vapoursynthSupport ? false,
-  vdpauSupport ? true,
-  vulkanSupport ? true,
-  waylandSupport ? !stdenv.hostPlatform.isDarwin,
-  x11Support ? !stdenv.hostPlatform.isDarwin,
-  zimgSupport ? true,
-  versionCheckHook,
-}:
-
-let
-  luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
-in
-stdenv.mkDerivation (finalAttrs: {
-  pname = "mpv";
-  version = "0.41.0";
-
-  outputs = [
-    "out"
-    "dev"
-    "doc"
-    "man"
-  ];
-
-  src = fetchFromGitHub {
-    owner = "mpv-player";
-    repo = "mpv";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-gJWqfvPE6xOKlgj2MzZgXiyOKxksJlY/tL6T/BeG19c=";
-  };
-
-  postPatch = lib.concatStringsSep "\n" [
-    # Don't reference compile time dependencies or create a build outputs cycle
-    # between out and dev
-    ''
-      substituteInPlace meson.build \
-        --replace-fail "conf_data.set_quoted('CONFIGURATION', meson.build_options())" \
-                       "conf_data.set_quoted('CONFIGURATION', '<omitted>')"
-    ''
-    # A trick to patchShebang everything except mpv_identify.sh
-    ''
-      pushd TOOLS
-      mv mpv_identify.sh mpv_identify
-      patchShebangs *.py *.sh
-      mv mpv_identify mpv_identify.sh
-      popd
-    ''
-  ];
-
-  # Ensure we reference 'lib' (not 'out') of Swift.
-  # TODO: Remove this once the Swift wrapper doesn’t include these.
-  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    export SWIFT_LIB_DYNAMIC="${lib.getLib swift.swift}/lib/swift/macosx"
-  '';
-
-  mesonFlags = [
-    (lib.mesonOption "default_library" "shared")
-    (lib.mesonBool "libmpv" true)
-    (lib.mesonEnable "manpage-build" true)
-    (lib.mesonEnable "cdda" cddaSupport)
-    (lib.mesonEnable "dvbin" dvbinSupport)
-    (lib.mesonEnable "dvdnav" dvdnavSupport)
-    (lib.mesonEnable "openal" openalSupport)
-    (lib.mesonEnable "sdl2-audio" sdl2Support)
-    (lib.mesonEnable "sdl2-gamepad" sdl2Support)
-    (lib.mesonEnable "sdl2-video" sdl2Support)
-  ];
-
-  mesonAutoFeatures = "auto";
-
-  nativeBuildInputs = [
-    addDriverRunpath
-    docutils # for rst2man
-    meson
-    ninja
-    pkg-config
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [
-    buildPackages.darwin.sigtool
-    swift
-    makeBinaryWrapper
-  ]
-  ++ lib.optionals waylandSupport [ wayland-scanner ];
-
-  buildInputs = [
-    bash
-    ffmpeg
-    freetype
-    libass
-    libplacebo
-    libpthreadstubs
-    libuchardet
-    luaEnv
-    python3
-  ]
-  ++ lib.optionals alsaSupport [ alsa-lib ]
-  ++ lib.optionals archiveSupport [ libarchive ]
-  ++ lib.optionals bluraySupport [ libbluray ]
-  ++ lib.optionals bs2bSupport [ libbs2b ]
-  ++ lib.optionals cacaSupport [ libcaca ]
-  ++ lib.optionals cddaSupport [
-    libcdio
-    libcdio-paranoia
-  ]
-  ++ lib.optionals cmsSupport [ lcms2 ]
-  ++ lib.optionals drmSupport [
-    libdrm
-    libdisplay-info
-    libgbm
-  ]
-  ++ lib.optionals dvdnavSupport [
-    libdvdnav
-    libdvdnav.libdvdread
-  ]
-  ++ lib.optionals jackaudioSupport [ libjack2 ]
-  ++ lib.optionals javascriptSupport [ mujs ]
-  ++ lib.optionals openalSupport [ openalSoft ]
-  ++ lib.optionals pipewireSupport [ pipewire ]
-  ++ lib.optionals pulseSupport [ libpulseaudio ]
-  ++ lib.optionals rubberbandSupport [ rubberband ]
-  ++ lib.optionals sdl2Support [ SDL2 ]
-  ++ lib.optionals sixelSupport [ libsixel ]
-  ++ lib.optionals vaapiSupport [ libva ]
-  ++ lib.optionals vapoursynthSupport [ vapoursynth ]
-  ++ lib.optionals vdpauSupport [ libvdpau ]
-  ++ lib.optionals vulkanSupport [
-    shaderc
-    vulkan-headers
-    vulkan-loader
-  ]
-  ++ lib.optionals waylandSupport [
-    wayland
-    wayland-protocols
-    libxkbcommon
-  ]
-  ++ lib.optionals x11Support [
-    libX11
-    libXext
-    libGL
-    libXrandr
-    libXpresent
-    libXScrnSaver
-  ]
-  ++ lib.optionals zimgSupport [ zimg ]
-  ++ lib.optionals stdenv.hostPlatform.isLinux [ nv-codec-headers-11 ];
-
-  # https://github.com/mpv-player/mpv/issues/15591#issuecomment-2764797522
-  # In file included from ../player/clipboard/clipboard-mac.m:19:
-  # ./osdep/mac/swift.h:270:9: fatal error: '.../app_bridge_objc-1.pch' file not found
-  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
-    NIX_SWIFTFLAGS_COMPILE = "-disable-bridging-pch";
-  };
-
-  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    pushd .. # Must be run from the source dir because it uses relative paths
-    python3 TOOLS/osxbundle.py -s build/mpv
-    popd
-  '';
-
-  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    (allow mach-lookup (global-name "com.apple.coreservices.launchservicesd"))
-  '';
-
-  postInstall = ''
-    # Use a standard font
-    mkdir -p $out/share/mpv
-    ln -s ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
-
-    pushd ../TOOLS
-    cp mpv_identify.sh umpv $out/bin/
-    popd
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    pushd $out/share/applications
-
-    sed -e '/Icon=/ ! s|mpv|umpv|g; s|^Exec=.*|Exec=umpv %U|' \
-      mpv.desktop > umpv.desktop
-    printf "NoDisplay=true\n" >> umpv.desktop
-    printf "StartupNotify=false\n" >> umpv.desktop
-    popd
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    mkdir -p $out/Applications
-    cp -r mpv.app $out/Applications
-
-    # On macOS, many things won’t work properly unless `mpv(1)` is
-    # executed from the app bundle, such as spatial audio with
-    # `--ao=avfoundation`. This wrapper ensures that those features
-    # work reliably and also avoids shipping two copies of the entire
-    # `mpv` executable.
-    makeWrapper $out/Applications/mpv.app/Contents/MacOS/mpv $out/bin/mpv
-  '';
-
-  # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
-  # See the explanation in addDriverRunpath.
-  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
-    addDriverRunpath $out/bin/mpv
-    patchShebangs --update --host $out/bin/umpv $out/bin/mpv_identify.sh
-  '';
-
-  nativeInstallCheckInputs = [
-    versionCheckHook
-  ];
-  doInstallCheck = true;
-
-  passthru = {
-    inherit
-      # The wrapper consults luaEnv and lua.version
-      luaEnv
-      lua
-      # In the wrapper, we want to reference vapoursynth which has the `python3`
-      # passthru attribute (which has the `sitePrefix` attribute). This way we'll
-      # be sure that in the wrapper we'll use the same python3.sitePrefix used to
-      # build vapoursynth.
-      vapoursynthSupport
-      vapoursynth
-      ;
-
-    wrapper = callPackage ./wrapper.nix { };
-    scripts = callPackage ./scripts.nix { };
-
-    tests = {
-      inherit (nixosTests) mpv;
-
-      pkg-config = testers.hasPkgConfigModules {
-        package = finalAttrs.finalPackage;
-        moduleNames = [ "mpv" ];
-      };
-    };
-  };
-
-  meta = {
-    homepage = "https://mpv.io";
-    description = "General-purpose media player, fork of MPlayer and mplayer2";
-    longDescription = ''
-      mpv is a free and open-source general-purpose video player, based on the
-      MPlayer and mplayer2 projects, with great improvements above both.
-    '';
-    changelog = "https://github.com/mpv-player/mpv/releases/tag/v${finalAttrs.version}";
-    license = [
-      lib.licenses.gpl2Plus
-      lib.licenses.lgpl21Plus
-    ];
-    mainProgram = "mpv";
-    maintainers = with lib.maintainers; [
-      fpletz
-      SchweGELBin
-    ];
-    platforms = lib.platforms.unix;
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts.nix b/pkgs/applications/video/mpv/scripts.nix
deleted file mode 100644
index b90501c0e7cf..000000000000
--- a/pkgs/applications/video/mpv/scripts.nix
+++ /dev/null
@@ -1,128 +0,0 @@
-{
-  lib,
-  config,
-  newScope,
-  runCommand,
-}:
-
-let
-  unionOfDisjoints = lib.foldr lib.attrsets.unionOfDisjoint { };
-
-  addTests =
-    attrPath: drv:
-    if !lib.isDerivation drv then
-      drv
-    else
-      let
-        name = lib.concatStringsSep "." attrPath;
-
-        inherit (drv) scriptName;
-        scriptPath = "share/mpv/scripts/${scriptName}";
-        fullScriptPath = "${drv}/${scriptPath}";
-      in
-      drv.overrideAttrs (old: {
-        passthru = (old.passthru or { }) // {
-          tests = unionOfDisjoints [
-            (old.passthru.tests or { })
-
-            {
-              scriptName-is-valid =
-                runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid"
-                  {
-                    meta.maintainers = with lib.maintainers; [ nicoo ];
-                    preferLocalBuild = true;
-                  }
-                  ''
-                    if [ -e "${fullScriptPath}" ]; then
-                      touch $out
-                    else
-                      echo "mpvScripts.${name} does not contain a script named \"${scriptName}\"" >&2
-                      exit 1
-                    fi
-                  '';
-            }
-
-            # can't check whether `fullScriptPath` is a directory, in pure-evaluation mode
-            (lib.optionalAttrs
-              (
-                !lib.any (s: lib.hasSuffix s drv.passthru.scriptName) [
-                  ".js"
-                  ".lua"
-                  ".so"
-                ]
-              )
-              {
-                single-main-in-script-dir =
-                  runCommand "mpvScripts.${name}.passthru.tests.single-main-in-script-dir"
-                    {
-                      meta.maintainers = with lib.maintainers; [ nicoo ];
-                      preferLocalBuild = true;
-                    }
-                    ''
-                      die() {
-                        echo "$@" >&2
-                        exit 1
-                      }
-
-                      cd "${drv}/${scriptPath}"  # so the glob expands to filenames only
-                      mains=( main.* )
-                      if [ "''${#mains[*]}" -eq 1 ]; then
-                        touch $out
-                      elif [ "''${#mains[*]}" -eq 0 ]; then
-                        die "'${scriptPath}' contains no 'main.*' file"
-                      else
-                        die "'${scriptPath}' contains multiple 'main.*' files:" "''${mains[*]}"
-                      fi
-                    '';
-              }
-            )
-          ];
-        };
-      });
-
-  scope =
-    self:
-    with lib;
-    pipe
-      {
-        inherit (self) callPackage;
-        directory = ./scripts;
-      }
-      [
-        packagesFromDirectoryRecursive
-        recurseIntoAttrs
-        (mapAttrsRecursiveCond (x: x.recurseForDerivations or false) addTests)
-      ];
-
-  mkAliases = self: {
-    inherit (self.builtins)
-      acompressor
-      autocrop
-      autodeint
-      autoload
-      ; # added 2024-11-28
-    inherit (self.eisa01)
-      smart-copy-paste-2
-      smartskip
-      ; # added 2025-03-09
-    inherit (self.occivink)
-      blacklistExtensions
-      crop
-      encode
-      seekTo
-      ; # added 2024-11-28
-    youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
-  };
-in
-
-lib.pipe scope [
-  (lib.makeScope newScope)
-  (
-    self:
-    let
-      aliases = mkAliases self;
-    in
-    assert builtins.intersectAttrs self aliases == { };
-    self // lib.optionalAttrs config.allowAliases aliases
-  )
-]
diff --git a/pkgs/applications/video/mpv/scripts/autosub.nix b/pkgs/applications/video/mpv/scripts/autosub.nix
deleted file mode 100644
index 9f11ff840c9c..000000000000
--- a/pkgs/applications/video/mpv/scripts/autosub.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  python3Packages,
-}:
-buildLua {
-  pname = "mpv-autosub";
-  version = "0-unstable-2021-06-29";
-  scriptPath = "autosub.lua";
-
-  src = fetchFromGitHub {
-    owner = "davidde";
-    repo = "mpv-autosub";
-    rev = "35115355bd339681f97d067538356c29e5b14afa";
-    hash = "sha256-BKT/Tzwl5ZA4fbdc/cxz0+CYc1zyY/KOXc58x5GYow0=";
-  };
-
-  preInstall = ''
-    substituteInPlace autosub.lua --replace-fail \
-      "local subliminal = '/home/david/.local/bin/subliminal'" \
-      "local subliminal = '${lib.getExe' python3Packages.subliminal "subliminal"}'"
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Fully automatic subtitle downloading for the MPV media player";
-    homepage = "https://github.com/davidde/mpv-autosub";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.octvs ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix b/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
deleted file mode 100644
index 0e39cef46902..000000000000
--- a/pkgs/applications/video/mpv/scripts/autosubsync-mpv.nix
+++ /dev/null
@@ -1,38 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  buildLua,
-  ffsubsync,
-}:
-
-buildLua {
-  pname = "autosubsync-mpv";
-  version = "0-unstable-2024-10-29";
-
-  src = fetchFromGitHub {
-    owner = "joaquintorres";
-    repo = "autosubsync-mpv";
-    rev = "125ac13d1b84b3a64bb2e912225a8356c1c01364";
-    sha256 = "sha256-Xwu8WTB3p3YDTydfyidF/zpN6CyTQyZgQvGX/HAa9hw=";
-  };
-
-  # While nixpkgs only packages alass, we might as well make that the default
-  patchPhase = ''
-    runHook prePatch
-    substituteInPlace autosubsync.lua                                            \
-      --replace-warn 'ffsubsync_path = ""' 'ffsubsync_path = "${lib.getExe ffsubsync}"'   \
-      --replace-warn 'audio_subsync_tool = "ask"' 'audio_subsync_tool = "ffsubsync"' \
-      --replace-warn 'altsub_subsync_tool = "ask"' 'altsub_subsync_tool = "ffsubsync"'
-    runHook postPatch
-  '';
-
-  scriptPath = "./";
-  passthru.scriptName = "autosubsync-mpv";
-
-  meta = {
-    description = "Automatically sync subtitles in mpv using the `n` button";
-    homepage = "https://github.com/joaquintorres/autosubsync-mpv";
-    maintainers = with lib.maintainers; [ kovirobi ];
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/bdanmaku.nix b/pkgs/applications/video/mpv/scripts/bdanmaku.nix
deleted file mode 100644
index 05d8924e5e74..000000000000
--- a/pkgs/applications/video/mpv/scripts/bdanmaku.nix
+++ /dev/null
@@ -1,36 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  nix-update-script,
-  biliass,
-}:
-
-buildLua {
-  pname = "bdanmaku";
-  version = "0-unstable-2025-01-15";
-
-  scriptPath = "bdanmaku.lua";
-  src = fetchFromGitHub {
-    owner = "UlyssesZh";
-    repo = "bdanmaku";
-    rev = "c9f2dca413a7148a662f006b8c524ccbd7a1945b";
-    hash = "sha256-XbkKXZoC+Rqn0gSyyw8sn2VJO73MlatOS0lm2tcwcfY=";
-  };
-
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ biliass ])
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Mpv plugin to correctly display Bilibili danmaku, powered by biliass";
-    homepage = "https://github.com/UlyssesZh/bdanmaku";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ulysseszhan ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/buildLua.nix b/pkgs/applications/video/mpv/scripts/buildLua.nix
deleted file mode 100644
index d078790ee3cc..000000000000
--- a/pkgs/applications/video/mpv/scripts/buildLua.nix
+++ /dev/null
@@ -1,107 +0,0 @@
-{ lib, stdenvNoCC }:
-
-let
-  # Escape strings for embedding in shell scripts
-  escaped = s: "'${lib.escape [ "'" ] s}'";
-  escapedList = lib.concatMapStringsSep " " escaped;
-
-  fileName = pathStr: lib.last (lib.splitString "/" pathStr);
-  scriptsDir = "$out/share/mpv/scripts";
-
-  # similar to `lib.extends`, but with inverted precedence and recursive update
-  extendedBy =
-    args: orig: self:
-    let
-      super = args self;
-    in
-    lib.recursiveUpdate (orig super) super;
-in
-
-lib.makeOverridable (
-  args:
-  stdenvNoCC.mkDerivation (
-    extendedBy (if lib.isFunction args then args else (_: args)) (
-      {
-        pname,
-        extraScriptsToCopy ? [ ],
-        runtime-dependencies ? [ ],
-        ...
-      }@args:
-      let
-        strippedName =
-          with builtins;
-          let
-            groups = match "mpv[-_](.*)" pname;
-          in
-          if groups != null then head groups else pname;
-        # either passthru.scriptName, inferred from scriptPath, or from pname
-        scriptName =
-          (args.passthru or { }).scriptName
-            or (if args ? scriptPath then fileName args.scriptPath else "${strippedName}.lua");
-        scriptPath = args.scriptPath or "./${scriptName}";
-      in
-      {
-        dontBuild = true;
-        preferLocalBuild = true;
-
-        # Prevent `patch` from emitting `.orig` files (that end up in the output)
-        patchFlags = [
-          "--no-backup-if-mismatch"
-          "-p1"
-        ];
-
-        outputHashMode = "recursive";
-        installPhase = ''
-          runHook preInstall
-
-          if [ -d "${scriptPath}" ]; then
-            [ -f "${scriptPath}/main.lua" ] || {
-              echo "Script directory '${scriptPath}' does not contain 'main.lua'" >&2
-              exit 1
-            }
-            [ ${with builtins; toString (length extraScriptsToCopy)} -eq 0 ] || {
-              echo "mpvScripts.buildLua does not support 'extraScriptsToCopy'" \
-                   "when 'scriptPath' is a directory" >&2
-              exit 1
-            }
-            mkdir -p "${scriptsDir}"
-            cp -a "${scriptPath}" "${scriptsDir}/${scriptName}"
-          else
-            install -m644 -Dt "${scriptsDir}" ${escaped scriptPath}
-            ${lib.optionalString (
-              extraScriptsToCopy != [ ]
-            ) ''cp -at "${scriptsDir}/" ${escapedList extraScriptsToCopy}''}
-          fi
-
-          runHook postInstall
-        '';
-
-        passthru = {
-          inherit scriptName;
-        }
-        // lib.optionalAttrs (runtime-dependencies != [ ]) {
-          extraWrapperArgs = [
-            "--prefix"
-            "PATH"
-            ":"
-            (lib.makeBinPath runtime-dependencies)
-          ]
-          ++ args.passthru.extraWrapperArgs or [ ];
-        };
-        meta = {
-          platforms = lib.platforms.all;
-        }
-        // (
-          let
-            pos =
-              if (args.meta or { }) ? description then
-                builtins.unsafeGetAttrPos "description" args.meta
-              else
-                builtins.unsafeGetAttrPos "pname" args;
-          in
-          lib.optionalAttrs (pos != null) { position = "${pos.file}:${toString pos.line}"; }
-        );
-      }
-    )
-  )
-)
diff --git a/pkgs/applications/video/mpv/scripts/builtins.nix b/pkgs/applications/video/mpv/scripts/builtins.nix
deleted file mode 100644
index 9263423035aa..000000000000
--- a/pkgs/applications/video/mpv/scripts/builtins.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildLua,
-  mpv-unwrapped,
-}:
-
-let
-  mkBuiltin =
-    name: args:
-    let
-      srcPath = "TOOLS/lua/${name}.lua";
-    in
-    buildLua (
-      lib.attrsets.recursiveUpdate rec {
-        inherit (mpv-unwrapped) src version;
-        pname = "mpv-${name}";
-
-        dontUnpack = true;
-        scriptPath = "${src}/${srcPath}";
-
-        meta = {
-          inherit (mpv-unwrapped.meta) license;
-          homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${srcPath}";
-        };
-      } args
-    );
-in
-lib.recurseIntoAttrs (
-  lib.mapAttrs (name: lib.makeOverridable (mkBuiltin name)) {
-    acompressor.meta = {
-      description = "Script to toggle and control ffmpeg's dynamic range compression filter";
-      maintainers = with lib.maintainers; [ nicoo ];
-    };
-
-    autocrop.meta.description = "This script uses the lavfi cropdetect filter to automatically insert a crop filter with appropriate parameters for the currently playing video";
-
-    autodeint.meta.description = "This script uses the lavfi idet filter to automatically insert the appropriate deinterlacing filter based on a short section of the currently playing video";
-
-    autoload.meta = {
-      description = "This script automatically loads playlist entries before and after the currently played file";
-      maintainers = [ lib.maintainers.dawidsowa ];
-    };
-  }
-)
diff --git a/pkgs/applications/video/mpv/scripts/chapterskip.nix b/pkgs/applications/video/mpv/scripts/chapterskip.nix
deleted file mode 100644
index b1b993df3692..000000000000
--- a/pkgs/applications/video/mpv/scripts/chapterskip.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-}:
-
-buildLua {
-  pname = "chapterskip";
-
-  version = "0-unstable-2022-09-08";
-  src = fetchFromGitHub {
-    owner = "po5";
-    repo = "chapterskip";
-    rev = "b26825316e3329882206ae78dc903ebc4613f039";
-    hash = "sha256-OTrLQE3rYvPQamEX23D6HttNjx3vafWdTMxTiWpDy90=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Automatically skips chapters based on title";
-    longDescription = ''
-      MPV script that skips chapters based on their title, categorized using regexes.
-      The set of skipped categories can be configured globally, or by an auto-profile.
-    '';
-    homepage = "https://github.com/po5/chapterskip";
-    license = lib.licenses.unfree; # https://github.com/po5/chapterskip/issues/10
-    maintainers = with lib.maintainers; [ nicoo ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/convert.nix b/pkgs/applications/video/mpv/scripts/convert.nix
deleted file mode 100644
index 34243ab928d3..000000000000
--- a/pkgs/applications/video/mpv/scripts/convert.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchgit,
-  unstableGitUpdater,
-
-  buildLua,
-  libnotify,
-  mkvtoolnix-cli,
-  yad,
-}:
-
-buildLua {
-  pname = "mpv-convert-script";
-  version = "0-unstable-2015-07-02";
-  src = fetchgit {
-    url = "https://gist.github.com/Zehkul/25ea7ae77b30af959be0";
-    rev = "f95cee43e390e843a47e8ec9d1711a12a8cd343d";
-    sha256 = "13m7l4sy2r8jv2sfrb3vvqvnim4a9ilnv28q5drlg09v298z3mck";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  patches = [ ./convert.patch ];
-
-  postPatch = ''
-    substituteInPlace convert_script.lua \
-      --replace-fail 'mkvpropedit_exe = "mkvpropedit"' \
-                'mkvpropedit_exe = "${lib.getExe' mkvtoolnix-cli "mkvpropedit"}"' \
-      --replace-fail 'mkvmerge_exe = "mkvmerge"' \
-                'mkvmerge_exe = "${lib.getExe' mkvtoolnix-cli "mkvmerge"}"' \
-      --replace-fail 'yad_exe = "yad"' \
-                'yad_exe = "${lib.getExe yad}"' \
-      --replace-fail 'notify_send_exe = "notify-send"' \
-                'notify_send_exe = "${lib.getExe libnotify}"' \
-  '';
-
-  scriptPath = "convert_script.lua";
-
-  meta = {
-    description = "Convert parts of a video while you are watching it in mpv";
-    homepage = "https://gist.github.com/Zehkul/25ea7ae77b30af959be0";
-    maintainers = [ lib.maintainers.Profpatsch ];
-    longDescription = ''
-      When this script is loaded into mpv, you can hit Alt+W to mark the beginning
-      and Alt+W again to mark the end of the clip. Then a settings window opens.
-    '';
-    # author was asked to add a license https://gist.github.com/Zehkul/25ea7ae77b30af959be0#gistcomment-3715700
-    license = lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/convert.patch b/pkgs/applications/video/mpv/scripts/convert.patch
deleted file mode 100644
index d3a891bb34cd..000000000000
--- a/pkgs/applications/video/mpv/scripts/convert.patch
+++ /dev/null
@@ -1,102 +0,0 @@
-diff --git "a/Convert Script \342\200\223 README.md" "b/Convert Script \342\200\223 README.md"
-index 8e062c1..6e0d798 100644
---- "a/Convert Script \342\200\223 README.md"	
-+++ "b/Convert Script \342\200\223 README.md"	
-@@ -68,7 +68,7 @@ and set some options in ``mpv/lua-settings/convert_script.conf`` or with ``--scr
-     If you don’t want to upgrade your yad. Features like appending segments won’t be available. 
- 
-     libvpx_fps
--    Default: --oautofps
-+    Default: ""
-     FPS settings (or any other settings really) for libvpx encoding. Set it to --ofps=24000/1001 for example. 
- 
--Warning: Some of these options aren’t very robust and setting them to bogus values will break the script. 
-\ No newline at end of file
-+Warning: Some of these options aren’t very robust and setting them to bogus values will break the script. 
-diff --git a/convert_script.lua b/convert_script.lua
-index 17d3100..90f88ec 100644
---- a/convert_script.lua
-+++ b/convert_script.lua
-@@ -3,6 +3,12 @@ local msg = require 'mp.msg'
- local opt = require 'mp.options'
- local utils = require 'mp.utils'
- 
-+-- executables
-+local mkvpropedit_exe = "mkvpropedit"
-+local mkvmerge_exe = "mkvmerge"
-+local yad_exe = "yad"
-+local notify_send_exe = "notify-send"
-+
- -- default options, convert_script.conf is read
- local options = {
-     bitrate_multiplier = 0.975,			-- to make sure the file won’t go over the target file size, set it to 1 if you don’t care
-@@ -14,7 +20,7 @@ local options = {
-     libvpx_options = "--ovcopts-add=cpu-used=0,auto-alt-ref=1,lag-in-frames=25,quality=good",
-     libvpx_vp9_options = "",
-     legacy_yad = false,				-- if you don’t want to upgrade to at least yad 0.18
--    libvpx_fps = "--oautofps",			-- --ofps=24000/1001 for example
-+    libvpx_fps = "",			-- --ofps=24000/1001 for example
-     audio_bitrate = 112,			-- mpv default, in kbps
- }
- 
-@@ -247,12 +253,12 @@ function encode(enc)
-     if string.len(vf) > 0 then
-         vf = vf .. ","
-     end
--    local sub_file_table = mp.get_property_native("options/sub-file")
-+    local sub_file_table = mp.get_property_native("options/sub-files")
-     local sub_file = ""
-     for index, param in pairs(sub_file_table) do
-         sub_file = sub_file .. " --sub-file='" .. string.gsub(tostring(param), "'", "'\\''") .. "'"
-     end
--    local audio_file_table = mp.get_property_native("options/audio-file")
-+    local audio_file_table = mp.get_property_native("options/audio-files")
-     local audio_file = ""
-     for index, param in pairs(audio_file_table) do
-         audio_file = audio_file .. " --audio-file='" .. string.gsub(tostring(param), "'", "'\\''") .. "'"
-@@ -354,9 +360,9 @@ function encode(enc)
-     if ovc == "gif" then
-         full_command = full_command .. ' --vf-add=lavfi=graph=\\"framestep=' .. framestep .. '\\" && convert ' 
-         .. tmpfolder .. '/*.png -set delay ' .. delay .. ' -loop 0 -fuzz ' .. fuzz .. '% ' .. dither .. ' -layers optimize '
--        .. full_output_path .. ' && rm -rf ' .. tmpfolder .. ' && notify-send "Gif done") & disown'
-+        .. full_output_path .. ' && rm -rf ' .. tmpfolder .. ' && ' .. notify_send_exe .. ' "Gif done") & disown'
-     else
--        full_command = full_command .. ' && notify-send "Encoding done"; mkvpropedit '
-+        full_command = full_command .. ' && ' .. notify_send_exe .. ' "Encoding done"; ' .. mkvpropedit_exe .. ' '
-         .. full_output_path .. ' -s title="' .. metadata_title .. '") & disown'
-     end
-     
-@@ -409,7 +415,7 @@ function encode_copy(enc)
-     sep = ",+"
-     
-     if enc then
--        local command = "mkvmerge '" .. video .. "' " .. mkvmerge_parts .. " -o " .. full_output_path
-+        local command = mkvmerge_exe .. " '" .. video .. "' " .. mkvmerge_parts .. " -o " .. full_output_path
-         msg.info(command)
-         os.execute(command)
-         clear()
-@@ -508,7 +514,7 @@ function call_gui ()
-     end
-     
-     
--    local yad_command = [[LC_NUMERIC=C yad --title="Convert Script" --center --form --fixed --always-print-result \
-+    local yad_command = [[LC_NUMERIC=C ]] .. yad_exe .. [[ --title="Convert Script" --center --form --fixed --always-print-result \
-     --name "convert script" --class "Convert Script" --field="Resize to height:NUM" "]] .. scale_sav		--yad_table 1
-     .. [[" --field="Resize to width instead:CHK" ]] .. resize_to_width_instead .. " "				--yad_table 2
-     if options.legacy_yad then
-@@ -524,7 +530,7 @@ function call_gui ()
-         yad_command = yad_command
-         .. [[--field="2pass:CHK" "false" ]]									--yad_table 5
-         .. [[--field="Encode options::CBE" '! --ovcopts=b=2000,cpu-used=0,auto-alt-ref=1,lag-in-frames=25,quality=good,threads=4' ]]	--yad_table 6
--        .. [[--field="Output format::CBE" ' --ovc=libx264! --oautofps --of=webm --ovc=libvpx' ]]		
-+        .. [[--field="Output format::CBE" ' --ovc=libx264! --of=webm --ovc=libvpx' ]]
-         .. [[--field="Simple:FBTN" 'bash -c "echo \"simple\" && kill -s SIGUSR1 \"$YAD_PID\""' ]]
-         advanced = true
-     else
-@@ -734,4 +740,4 @@ mp.set_key_bindings({
- 
- mp.add_key_binding("alt+w", "convert_script", convert_script_hotkey_call)
- 
--mp.register_event("tick", tick)
-\ No newline at end of file
-+mp.register_event("tick", tick)
diff --git a/pkgs/applications/video/mpv/scripts/cutter.nix b/pkgs/applications/video/mpv/scripts/cutter.nix
deleted file mode 100644
index 1cc12415f834..000000000000
--- a/pkgs/applications/video/mpv/scripts/cutter.nix
+++ /dev/null
@@ -1,48 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  makeWrapper,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "video-cutter";
-  version = "0-unstable-2023-11-10";
-
-  src = fetchFromGitHub {
-    owner = "rushmj";
-    repo = "mpv-video-cutter";
-    rev = "01a0396c075d5f8bbd1de5b571e6231f8899ab65";
-    sha256 = "sha256-veoRFzUCRH8TrvR7x+WWoycpDyxqrJZ/bnp61dVc0pE=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  nativeBuildInputs = [ makeWrapper ];
-
-  postPatch = ''
-    substituteInPlace cutter.lua \
-      --replace-fail '~/.config/mpv/scripts/c_concat.sh' '${placeholder "out"}/share/mpv/scripts/c_concat.sh'
-
-    # needs to be ran separately so that we can replace everything, and not every single mention explicitly
-    # original script places them in the scripts folder, just spawning unnecessary errors
-    # i know that hardcoding .config and especially the .mpv directory isn't best practice, but I didn't want to deviate too much from upstream
-    substituteInPlace cutter.lua \
-      --replace-fail '~/.config/mpv/scripts' "''${XDG_CONFIG_HOME:-~/.config}/mpv/cutter"
-  '';
-
-  passthru.scriptName = "cutter.lua";
-  extraScriptsToCopy = [ "c_concat.sh" ];
-
-  postInstall = ''
-    wrapProgram $out/share/mpv/scripts/c_concat.sh \
-      --run "mkdir -p ~/.config/mpv/cutter/"
-  '';
-
-  meta = {
-    description = "Cut videos and concat them automatically";
-    homepage = "https://github.com/rushmj/mpv-video-cutter";
-    license = lib.licenses.mit;
-    maintainers = [ ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/dynamic-crop.nix b/pkgs/applications/video/mpv/scripts/dynamic-crop.nix
deleted file mode 100644
index 8f33f5db9066..000000000000
--- a/pkgs/applications/video/mpv/scripts/dynamic-crop.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-}:
-buildLua {
-  pname = "dynamic-crop";
-
-  version = "0-unstable-2024-09-14";
-  src = fetchFromGitHub {
-    owner = "Ashyni";
-    repo = "mpv-scripts";
-    rev = "d3f5685f5209ae548f8398b21d4dcbbea766d076";
-    hash = "sha256-9v8ZsBj9F5Odhfo/iWGA3Ak/+gFrbe0FldrTyCKF6tk=";
-  };
-  passthru.scriptName = "dynamic-crop.lua";
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = ''Script to "cropping" dynamically, hard-coded black bars detected with lavfi-cropdetect filter for Ultra Wide Screen or any screen (Smartphone/Tablet)'';
-    homepage = "https://github.com/Ashyni/mpv-scripts";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.iynaix ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/easycrop.nix b/pkgs/applications/video/mpv/scripts/easycrop.nix
deleted file mode 100644
index 1ed3d648cb2d..000000000000
--- a/pkgs/applications/video/mpv/scripts/easycrop.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "easycrop";
-  version = "0-unstable-2018-01-24";
-
-  src = fetchFromGitHub {
-    owner = "aidanholm";
-    repo = "mpv-easycrop";
-    rev = "b8a67bb9039e19dec54d92ea57076c0c98e981aa";
-    hash = "sha256-VRQP8j/Z/OvVqrEpvWcLmJFotxbTRynHoqvfIQIQmqY=";
-  };
-
-  scriptPath = "easycrop.lua";
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Manually crop videos during playback in mpv";
-    longDescription = ''
-      A simple mpv script for manually cropping videos with ease.
-
-      - Works during video playback
-      - No need to re-encode or modify video files
-
-      Press "c" to begin cropping. Click at one corner of the desired
-      cropping rectangle, and click a second time at the opposite
-      corner; the video will be cropped immediately. Pressing "c" again
-      will undo the current crop.
-
-      If you wish to use a key other than "c" to crop, the keybind
-      `easy_crop` can be changed.
-    '';
-    homepage = "https://github.com/aidanholm/mpv-easycrop";
-    license = lib.licenses.gpl3;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ RossSmyth ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/eisa01.nix b/pkgs/applications/video/mpv/scripts/eisa01.nix
deleted file mode 100644
index 47721d5bf6c0..000000000000
--- a/pkgs/applications/video/mpv/scripts/eisa01.nix
+++ /dev/null
@@ -1,89 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-  xclip,
-}:
-
-let
-  mkScript =
-    pname: args:
-    let
-      self = {
-        inherit pname;
-        version = "25-09-2023-unstable-2025-06-21";
-
-        src = fetchFromGitHub {
-          owner = "Eisa01";
-          repo = "mpv-scripts";
-          rev = "b9e63743a858766c9cc7a801d77313b0cecdb049";
-          hash = "sha256-ohUZH6m+5Sk3VKi9qqEgwhgn2DMOFIvvC41pMkV6oPw=";
-          # avoid downloading screenshots and videos
-          sparseCheckout = [
-            "scripts/"
-            "script-opts/"
-          ];
-        };
-        passthru.updateScript = unstableGitUpdater { };
-
-        meta = {
-          homepage = "https://github.com/Eisa01/mpv-scripts";
-          license = lib.licenses.bsd2;
-        };
-
-        # Sadly needed to make `common-updaters` work here
-        pos = builtins.unsafeGetAttrPos "version" self;
-      };
-    in
-    buildLua (lib.attrsets.recursiveUpdate self args);
-in
-lib.recurseIntoAttrs (
-  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
-
-    # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
-    smart-copy-paste-2 = {
-      scriptPath = "scripts/SmartCopyPaste_II.lua";
-      prePatch = ''
-        substituteInPlace $scriptPath --replace-fail 'xclip' "${lib.getExe xclip}"
-      '';
-
-      meta = {
-        description = "Smart copy paste with logging and clipboard support";
-        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-      };
-    };
-
-    simplebookmark = {
-      scriptPath = "scripts/SimpleBookmark.lua";
-      meta = {
-        description = "Simple bookmarks script based on assigning keys";
-        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-      };
-    };
-
-    simplehistory = {
-      scriptPath = "scripts/SimpleHistory.lua";
-      meta = {
-        description = "Store videos in a history file, continue watching your last played or resume previously played videos, manage and play from your history, and more";
-        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-      };
-    };
-
-    smartskip = {
-      scriptPath = "scripts/SmartSkip.lua";
-      meta = {
-        description = "Automatically or manually skip opening, intro, outro, and preview";
-        maintainers = with lib.maintainers; [ iynaix ];
-      };
-    };
-
-    undoredo = {
-      scriptPath = "scripts/UndoRedo.lua";
-      meta = {
-        description = "Undo / redo any accidental time jumps";
-        maintainers = with lib.maintainers; [ iynaix ];
-      };
-    };
-  }
-)
diff --git a/pkgs/applications/video/mpv/scripts/evafast.nix b/pkgs/applications/video/mpv/scripts/evafast.nix
deleted file mode 100644
index 0663edf0bd71..000000000000
--- a/pkgs/applications/video/mpv/scripts/evafast.nix
+++ /dev/null
@@ -1,28 +0,0 @@
-{
-  fetchFromGitHub,
-  buildLua,
-  lib,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "evafast";
-  version = "0-unstable-2024-02-09";
-
-  src = fetchFromGitHub {
-    owner = "po5";
-    repo = "evafast";
-    rev = "92af3e2e1c756ce83f9d0129c780caeef1131a0b";
-    hash = "sha256-BGWD2XwVu8zOSiDJ+9oWi8aPN2Wkw0Y0gF58X4f+tdI=";
-  };
-
-  # Drop the `branch` parameter once upstream merges `rewrite` back into `master`
-  passthru.updateScript = unstableGitUpdater { branch = "rewrite"; };
-
-  meta = {
-    description = "Seeking and hybrid fastforwarding like VHS";
-    homepage = "https://github.com/po5/evafast";
-    license = lib.licenses.unfree; # no license; see https://github.com/po5/evafast/issues/15
-    maintainers = with lib.maintainers; [ purrpurrn ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/inhibit-gnome.nix b/pkgs/applications/video/mpv/scripts/inhibit-gnome.nix
deleted file mode 100644
index 984e0e79ca5b..000000000000
--- a/pkgs/applications/video/mpv/scripts/inhibit-gnome.nix
+++ /dev/null
@@ -1,43 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  pkg-config,
-  dbus,
-  mpv-unwrapped,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mpv-inhibit-gnome";
-  version = "0.1.3";
-
-  src = fetchFromGitHub {
-    owner = "Guldoman";
-    repo = "mpv_inhibit_gnome";
-    rev = "v${version}";
-    hash = "sha256-LSGg5gAQE2JpepBqhz6D6d3NlqYaU4bjvYf1F+oLphQ=";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    dbus
-    mpv-unwrapped
-  ];
-
-  passthru.scriptName = "mpv_inhibit_gnome.so";
-
-  installPhase = ''
-    install -D ./lib/mpv_inhibit_gnome.so $out/share/mpv/scripts/mpv_inhibit_gnome.so
-  '';
-
-  meta = {
-    description = "This mpv plugin prevents screen blanking in GNOME";
-    homepage = "https://github.com/Guldoman/mpv_inhibit_gnome";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ myaats ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/manga-reader.nix b/pkgs/applications/video/mpv/scripts/manga-reader.nix
deleted file mode 100644
index 20331bd190c7..000000000000
--- a/pkgs/applications/video/mpv/scripts/manga-reader.nix
+++ /dev/null
@@ -1,29 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-}:
-
-buildLua {
-  pname = "manga-reader";
-
-  version = "0-unstable-2025-07-15";
-  src = fetchFromGitHub {
-    owner = "Dudemanguy";
-    repo = "mpv-manga-reader";
-    rev = "bb4ec1208feb440ce430f0963373ab2db5b7d743";
-    hash = "sha256-Zz2rPnnQHz2BqCM3jEJD/FuFLKtiNGWvAZpiH7jyLmo=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Manga reading script for mpv";
-    longDescription = ''
-      mpv-manga-reader is a script aimed at making mpv a usable manga reader.
-    '';
-    homepage = "https://github.com/Dudemanguy/mpv-manga-reader";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ idlip ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/memo.nix b/pkgs/applications/video/mpv/scripts/memo.nix
deleted file mode 100644
index 5bbf3e1bf7e7..000000000000
--- a/pkgs/applications/video/mpv/scripts/memo.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  fetchFromGitHub,
-  buildLua,
-  lib,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "memo";
-  version = "0-unstable-2024-09-03";
-
-  src = fetchFromGitHub {
-    owner = "po5";
-    repo = "memo";
-    rev = "e0624611438b2e19ef4b7e24f53461c9d0304b07";
-    hash = "sha256-6+fI3TdBDfKcozxLcsykavgi17ywqRRhyiMK7PgAzGs=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Recent files menu for mpv";
-    homepage = "https://github.com/po5/memo";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ purrpurrn ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix b/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix
deleted file mode 100644
index 91c05d7012ae..000000000000
--- a/pkgs/applications/video/mpv/scripts/modernx-zydezu.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  makeFontsConf,
-  nix-update-script,
-}:
-buildLua (finalAttrs: {
-  pname = "modernx-zydezu";
-  version = "0.4.4";
-
-  scriptPath = "modernx.lua";
-  src = fetchFromGitHub {
-    owner = "zydezu";
-    repo = "ModernX";
-    rev = finalAttrs.version;
-    hash = "sha256-s+TEHh4Oy6aWcmo4uc/vfVSVmBEA6fbKDqytsTrgqgQ=";
-  };
-
-  postInstall = ''
-    mkdir -p $out/share/fonts
-    cp -r *.ttf $out/share/fonts
-  '';
-  passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Modern OSC UI replacement for MPV that retains the functionality of the default OSC";
-    changelog = "https://github.com/zydezu/ModernX/releases/tag/${finalAttrs.version}";
-    homepage = "https://github.com/zydezu/ModernX";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [
-      luftmensch-luftmensch
-      Guanran928
-    ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/modernx.nix b/pkgs/applications/video/mpv/scripts/modernx.nix
deleted file mode 100644
index a5ae4e7b3c6f..000000000000
--- a/pkgs/applications/video/mpv/scripts/modernx.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  makeFontsConf,
-  nix-update-script,
-}:
-buildLua (finalAttrs: {
-  pname = "modernx";
-  version = "0.6.1";
-
-  scriptPath = "modernx.lua";
-  src = fetchFromGitHub {
-    owner = "cyl0";
-    repo = "ModernX";
-    rev = finalAttrs.version;
-    hash = "sha256-q7DwyfmOIM7K1L7vvCpq1EM0RVpt9E/drhAa9rLYb1k=";
-  };
-
-  postInstall = ''
-    mkdir -p $out/share/fonts
-    cp -r *.ttf $out/share/fonts
-  '';
-  passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Modern OSC UI replacement for MPV that retains the functionality of the default OSC";
-    homepage = "https://github.com/cyl0/ModernX";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ Guanran928 ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/modernz.nix b/pkgs/applications/video/mpv/scripts/modernz.nix
deleted file mode 100644
index 357736724488..000000000000
--- a/pkgs/applications/video/mpv/scripts/modernz.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  makeFontsConf,
-  nix-update-script,
-}:
-buildLua (finalAttrs: {
-  pname = "modernz";
-  version = "0.2.8";
-
-  scriptPath = "modernz.lua";
-  src = fetchFromGitHub {
-    owner = "Samillion";
-    repo = "ModernZ";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-pQttcfCaw9K8BD/T2CZdRAb9QEFobyeUj/KmNStgzEg=";
-  };
-
-  postInstall = ''
-    install -Dt $out/share/fonts *.ttf
-  '';
-
-  passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Sleek and modern OSC for mpv designed to enhance functionality by adding more features, all while preserving the core standards of mpv's OSC";
-    homepage = "https://github.com/Samillion/ModernZ";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ Guanran928 ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/mpris.nix b/pkgs/applications/video/mpv/scripts/mpris.nix
deleted file mode 100644
index 7d488c7e66fd..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpris.nix
+++ /dev/null
@@ -1,51 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  gitUpdater,
-  pkg-config,
-  glib,
-  mpv-unwrapped,
-  ffmpeg,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "mpv-mpris";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "hoyon";
-    repo = "mpv-mpris";
-    rev = version;
-    hash = "sha256-vZIO6ILatIWa9nJYOp4AMKwvaZLahqYWRLMDOizyBI0=";
-  };
-  passthru.updateScript = gitUpdater { };
-
-  nativeBuildInputs = [ pkg-config ];
-
-  buildInputs = [
-    glib
-    mpv-unwrapped
-    ffmpeg
-  ];
-
-  postPatch = ''
-    substituteInPlace Makefile --replace-fail 'PKG_CONFIG =' 'PKG_CONFIG ?='
-  '';
-
-  installFlags = [ "SCRIPTS_DIR=${placeholder "out"}/share/mpv/scripts" ];
-
-  # Otherwise, the shared object isn't `strip`ped. See:
-  # https://discourse.nixos.org/t/debug-why-a-derivation-has-a-reference-to-gcc/7009
-  stripDebugList = [ "share/mpv/scripts" ];
-  passthru.scriptName = "mpris.so";
-
-  meta = {
-    description = "MPRIS plugin for mpv";
-    homepage = "https://github.com/hoyon/mpv-mpris";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.linux;
-    maintainers = with lib.maintainers; [ ajs124 ];
-    changelog = "https://github.com/hoyon/mpv-mpris/releases/tag/${version}";
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpv-cheatsheet.nix b/pkgs/applications/video/mpv/scripts/mpv-cheatsheet.nix
deleted file mode 100644
index 6c148bb84f11..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-cheatsheet.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  nodePackages,
-  stdenvNoCC,
-}:
-stdenvNoCC.mkDerivation (finalAttrs: {
-  pname = "mpv-cheatsheet";
-  version = "0.30.0.2";
-
-  src = fetchFromGitHub {
-    owner = "ento";
-    repo = "mpv-cheatsheet";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-MWK0CYto3zgn3fivmL43tvgZn6XrjPxKLp0lgTFdplM=";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  nativeBuildInputs = [ nodePackages.browserify ];
-
-  buildPhase = ''
-    runHook preBuild
-
-    make dist/${finalAttrs.passthru.scriptName}
-
-    runHook postBuild
-  '';
-
-  installPhase = ''
-    runHook preInstall
-
-    install -D dist/${finalAttrs.passthru.scriptName} $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}
-
-    runHook postInstall
-  '';
-
-  passthru.scriptName = "cheatsheet.js";
-
-  meta = {
-    description = "mpv script for looking up keyboard shortcuts";
-    homepage = "https://github.com/ento/mpv-cheatsheet";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ ambroisie ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/mpv-discord.nix b/pkgs/applications/video/mpv/scripts/mpv-discord.nix
deleted file mode 100644
index 58d4940f548b..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-discord.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  fetchFromGitHub,
-  buildGoModule,
-  buildLua,
-  lib,
-}:
-let
-  version = "1.6.1";
-
-  src = fetchFromGitHub {
-    owner = "tnychn";
-    repo = "mpv-discord";
-    rev = "v${version}";
-    hash = "sha256-P1UaXGboOiqrXapfLzJI6IT3esNtflkQkcNXt4Umukc=";
-  };
-
-  core = buildGoModule {
-    name = "mpv-discord-core";
-    inherit version;
-
-    src = "${src}/mpv-discord";
-
-    vendorHash = "sha256-xe1jyWFQUD+Z4qBAVQ0SBY0gdxmi5XG9t29n3f/WKDs=";
-  };
-in
-buildLua {
-  pname = "mpv-discord";
-  inherit version src;
-
-  scriptPath = "scripts/discord.lua";
-
-  postInstall = ''
-    substituteInPlace $out/share/mpv/scripts/discord.lua \
-      --replace-fail 'binary_path = ""' 'binary_path = "${core}/bin/mpv-discord"'
-  '';
-
-  meta = {
-    description = "Cross-platform Discord Rich Presence integration for mpv with no external dependencies";
-    homepage = "https://github.com/tnychn/mpv-discord";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ bddvlpr ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix b/pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix
deleted file mode 100644
index d62f03b83267..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-gallery-view.nix
+++ /dev/null
@@ -1,77 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-  extraThumbgens ? 0,
-}:
-let
-  zeroPad =
-    num: width:
-    let
-      len = builtins.stringLength (toString num);
-      padLen = lib.max 0 (width - len);
-      padding = lib.concatStrings (builtins.genList (_: "0") padLen);
-    in
-    "${padding}${toString num}";
-  width = builtins.stringLength (toString extraThumbgens);
-  extraThumbgenScripts = builtins.genList (
-    i: "gallery-thumbgen.${zeroPad (i + 1) width}.lua"
-  ) extraThumbgens;
-in
-buildLua (finalAttrs: {
-  pname = "mpv-gallery-view";
-  version = "0-unstable-2024-09-27";
-
-  src = fetchFromGitHub {
-    owner = "occivink";
-    repo = "mpv-gallery-view";
-    rev = "4a8e664d52679fff3f05f29aa7a54b86150704bc";
-    hash = "sha256-u4PQtTKdE357G1X+Ag0Dexd/jhmZVsAXxdUgEp8bMPw=";
-  };
-
-  postPatch = ''
-    substituteInPlace \
-      scripts/contact-sheet.lua \
-      scripts/playlist-view.lua \
-      --replace-fail "~~/script-modules/?.lua;" "$out/share/mpv/script-modules/?.lua;"
-  '';
-
-  dontFixup = true;
-
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 -t $out/share/mpv/scripts scripts/*.lua
-    install -Dm444 -t $out/share/mpv/script-modules script-modules/*.lua
-
-    for thumbgen in ${lib.escapeShellArgs extraThumbgenScripts}; do
-      ln -s $out/share/mpv/scripts/gallery-thumbgen.lua $out/share/mpv/scripts/"$thumbgen"
-    done
-
-    runHook postInstall
-  '';
-
-  scriptPath = "playlist-view.lua";
-  extraScripts = [
-    "contact-sheet.lua"
-    "gallery-thumbgen.lua"
-  ]
-  ++ extraThumbgenScripts;
-
-  passthru = {
-    updateScript = unstableGitUpdater { };
-    extraWrapperArgs = map (script: [
-      "--add-flags"
-      "--script=${finalAttrs.finalPackage}/share/mpv/scripts/${script}"
-    ]) finalAttrs.extraScripts;
-  };
-
-  meta = {
-    description = "Gallery-view scripts for mpv";
-    homepage = "https://github.com/occivink/mpv-gallery-view";
-    platforms = lib.platforms.all;
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ musjj ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix b/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
deleted file mode 100644
index a0a3dc97e7cd..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-image-viewer.nix
+++ /dev/null
@@ -1,58 +0,0 @@
-{
-  buildLua,
-  fetchFromGitHub,
-  lib,
-  unstableGitUpdater,
-}:
-let
-  mkScript =
-    pname: args:
-    let
-      self = {
-        inherit pname;
-        version = "0-unstable-2024-11-23";
-        src = fetchFromGitHub {
-          owner = "occivink";
-          repo = "mpv-image-viewer";
-          rev = "128b498e3e57a14deea5ca9bbf662f8c1ca79e8d";
-          hash = "sha256-VwIL1529CW9MLK4N9jHHddSSZD5RsJ5bWGWqGJ751C0=";
-        };
-
-        sourceRoot = "${self.src.name}/scripts";
-
-        passthru = {
-          updateScript = unstableGitUpdater { };
-        };
-
-        meta = {
-          description = "Configuration, scripts and tips for using mpv as an image viewer";
-          longDescription = ''
-            ${pname} is a component of mpv-image-viewer.
-
-            mpv-image-viewer aggregates configurations, scripts and tips for using
-            mpv as an image viewer. The affectionate nickname mvi is given to mpv in
-            such case.
-
-            Each mpv-image-viewer script can be used on its own without depending on
-            any of the others. Refer to the README and script-opts/ directory for
-            additional configuration tips or examples.
-          '';
-          homepage = "https://github.com/occivink/mpv-image-viewer";
-          license = lib.licenses.unlicense;
-          maintainers = with lib.maintainers; [ colinsane ];
-        };
-      };
-    in
-    buildLua (lib.attrsets.recursiveUpdate self args);
-in
-lib.recurseIntoAttrs (
-  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
-    detect-image.meta.description = "Allows you to run specific commands when images are being displayed. Does not do anything by default, needs to be configured through detect_image.conf";
-    equalizer = { };
-    freeze-window.meta.description = "By default, mpv automatically resizes the window when the current file changes to fit its size. This script freezes the window so that this does not happen. There is no configuration";
-    image-positioning.meta.description = "Adds several high-level commands to zoom and pan";
-    minimap.meta.description = "Adds a minimap that displays the position of the image relative to the view";
-    ruler.meta.description = "Adds a ruler command that lets you measure positions, distances and angles in the image. Can be configured through ruler.conf";
-    status-line.meta.description = "Adds a status line that can show different properties in the corner of the window. By default it shows filename [positon/total] in the bottom left";
-  }
-)
diff --git a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix b/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
deleted file mode 100644
index 024932cc0434..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-notify-send.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  libnotify,
-}:
-
-buildLua {
-  pname = "mpv-notify-send";
-  version = "0-unstable-2024-07-11";
-
-  src = fetchFromGitHub {
-    owner = "Parranoh";
-    repo = "mpv-notify-send";
-    rev = "d98d9fe566b222c5b909e3905e9e201eaec34959";
-    hash = "sha256-H8WIKfQnle27eiwnz2sxC8D1EwQplY4N7Qg5+c1e/uU=";
-  };
-
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ libnotify ])
-  ];
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Lua script for mpv to send notifications with notify-send";
-    homepage = "https://github.com/Parranoh/mpv-notify-send";
-    license = lib.licenses.wtfpl;
-    maintainers = with lib.maintainers; [ r3n3gad3p3arl ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpv-osc-modern.nix b/pkgs/applications/video/mpv/scripts/mpv-osc-modern.nix
deleted file mode 100644
index 89231e405a1f..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-osc-modern.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  makeFontsConf,
-  nix-update-script,
-}:
-buildLua (finalAttrs: {
-  pname = "mpv-osc-modern";
-  version = "1.1.1";
-
-  scriptPath = "modern.lua";
-  src = fetchFromGitHub {
-    owner = "maoiscat";
-    repo = "mpv-osc-modern";
-    rev = "v${finalAttrs.version}";
-    hash = "sha256-RMUy8UpSRSCEPAbnGLpJ2NjDsDdkjq8cNsdGwsQ5ANU=";
-  };
-
-  postInstall = ''
-    mkdir -p $out/share/fonts
-    cp -r *.ttf $out/share/fonts
-  '';
-  passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
-  ];
-
-  passthru.updateScript = nix-update-script { };
-
-  meta = {
-    description = "Another MPV OSC Script";
-    homepage = "https://github.com/maoiscat/mpv-osc-modern";
-    license = lib.licenses.lgpl21Plus;
-    maintainers = with lib.maintainers; [ Guanran928 ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix b/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
deleted file mode 100644
index fe8908ba09d3..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-osc-tethys.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-}:
-buildLua (finalAttrs: {
-  pname = "mpv-osc-tethys";
-  version = "0-unstable-2024-08-19";
-
-  scriptPath = "osc_tethys.lua";
-  extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
-  extraScriptsToLoad = [ "mpv_thumbnail_script_server.lua" ];
-
-  src = fetchFromGitHub {
-    owner = "Zren";
-    repo = "mpv-osc-tethys";
-    rev = "c4167f88a0e9944738419e90a71f1f80fba39ccb";
-    hash = "sha256-eAY+ZUuOxPJiNCuL7lqMBU4iURCMz12LQdfaYj4WFQc=";
-  };
-
-  meta = {
-    description = "OSC UI replacement for MPV with icons from the bomi video player";
-    homepage = "https://github.com/Zren/mpv-osc-tethys";
-    license = lib.licenses.unfree; # no license specified
-    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix b/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
deleted file mode 100644
index 6c333dc56c08..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-playlistmanager.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  yt-dlp,
-}:
-
-buildLua {
-  pname = "mpv-playlistmanager";
-  version = "0-unstable-2025-12-17";
-
-  src = fetchFromGitHub {
-    owner = "jonniek";
-    repo = "mpv-playlistmanager";
-    rev = "75caa611c9dab164e74a04a62abfbf508e51d71e";
-    hash = "sha256-wSyxcR+qIWozbDjrZT+B6SgFaigSWofExdsZ2fF7/uY=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  postPatch = ''
-    substituteInPlace playlistmanager.lua \
-      --replace-fail 'youtube_dl_executable = "yt-dlp",' \
-      'youtube_dl_executable = "${lib.getExe yt-dlp}"',
-  '';
-
-  meta = {
-    description = "Mpv lua script to create and manage playlists";
-    homepage = "https://github.com/jonniek/mpv-playlistmanager";
-    license = lib.licenses.unlicense;
-    maintainers = with lib.maintainers; [ lunik1 ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpv-slicing.nix b/pkgs/applications/video/mpv/scripts/mpv-slicing.nix
deleted file mode 100644
index c46388f7ebea..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-slicing.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  ffmpeg,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "mpv-slicing";
-  version = "0-unstable-2017-11-25";
-
-  src = fetchFromGitHub {
-    owner = "Kagami";
-    repo = "mpv_slicing";
-    rev = "d09c11227704c8d5bdaa2c799ef64dce881c63a7";
-    hash = "sha256-MKoM0f74/XoctiHQVOB3LzFWtJXpsREfQh5icaebCJo=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  postPatch = ''
-    substituteInPlace slicing.lua \
-        --replace-fail ffmpeg ${lib.getExe ffmpeg}
-  '';
-
-  passthru.scriptName = "slicing.lua";
-
-  meta = {
-    description = "Lua script to cut fragments of the video in uncompressed RGB format";
-    homepage = "https://github.com/Kagami/mpv_slicing";
-    license = lib.licenses.cc0;
-    maintainers = with lib.maintainers; [ tomasajt ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix b/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix
deleted file mode 100644
index 2e73d31c2bc0..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-subtitle-lines.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  fetchFromGitHub,
-  buildLua,
-  lib,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "mpv-subtitle-lines";
-  version = "0-unstable-2024-05-19";
-
-  src = fetchFromGitHub {
-    owner = "christoph-heinrich";
-    repo = "mpv-subtitle-lines";
-    rev = "f0a85c7ba3370b490c46a77dcb2e212c0b149a50";
-    hash = "sha256-m9LHIz/hAOEq0DzHY3Jd1LM1cfxZng6Iaqrug1PfnAE=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "List and search subtitle lines of the selected subtitle track";
-    homepage = "https://github.com/christoph-heinrich/mpv-subtitle-lines";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ purrpurrn ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpv-webm.nix b/pkgs/applications/video/mpv/scripts/mpv-webm.nix
deleted file mode 100644
index 8913b7621792..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpv-webm.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  luaPackages,
-  unstableGitUpdater,
-}:
-
-buildLua {
-  pname = "mpv-webm";
-  version = "0-unstable-2025-07-14";
-
-  src = fetchFromGitHub {
-    owner = "ekisu";
-    repo = "mpv-webm";
-    rev = "e15234567d2064791319df1e6193fcb433602d08";
-    hash = "sha256-C1N+fY5Xv6Y6tG3mTdymSlLlLYaA7XUvM0PZtkBTS4k=";
-  };
-  passthru.updateScript = unstableGitUpdater {
-    # only "latest" tag pointing at HEAD
-    hardcodeZeroVersion = true;
-  };
-
-  dontBuild = false;
-  nativeBuildInputs = [ luaPackages.moonscript ];
-  scriptPath = "build/webm.lua";
-
-  meta = {
-    description = "Simple WebM maker for mpv, with no external dependencies";
-    homepage = "https://github.com/ekisu/mpv-webm";
-    license = lib.licenses.mit;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ pbsds ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/mpvacious.nix b/pkgs/applications/video/mpv/scripts/mpvacious.nix
deleted file mode 100644
index a515da1d6fb4..000000000000
--- a/pkgs/applications/video/mpv/scripts/mpvacious.nix
+++ /dev/null
@@ -1,46 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  gitUpdater,
-  curl,
-  wl-clipboard,
-  xclip,
-}:
-
-buildLua rec {
-  pname = "mpvacious";
-  version = "0.41";
-
-  src = fetchFromGitHub {
-    owner = "Ajatt-Tools";
-    repo = "mpvacious";
-    rev = "v${version}";
-    sha256 = "sha256-bOW9hKDZ+S+/MJmZHN6N5rcZ9h6/s0bSPagYV7Zc2Yo=";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  postPatch = ''
-    substituteInPlace utils/forvo.lua \
-      --replace-fail "'curl" "'${lib.getExe curl}"
-    substituteInPlace platform/nix.lua \
-      --replace-fail "'curl" "'${lib.getExe curl}" \
-      --replace-fail "'wl-copy" "'${lib.getExe' wl-clipboard "wl-copy"}" \
-      --replace-fail "'xclip" "'${lib.getExe xclip}"
-  '';
-
-  installPhase = ''
-    runHook preInstall
-    make PREFIX=$out/share/mpv install
-    runHook postInstall
-  '';
-
-  passthru.scriptName = "mpvacious";
-
-  meta = {
-    description = "Adds mpv keybindings to create Anki cards from movies and TV shows";
-    homepage = "https://github.com/Ajatt-Tools/mpvacious";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ kmicklas ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/occivink.nix b/pkgs/applications/video/mpv/scripts/occivink.nix
deleted file mode 100644
index bcdc723728b2..000000000000
--- a/pkgs/applications/video/mpv/scripts/occivink.nix
+++ /dev/null
@@ -1,62 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-  ffmpeg,
-}:
-
-let
-  camelToKebab =
-    let
-      inherit (lib.strings) match stringAsChars toLower;
-      isUpper = match "[A-Z]";
-    in
-    stringAsChars (c: if isUpper c != null then "-${toLower c}" else c);
-
-  mkScript =
-    name: args:
-    let
-      self = rec {
-        pname = camelToKebab name;
-        version = "0-unstable-2025-11-01";
-        src = fetchFromGitHub {
-          owner = "occivink";
-          repo = "mpv-scripts";
-          rev = "01f3e99558915bb715b614d7f4b052230360eb21";
-          hash = "sha256-v3TGsCzSg+a1vrOgI5NbTVf8Bh/iMRRgwMy194sNq1Y=";
-        };
-        passthru.updateScript = unstableGitUpdater { };
-
-        scriptPath = "scripts/${pname}.lua";
-
-        meta = {
-          homepage = "https://github.com/occivink/mpv-scripts";
-          license = lib.licenses.unlicense;
-          maintainers = with lib.maintainers; [ nicoo ];
-        };
-
-        # Sadly needed to make `common-updaters` work here
-        pos = builtins.unsafeGetAttrPos "version" self;
-      };
-    in
-    buildLua (lib.attrsets.recursiveUpdate self args);
-in
-lib.recurseIntoAttrs (
-  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
-
-    # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
-    crop.meta.description = "Crop the current video in a visual manner";
-    seekTo.meta.description = "Mpv script for seeking to a specific position";
-    blacklistExtensions.meta.description = "Automatically remove playlist entries based on their extension";
-
-    encode = {
-      meta.description = "Make an extract of the video currently playing using ffmpeg";
-
-      postPatch = ''
-        substituteInPlace scripts/encode.lua \
-            --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
-      '';
-    };
-  }
-)
diff --git a/pkgs/applications/video/mpv/scripts/quack.nix b/pkgs/applications/video/mpv/scripts/quack.nix
deleted file mode 100644
index f3226cb744d6..000000000000
--- a/pkgs/applications/video/mpv/scripts/quack.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-}:
-
-buildLua {
-  pname = "mpv-quack";
-
-  version = "0-unstable-2020-05-27";
-  src = fetchFromGitHub {
-    owner = "CounterPillow";
-    repo = "mpv-quack";
-    rev = "1c87f36f9726d462dd112188c04be54d85692cf3";
-    hash = "sha256-dEnJbS8RJoAxpKINdoMHN4l7vpEdf7+C5JVWpK0VXMw=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Reduce audio volume after seeking";
-    longDescription = ''
-      quack is an mpv script to temporarily reduce the volume after a seek,
-      in order to avoid loud noises when scrubbing through a movie.
-
-      The volume is linearly increased back up to its original level.
-      Repeated seeks before the transition is done work as well.
-    '';
-    homepage = "https://github.com/CounterPillow/mpv-quack";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ nicoo ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/quality-menu.nix b/pkgs/applications/video/mpv/scripts/quality-menu.nix
deleted file mode 100644
index cc40f9802176..000000000000
--- a/pkgs/applications/video/mpv/scripts/quality-menu.nix
+++ /dev/null
@@ -1,30 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  gitUpdater,
-  oscSupport ? false,
-}:
-
-buildLua rec {
-  pname = "mpv-quality-menu";
-  version = "4.2.1";
-
-  src = fetchFromGitHub {
-    owner = "christoph-heinrich";
-    repo = "mpv-quality-menu";
-    rev = "v${version}";
-    hash = "sha256-W+6OYjh0S7nYrNC/P9sF7t6p1Rt/awOtO865cr6qtR0=";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  extraScriptsToCopy = lib.optional oscSupport "quality-menu-osc.lua";
-  extraScriptsToLoad = lib.optional oscSupport "quality-menu-osc.lua";
-
-  meta = {
-    description = "Userscript for MPV that allows you to change youtube video quality (ytdl-format) on the fly";
-    homepage = "https://github.com/christoph-heinrich/mpv-quality-menu";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ lunik1 ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/reload.nix b/pkgs/applications/video/mpv/scripts/reload.nix
deleted file mode 100644
index be5bee75ce22..000000000000
--- a/pkgs/applications/video/mpv/scripts/reload.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-}:
-
-buildLua {
-  pname = "mpv-reload";
-
-  version = "0-unstable-2024-03-22";
-  src = fetchFromGitHub {
-    owner = "4e6";
-    repo = "mpv-reload";
-    rev = "1a6a9383ba1774708fddbd976e7a9b72c3eec938";
-    hash = "sha256-BshxCjec/UNGyiC0/g1Rai2NvG2qOIHXDDEUYwwdij0=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Manual & automatic reloading of videos";
-    longDescription = ''
-      This script adds reloading of videos, automatically on timers (when stuck
-      buffering etc.) or manually on keybinds, to help with cases where a stream
-      is not loading further due to a network or remote issue.
-    '';
-    homepage = "https://github.com/4e6/mpv-reload";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ nicoo ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix b/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
deleted file mode 100644
index ff8fd13871e0..000000000000
--- a/pkgs/applications/video/mpv/scripts/simple-mpv-webui.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  gitUpdater,
-}:
-buildLua rec {
-  pname = "simple-mpv-ui";
-  version = "3.0.0";
-
-  src = fetchFromGitHub {
-    owner = "open-dynaMIX";
-    repo = "simple-mpv-webui";
-    rev = "v${version}";
-    hash = "sha256-I8lwpo3Hfpy3UnPMmHEJCdArVQnNL245NkxsYVmnMF0=";
-    sparseCheckout = [
-      "main.lua"
-      "webui-page"
-    ];
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  postInstall = ''
-    rm -f $out/share/mpv/scripts/webui/setup.cfg
-  '';
-
-  scriptPath = ".";
-  passthru.scriptName = "webui";
-
-  meta = {
-    description = "Web based user interface with controls for the mpv mediaplayer";
-    homepage = "https://github.com/open-dynaMIX/simple-mpv-webui";
-    maintainers = with lib.maintainers; [
-      cript0nauta
-      zopieux
-    ];
-    longDescription = ''
-      You can access the webui when accessing http://127.0.0.1:8080 or
-      http://[::1]:8080 in your webbrowser. By default it listens on
-      0.0.0.0:8080 and [::0]:8080
-    '';
-    license = lib.licenses.mit;
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/skipsilence.nix b/pkgs/applications/video/mpv/scripts/skipsilence.nix
deleted file mode 100644
index b872bd8ff478..000000000000
--- a/pkgs/applications/video/mpv/scripts/skipsilence.nix
+++ /dev/null
@@ -1,27 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-}:
-
-buildLua {
-  pname = "mpv-skipsilence";
-  version = "0-unstable-2025-09-06";
-
-  src = fetchFromGitHub {
-    owner = "ferreum";
-    repo = "mpv-skipsilence";
-    rev = "75e1334e513682f0ece6790c614c1fcbd82257cc";
-    hash = "sha256-XmrVZRJAQctIiuznw/fQzs+9+QKOyTnJI2JOEWBWnVA=";
-  };
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Increase playback speed during silence";
-    homepage = "https://github.com/ferreum/mpv-skipsilence";
-    license = lib.licenses.gpl2Only;
-    maintainers = with lib.maintainers; [ mksafavi ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix b/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
deleted file mode 100644
index 6bbc22cd4cd6..000000000000
--- a/pkgs/applications/video/mpv/scripts/sponsorblock-minimal.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitea,
-  unstableGitUpdater,
-  curl,
-  coreutils,
-}:
-
-buildLua {
-  pname = "mpv_sponsorblock_minimal";
-  version = "0-unstable-2025-12-21";
-  scriptPath = "sponsorblock_minimal.lua";
-
-  src = fetchFromGitea {
-    domain = "codeberg.org";
-    owner = "jouni";
-    repo = "mpv_sponsorblock_minimal";
-    rev = "8f4b186d6ea46e6fe0e5e94a53dda2f50dceb576";
-    hash = "sha256-21qucigVnEaniQh7BKwFG/PDkwV51q0kzqe0ipVH6qY=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  preInstall = ''
-    substituteInPlace sponsorblock_minimal.lua \
-      --replace-fail "curl" "${lib.getExe curl}" \
-      --replace-fail "sha256sum" "${lib.getExe' coreutils "sha256sum"}"
-  '';
-
-  meta = {
-    description = "Minimal script to skip sponsored segments of YouTube videos";
-    homepage = "https://codeberg.org/jouni/mpv_sponsorblock_minimal";
-    license = lib.licenses.gpl3Only;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ arthsmn ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/sponsorblock.nix b/pkgs/applications/video/mpv/scripts/sponsorblock.nix
deleted file mode 100644
index b65646c079a5..000000000000
--- a/pkgs/applications/video/mpv/scripts/sponsorblock.nix
+++ /dev/null
@@ -1,52 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  fetchpatch,
-  python3,
-  nix-update-script,
-}:
-
-# Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.sponsorblock ]; }`
-buildLua {
-  pname = "mpv_sponsorblock";
-  version = "0-unstable-2023-01-30";
-
-  src = fetchFromGitHub {
-    owner = "po5";
-    repo = "mpv_sponsorblock";
-    rev = "7785c1477103f2fafabfd65fdcf28ef26e6d7f0d";
-    sha256 = "sha256-iUXaTWWFEdxhxClu2NYbQcThlvYty3A2dEYGooeAVAQ=";
-  };
-
-  patches = [
-    # Use XDG_DATA_HOME and XDG_CACHE_HOME if defined for UID and DB
-    # Necessary to avoid sponsorblock to write in the nix store at runtime.
-    # https://github.com/po5/mpv_sponsorblock/pull/17
-    (fetchpatch {
-      url = "https://github.com/po5/mpv_sponsorblock/pull/17/commits/e65b360a7d03a3430b4829e457a6670b2f617b09.patch";
-      sha256 = "00wv0pvbz0dz2ibka66zhl2jk0pil4pyv6ipjfz37i81q6szyhs5";
-    })
-    (fetchpatch {
-      url = "https://github.com/po5/mpv_sponsorblock/pull/17/commits/3832304d959205e99120a14c0560ed3c37104b08.patch";
-      sha256 = "149ffvn714n2m3mqs8mgrbs24bcr74kqfkx7wyql36ndhm88xd2z";
-    })
-  ];
-
-  postPatch = ''
-    substituteInPlace sponsorblock.lua \
-      --replace-fail "python3" "${lib.getExe python3}" \
-      --replace-fail 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
-  '';
-
-  extraScriptsToCopy = [ "sponsorblock_shared" ];
-
-  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
-
-  meta = {
-    description = "Script for mpv to skip sponsored segments of YouTube videos";
-    homepage = "https://github.com/po5/mpv_sponsorblock";
-    license = lib.licenses.gpl3;
-    maintainers = with lib.maintainers; [ euxane ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/thumbfast.nix b/pkgs/applications/video/mpv/scripts/thumbfast.nix
deleted file mode 100644
index 5dd0fc8c673c..000000000000
--- a/pkgs/applications/video/mpv/scripts/thumbfast.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  unstableGitUpdater,
-  buildLua,
-  mpv-unwrapped,
-}:
-
-buildLua {
-  pname = "mpv-thumbfast";
-  version = "0-unstable-2025-02-04";
-
-  src = fetchFromGitHub {
-    owner = "po5";
-    repo = "thumbfast";
-    rev = "9deb0733c4e36938cf90e42ddfb7a19a8b2f4641";
-    hash = "sha256-avG1CRBrs0UM4HcFMUVAQyOtcIFkZ/H+PbjZJKU7o2A=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ mpv-unwrapped ])
-  ];
-
-  meta = {
-    description = "High-performance on-the-fly thumbnailer for mpv";
-    homepage = "https://github.com/po5/thumbfast";
-    license = lib.licenses.mpl20;
-    maintainers = with lib.maintainers; [ apfelkuchen6 ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/thumbnail.nix b/pkgs/applications/video/mpv/scripts/thumbnail.nix
deleted file mode 100644
index 33b08d88cfb0..000000000000
--- a/pkgs/applications/video/mpv/scripts/thumbnail.nix
+++ /dev/null
@@ -1,37 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  gitUpdater,
-  python3,
-}:
-
-buildLua rec {
-  pname = "mpv-thumbnail-script";
-  version = "0.5.4";
-
-  src = fetchFromGitHub {
-    owner = "marzzzello";
-    repo = "mpv_thumbnail_script";
-    rev = version;
-    sha256 = "sha256-nflavx25skLj9kitneL6Uz3zI2DyMMhQC595npofzbQ=";
-  };
-  passthru.updateScript = gitUpdater { };
-
-  nativeBuildInputs = [ python3 ];
-  postPatch = "patchShebangs concat_files.py";
-  dontBuild = false;
-
-  scriptPath = "mpv_thumbnail_script_client_osc.lua";
-  extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
-  extraScriptsToLoad = [ "mpv_thumbnail_script_server.lua" ];
-
-  meta = {
-    description = "Lua script to show preview thumbnails in mpv's OSC seekbar";
-    homepage = "https://github.com/marzzzello/mpv_thumbnail_script";
-    changelog = "https://github.com/marzzzello/mpv_thumbnail_script/releases/tag/${version}";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ thegu5 ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/twitch-chat.nix b/pkgs/applications/video/mpv/scripts/twitch-chat.nix
deleted file mode 100644
index dc8f8f71091f..000000000000
--- a/pkgs/applications/video/mpv/scripts/twitch-chat.nix
+++ /dev/null
@@ -1,35 +0,0 @@
-{
-  buildLua,
-  curl,
-  fetchFromGitHub,
-  lib,
-  nix-update-script,
-}:
-buildLua {
-  pname = "twitch-chat";
-  version = "0-unstable-2025-05-15";
-
-  src = fetchFromGitHub {
-    owner = "CrendKing";
-    repo = "mpv-twitch-chat";
-    rev = "4d88ac12c843da0e916b0ed1df4d087a3418501b";
-    hash = "sha256-owU0F976K4CX0kKYoRbdtz/sqCvd8kw2LqItEgY25gE=";
-
-    postFetch = "rm $out/screenshot.webp";
-  };
-
-  scriptPath = ".";
-
-  runtime-dependencies = [ curl ];
-
-  passthru.updateScript = nix-update-script {
-    extraArgs = [ "--version=branch" ];
-  };
-
-  meta = {
-    description = "Show Twitch chat messages as subtitles when watching Twitch VOD with mpv";
-    homepage = "https://github.com/CrendKing/mpv-twitch-chat";
-    license = lib.licenses.mit;
-    maintainers = [ lib.maintainers.naho ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/uosc.nix b/pkgs/applications/video/mpv/scripts/uosc.nix
deleted file mode 100644
index 7ac6405d2147..000000000000
--- a/pkgs/applications/video/mpv/scripts/uosc.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  gitUpdater,
-  makeFontsConf,
-  buildLua,
-  buildGoModule,
-}:
-
-buildLua (finalAttrs: {
-  pname = "uosc";
-  version = "5.12.0";
-  scriptPath = "src/uosc";
-
-  src = fetchFromGitHub {
-    owner = "tomasklaen";
-    repo = "uosc";
-    rev = finalAttrs.version;
-    hash = "sha256-vSs6X++WIM9NfTvcsJgwiKmTuU0eu3i3cffsdCVSyV4=";
-  };
-  passthru.updateScript = gitUpdater { };
-
-  tools = buildGoModule {
-    pname = "uosc-bin";
-    inherit (finalAttrs) version src;
-    vendorHash = "sha256-oRXChHeVQj6nXvKOVV125sM8wD33Dxxv0r/S7sl6SxQ=";
-  };
-
-  # the script uses custom "texture" fonts as the background for ui elements.
-  # In order for mpv to find them, we need to adjust the fontconfig search path.
-  postInstall = "cp -r src/fonts $out/share";
-  passthru.extraWrapperArgs = [
-    "--set"
-    "FONTCONFIG_FILE"
-    (toString (makeFontsConf {
-      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
-    }))
-    "--set"
-    "MPV_UOSC_ZIGGY"
-    (lib.getExe' finalAttrs.tools "ziggy")
-  ];
-
-  meta = {
-    description = "Feature-rich minimalist proximity-based UI for MPV player";
-    homepage = "https://github.com/tomasklaen/uosc";
-    license = lib.licenses.gpl3Only;
-    maintainers = with lib.maintainers; [ apfelkuchen6 ];
-  };
-})
diff --git a/pkgs/applications/video/mpv/scripts/videoclip.nix b/pkgs/applications/video/mpv/scripts/videoclip.nix
deleted file mode 100644
index 44643207f144..000000000000
--- a/pkgs/applications/video/mpv/scripts/videoclip.nix
+++ /dev/null
@@ -1,44 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  curl,
-  xclip,
-  wl-clipboard,
-  stdenv,
-  buildLua,
-  unstableGitUpdater,
-}:
-buildLua {
-  pname = "videoclip";
-  version = "0-unstable-2025-11-20";
-
-  src = fetchFromGitHub {
-    owner = "Ajatt-Tools";
-    repo = "videoclip";
-    rev = "1c6531b649d3ee526cc7aa360e726aeedf43beb9";
-    hash = "sha256-lBXlvFrDC1Drz5JIiI6488UoFsXz18LAxqRpQmy1G0k=";
-  };
-
-  patchPhase = ''
-    substituteInPlace platform.lua \
-    --replace \'curl\' \'${lib.getExe curl}\' \
-  ''
-  + lib.optionalString stdenv.hostPlatform.isLinux ''
-    --replace xclip ${lib.getExe xclip} \
-    --replace wl-copy ${lib.getExe' wl-clipboard "wl-copy"}
-  '';
-
-  scriptPath = ".";
-  passthru.scriptName = "videoclip";
-  passthru.updateScript = unstableGitUpdater {
-    hardcodeZeroVersion = true;
-  };
-
-  meta = {
-    description = "Easily create videoclips with mpv";
-    homepage = "https://github.com/Ajatt-Tools/videoclip";
-    license = lib.licenses.gpl3Plus;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ BatteredBunny ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/visualizer.nix b/pkgs/applications/video/mpv/scripts/visualizer.nix
deleted file mode 100644
index a98fac130d0a..000000000000
--- a/pkgs/applications/video/mpv/scripts/visualizer.nix
+++ /dev/null
@@ -1,24 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  unstableGitUpdater,
-}:
-buildLua {
-  pname = "visualizer";
-  version = "0-unstable-2025-11-07";
-
-  src = fetchFromGitHub {
-    owner = "mfcc64";
-    repo = "mpv-scripts";
-    rev = "fd73f95c6b642366adf1df8dd4ff998d89d2e13e";
-    sha256 = "+4QV1f+8YffevXNYETHDl4Rwb5cDx+YBbaDk7MscHEU=";
-  };
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Various audio visualization";
-    homepage = "https://github.com/mfcc64/mpv-scripts";
-    maintainers = with lib.maintainers; [ kmein ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/vr-reversal.nix b/pkgs/applications/video/mpv/scripts/vr-reversal.nix
deleted file mode 100644
index 49d234b7b641..000000000000
--- a/pkgs/applications/video/mpv/scripts/vr-reversal.nix
+++ /dev/null
@@ -1,42 +0,0 @@
-{
-  lib,
-  stdenvNoCC,
-  fetchFromGitHub,
-  gitUpdater,
-  ffmpeg,
-}:
-
-stdenvNoCC.mkDerivation rec {
-  pname = "vr-reversal";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "dfaker";
-    repo = "vr-reversal";
-    rev = "v${version}";
-    sha256 = "1wn2ngcvn7wcsl3kmj782x5q9130qw951lj6ilrkafp6q6zscpqr";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  dontBuild = true;
-
-  # reset_rot is only available in ffmpeg 5.0, see 5bcc61ce87922ecccaaa0bd303a7e195929859a8
-  postPatch = lib.optionalString (lib.versionOlder ffmpeg.version "5.0") ''
-    substituteInPlace 360plugin.lua --replace-fail ":reset_rot=1:" ":"
-  '';
-
-  installPhase = ''
-    mkdir -p $out/share/mpv/scripts
-    cp -r 360plugin.lua $out/share/mpv/scripts/
-  '';
-
-  passthru.scriptName = "360plugin.lua";
-
-  meta = {
-    description = "Script for mpv to play VR video with optional saving of head tracking data";
-    homepage = "https://github.com/dfaker/VR-reversal";
-    license = lib.licenses.unlicense;
-    platforms = lib.platforms.all;
-    maintainers = with lib.maintainers; [ schnusch ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
deleted file mode 100644
index 64d51a4392bf..000000000000
--- a/pkgs/applications/video/mpv/scripts/webtorrent-mpv-hook.nix
+++ /dev/null
@@ -1,108 +0,0 @@
-{
-  lib,
-  buildNpmPackage,
-  fetchFromGitHub,
-  gitUpdater,
-  nodejs,
-  cmake,
-  pkg-config,
-  openssl,
-  libdatachannel,
-  plog,
-}:
-
-let
-  # Modified from pkgs/by-name/ht/httptoolkit-server/package.nix
-  nodeDatachannel = buildNpmPackage {
-    pname = "node-datachannel";
-    version = "0.10.1";
-
-    src = fetchFromGitHub {
-      owner = "murat-dogan";
-      repo = "node-datachannel";
-      rev = "refs/tags/v${nodeDatachannel.version}";
-      hash = "sha256-r5tBg645ikIWm+RU7Muw/JYyd7AMpkImD0Xygtm1MUk=";
-    };
-
-    npmFlags = [ "--ignore-scripts" ];
-
-    makeCacheWritable = true;
-
-    npmDepsHash = "sha256-1ZJd0Y45B3CT2YPXDYfCuFMBo5uggWRuDH11eCobyyY=";
-
-    nativeBuildInputs = [
-      cmake
-      pkg-config
-    ];
-
-    buildInputs = [
-      openssl
-      libdatachannel
-      plog
-    ];
-
-    dontUseCmakeConfigure = true;
-
-    env.NIX_CFLAGS_COMPILE = "-I${nodejs}/include/node";
-
-    preBuild = ''
-      # don't use static libs and don't use FetchContent
-      substituteInPlace CMakeLists.txt \
-          --replace-fail 'OPENSSL_USE_STATIC_LIBS TRUE' 'OPENSSL_USE_STATIC_LIBS FALSE' \
-          --replace-fail 'if(NOT libdatachannel)' 'if(false)' \
-          --replace-fail 'datachannel-static' 'datachannel'
-      sed -i '2ifind_package(plog)' CMakeLists.txt
-
-      # don't fetch node headers
-      substituteInPlace node_modules/cmake-js/lib/dist.js \
-          --replace-fail '!this.downloaded' 'false'
-    '';
-
-    installPhase = ''
-      runHook preInstall
-      install -Dm755 build/Release/*.node -t $out/build/Release
-      runHook postInstall
-    '';
-  };
-in
-
-buildNpmPackage rec {
-  pname = "webtorrent-mpv-hook";
-  version = "1.4.4";
-
-  src = fetchFromGitHub {
-    owner = "mrxdst";
-    repo = "webtorrent-mpv-hook";
-    rev = "v${version}";
-    hash = "sha256-qFeQBVPZZFKkxz1fhK3+ah3TPDovklhhQwtv09TiSqo=";
-  };
-  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
-
-  postPatch = ''
-    substituteInPlace src/webtorrent.ts --replace-fail "node_path: 'node'" "node_path: '${lib.getExe nodejs}'"
-    # This executable is just for telling non-Nix users how to install
-    substituteInPlace package.json --replace-fail '"bin": "build/bin.mjs",' ""
-    rm -rf src/bin.ts
-  '';
-
-  npmDepsHash = "sha256-fKzXdbtxC2+63/GZdvPOxvBpQ5rzgvfseigOgpP1n5I=";
-  makeCacheWritable = true;
-  npmFlags = [ "--ignore-scripts" ];
-
-  postConfigure = ''
-    # manually place our prebuilt `node-datachannel` binary into its place, since we used '--ignore-scripts'
-    ln -s ${nodeDatachannel}/build node_modules/node-datachannel/build
-  '';
-  postInstall = ''
-    mkdir -p $out/share/mpv/scripts/
-    ln -s $out/lib/node_modules/webtorrent-mpv-hook/build/webtorrent.js $out/share/mpv/scripts/
-  '';
-  passthru.scriptName = "webtorrent.js";
-
-  meta = {
-    description = "Adds a hook that allows mpv to stream torrents";
-    homepage = "https://github.com/mrxdst/webtorrent-mpv-hook";
-    maintainers = [ lib.maintainers.chuangzhu ];
-    license = lib.licenses.isc;
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/youtube-chat.nix b/pkgs/applications/video/mpv/scripts/youtube-chat.nix
deleted file mode 100644
index d621b92989da..000000000000
--- a/pkgs/applications/video/mpv/scripts/youtube-chat.nix
+++ /dev/null
@@ -1,41 +0,0 @@
-{
-  lib,
-  buildLua,
-  fetchFromGitHub,
-  yt-dlp,
-}:
-
-buildLua {
-  pname = "youtube-chat";
-  version = "unstable-2024-06-08";
-
-  src = fetchFromGitHub {
-    owner = "BanchouBoo";
-    repo = "mpv-youtube-chat";
-    rev = "4b8d6d5d3ace40d467bc0ed75f3af2a1aefce161";
-    hash = "sha256-uZC7iDYqLUuXnqSLke4j6rLoufc/vFTE6Ehnpu//dxY=";
-  };
-
-  scriptPath = "youtube-chat";
-
-  installPhase = ''
-    runHook preInstall
-    install -D -t $out/share/mpv/scripts/youtube-chat main.lua
-    runHook postInstall
-  '';
-
-  passthru.extraWrapperArgs = [
-    "--prefix"
-    "PATH"
-    ":"
-    (lib.makeBinPath [ yt-dlp ])
-  ];
-
-  meta = {
-    description = "MPV script to overlay youtube chat on top of a video using yt-dlp";
-    homepage = "https://github.com/BanchouBoo/mpv-youtube-chat";
-    license = lib.licenses.mit;
-    platforms = yt-dlp.meta.platforms;
-    maintainers = with lib.maintainers; [ fliegendewurst ];
-  };
-}
diff --git a/pkgs/applications/video/mpv/scripts/youtube-upnext.nix b/pkgs/applications/video/mpv/scripts/youtube-upnext.nix
deleted file mode 100644
index 31a04caf87c6..000000000000
--- a/pkgs/applications/video/mpv/scripts/youtube-upnext.nix
+++ /dev/null
@@ -1,33 +0,0 @@
-{
-  buildLua,
-  fetchFromGitHub,
-  curl,
-  unstableGitUpdater,
-  lib,
-}:
-
-buildLua rec {
-  pname = "youtube-upnext";
-  version = "1.1";
-
-  src = fetchFromGitHub {
-    owner = "cvzi";
-    repo = "mpv-youtube-upnext";
-    rev = "v${version}";
-    hash = "sha256-x9mfyc8JIlOpbSfGEwxXoUtsH0A+K3JPwT/8MHq7ks4=";
-  };
-
-  postPatch = ''
-    substituteInPlace youtube-upnext.lua \
-      --replace-fail '"curl"' '"${lib.getExe curl}"'
-  '';
-
-  passthru.updateScript = unstableGitUpdater { };
-
-  meta = {
-    description = "Userscript that allows you to play 'up next'/recommended youtube videos";
-    homepage = "https://github.com/cvzi/mpv-youtube-upnext";
-    maintainers = with lib.maintainers; [ bddvlpr ];
-    license = lib.licenses.unfree;
-  };
-}
diff --git a/pkgs/applications/video/mpv/wrapper.nix b/pkgs/applications/video/mpv/wrapper.nix
deleted file mode 100644
index 8fc65ae11bea..000000000000
--- a/pkgs/applications/video/mpv/wrapper.nix
+++ /dev/null
@@ -1,163 +0,0 @@
-# Arguments that this derivation gets when it is created with `callPackage`
-{
-  stdenv,
-  buildEnv,
-  lib,
-  makeBinaryWrapper,
-  mpvScripts,
-  symlinkJoin,
-  writeTextDir,
-  yt-dlp,
-# the unwrapped mpv derivation
-}:
-
-let
-  # arguments to the function (exposed as `mpv-unwrapped.wrapper` in top-level)
-  wrapper =
-    {
-      mpv,
-      extraMakeWrapperArgs ? [ ],
-      youtubeSupport ? true,
-      # a set of derivations (probably from `mpvScripts`) where each is expected
-      # to have a `scriptName` passthru attribute that points to the name of the
-      # script that would reside in the script's derivation's
-      # `$out/share/mpv/scripts/`.
-      #
-      # A script can optionally also provide `passthru.extraWrapperArgs`
-      # attribute.
-      scripts ? [ ],
-      extraUmpvWrapperArgs ? [ ],
-    }:
-    let
-      binPath = lib.makeBinPath (
-        [
-          mpv.luaEnv
-        ]
-        ++ lib.optionals mpv.vapoursynthSupport [
-          mpv.vapoursynth.python3
-        ]
-      );
-
-      # With some tools, we want to prioritize tools that are in PATH. For example, users may want
-      # to quickly expose a newer version of yt-dlp through the nix shell because it needs to be
-      # kept up-to-date for it to work.
-      fallbackBinPath = lib.makeBinPath (lib.optionals youtubeSupport [ yt-dlp ]);
-
-      # All arguments besides the input and output binaries (${mpv}/bin/mpv and
-      # $out/bin/mpv). These are used by the darwin specific makeWrapper call
-      # used to wrap $out/Applications/mpv.app/Contents/MacOS/mpv as well.
-      mostMakeWrapperArgs = lib.strings.escapeShellArgs (
-        [
-          "--inherit-argv0"
-          # These are always needed (TODO: Explain why)
-          "--prefix"
-          "LUA_CPATH"
-          ";"
-          "${mpv.luaEnv}/lib/lua/${mpv.lua.luaversion}/?.so"
-          "--prefix"
-          "LUA_PATH"
-          ";"
-          "${mpv.luaEnv}/share/lua/${mpv.lua.luaversion}/?.lua"
-        ]
-        ++ lib.optionals mpv.vapoursynthSupport [
-          "--prefix"
-          "PYTHONPATH"
-          ":"
-          "${mpv.vapoursynth}/${mpv.vapoursynth.python3.sitePackages}"
-        ]
-        ++ lib.optionals (binPath != "") [
-          "--prefix"
-          "PATH"
-          ":"
-          binPath
-        ]
-        ++ lib.optionals (fallbackBinPath != "") [
-          "--suffix"
-          "PATH"
-          ":"
-          fallbackBinPath
-        ]
-        ++ (lib.lists.flatten (
-          map
-            # For every script in the `scripts` argument, add the necessary flags to the wrapper
-            (
-              script:
-              let
-                mkScriptArgs = script: scriptName: [
-                  "--add-flags"
-                  "--script=${script}/share/mpv/scripts/${scriptName}"
-                ];
-              in
-              # Here we rely on the existence of the `scriptName` passthru
-              # attribute of the script derivation from the `scripts`
-              (mkScriptArgs script script.scriptName)
-              # scripts might need others to be explicitly loaded
-              ++ (map (extraScriptName: mkScriptArgs script extraScriptName) (script.extraScriptsToLoad or [ ]))
-              # scripts can also set the `extraWrapperArgs` passthru
-              ++ (script.extraWrapperArgs or [ ])
-            )
-            scripts
-        ))
-        ++ extraMakeWrapperArgs
-      );
-      umpvWrapperArgs = lib.strings.escapeShellArgs (
-        [
-          "--inherit-argv0"
-          "--set"
-          "MPV"
-          "${placeholder "out"}/bin/mpv"
-        ]
-        ++ extraUmpvWrapperArgs
-      );
-    in
-    symlinkJoin {
-      name = "mpv-with-scripts-${mpv.version}";
-
-      # TODO: don't link all mpv outputs and convert package to mpv-unwrapped?
-      paths = [ mpv.all ];
-
-      nativeBuildInputs = [ makeBinaryWrapper ];
-
-      passthru.unwrapped = mpv;
-
-      passthru.tests.mpv-scripts-should-not-collide = buildEnv {
-        name = "mpv-scripts-env";
-        paths = lib.pipe mpvScripts [
-          # filters "override" "overrideDerivation" "recurseForDerivations"
-          (lib.filterAttrs (key: script: lib.isDerivation script))
-          # replaces unfree and meta.broken scripts with decent placeholders
-          (lib.mapAttrsToList (
-            key: script:
-            if (builtins.tryEval script.outPath).success then
-              script
-            else
-              writeTextDir "share/mpv/scripts/${script.scriptName}" "placeholder of ${script.name}"
-          ))
-        ];
-      };
-
-      postBuild = ''
-        # wrapProgram can't operate on symlinks
-        rm "$out/bin/mpv"
-        makeWrapper "${mpv}/bin/mpv" "$out/bin/mpv" ${mostMakeWrapperArgs}
-        rm "$out/bin/umpv"
-        makeWrapper "${mpv}/bin/umpv" "$out/bin/umpv" ${umpvWrapperArgs}
-      ''
-      + lib.optionalString stdenv.hostPlatform.isDarwin ''
-        # wrapProgram can't operate on symlinks
-        rm "$out/Applications/mpv.app/Contents/MacOS/mpv"
-        makeWrapper "${mpv}/Applications/mpv.app/Contents/MacOS/mpv" "$out/Applications/mpv.app/Contents/MacOS/mpv" ${mostMakeWrapperArgs}
-      '';
-
-      meta = {
-        inherit (mpv.meta)
-          homepage
-          description
-          longDescription
-          maintainers
-          ;
-        mainProgram = "mpv";
-      };
-    };
-in
-lib.makeOverridable wrapper
diff --git a/pkgs/by-name/mp/mpv-unwrapped/package.nix b/pkgs/by-name/mp/mpv-unwrapped/package.nix
new file mode 100644
index 000000000000..52a21ac4a12e
--- /dev/null
+++ b/pkgs/by-name/mp/mpv-unwrapped/package.nix
@@ -0,0 +1,335 @@
+{
+  lib,
+  SDL2,
+  addDriverRunpath,
+  alsa-lib,
+  bash,
+  buildPackages,
+  config,
+  docutils,
+  fetchFromGitHub,
+  ffmpeg,
+  freefont_ttf,
+  freetype,
+  lcms2,
+  libGL,
+  libX11,
+  libXScrnSaver,
+  libXext,
+  libXpresent,
+  libXrandr,
+  libarchive,
+  libass,
+  libbluray,
+  libbs2b,
+  libcaca,
+  libcdio,
+  libcdio-paranoia,
+  libdrm,
+  libdisplay-info,
+  libdvdnav,
+  libjack2,
+  libplacebo,
+  libpthreadstubs,
+  libpulseaudio,
+  libsixel,
+  libuchardet,
+  libva,
+  libvdpau,
+  libxkbcommon,
+  lua,
+  makeBinaryWrapper,
+  libgbm,
+  meson,
+  mujs,
+  ninja,
+  nixosTests,
+  nv-codec-headers-11,
+  openalSoft,
+  pipewire,
+  pkg-config,
+  python3,
+  rubberband,
+  shaderc, # instead of spirv-cross
+  stdenv,
+  swift,
+  testers,
+  vapoursynth,
+  vulkan-headers,
+  vulkan-loader,
+  wayland,
+  wayland-protocols,
+  wayland-scanner,
+  zimg,
+
+  # Boolean
+  alsaSupport ? stdenv.hostPlatform.isLinux,
+  archiveSupport ? true,
+  bluraySupport ? true,
+  bs2bSupport ? true,
+  cacaSupport ? true,
+  cddaSupport ? false,
+  cmsSupport ? true,
+  drmSupport ? stdenv.hostPlatform.isLinux,
+  dvbinSupport ? stdenv.hostPlatform.isLinux,
+  dvdnavSupport ? true,
+  jackaudioSupport ? false,
+  javascriptSupport ? true,
+  openalSupport ? true,
+  pipewireSupport ? !stdenv.hostPlatform.isDarwin,
+  pulseSupport ? config.pulseaudio or (!stdenv.hostPlatform.isDarwin),
+  rubberbandSupport ? true,
+  sdl2Support ? false,
+  sixelSupport ? false,
+  vaapiSupport ? !stdenv.hostPlatform.isDarwin && (x11Support || waylandSupport),
+  vapoursynthSupport ? false,
+  vdpauSupport ? true,
+  vulkanSupport ? true,
+  waylandSupport ? !stdenv.hostPlatform.isDarwin,
+  x11Support ? !stdenv.hostPlatform.isDarwin,
+  zimgSupport ? true,
+  versionCheckHook,
+}:
+
+let
+  luaEnv = lua.withPackages (ps: with ps; [ luasocket ]);
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "mpv";
+  version = "0.41.0";
+
+  outputs = [
+    "out"
+    "dev"
+    "doc"
+    "man"
+  ];
+
+  src = fetchFromGitHub {
+    owner = "mpv-player";
+    repo = "mpv";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-gJWqfvPE6xOKlgj2MzZgXiyOKxksJlY/tL6T/BeG19c=";
+  };
+
+  postPatch = lib.concatStringsSep "\n" [
+    # Don't reference compile time dependencies or create a build outputs cycle
+    # between out and dev
+    ''
+      substituteInPlace meson.build \
+        --replace-fail "conf_data.set_quoted('CONFIGURATION', meson.build_options())" \
+                       "conf_data.set_quoted('CONFIGURATION', '<omitted>')"
+    ''
+    # A trick to patchShebang everything except mpv_identify.sh
+    ''
+      pushd TOOLS
+      mv mpv_identify.sh mpv_identify
+      patchShebangs *.py *.sh
+      mv mpv_identify mpv_identify.sh
+      popd
+    ''
+  ];
+
+  # Ensure we reference 'lib' (not 'out') of Swift.
+  # TODO: Remove this once the Swift wrapper doesn’t include these.
+  preConfigure = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    export SWIFT_LIB_DYNAMIC="${lib.getLib swift.swift}/lib/swift/macosx"
+  '';
+
+  mesonFlags = [
+    (lib.mesonOption "default_library" "shared")
+    (lib.mesonBool "libmpv" true)
+    (lib.mesonEnable "manpage-build" true)
+    (lib.mesonEnable "cdda" cddaSupport)
+    (lib.mesonEnable "dvbin" dvbinSupport)
+    (lib.mesonEnable "dvdnav" dvdnavSupport)
+    (lib.mesonEnable "openal" openalSupport)
+    (lib.mesonEnable "sdl2-audio" sdl2Support)
+    (lib.mesonEnable "sdl2-gamepad" sdl2Support)
+    (lib.mesonEnable "sdl2-video" sdl2Support)
+  ];
+
+  mesonAutoFeatures = "auto";
+
+  nativeBuildInputs = [
+    addDriverRunpath
+    docutils # for rst2man
+    meson
+    ninja
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    buildPackages.darwin.sigtool
+    swift
+    makeBinaryWrapper
+  ]
+  ++ lib.optionals waylandSupport [ wayland-scanner ];
+
+  buildInputs = [
+    bash
+    ffmpeg
+    freetype
+    libass
+    libplacebo
+    libpthreadstubs
+    libuchardet
+    luaEnv
+    python3
+  ]
+  ++ lib.optionals alsaSupport [ alsa-lib ]
+  ++ lib.optionals archiveSupport [ libarchive ]
+  ++ lib.optionals bluraySupport [ libbluray ]
+  ++ lib.optionals bs2bSupport [ libbs2b ]
+  ++ lib.optionals cacaSupport [ libcaca ]
+  ++ lib.optionals cddaSupport [
+    libcdio
+    libcdio-paranoia
+  ]
+  ++ lib.optionals cmsSupport [ lcms2 ]
+  ++ lib.optionals drmSupport [
+    libdrm
+    libdisplay-info
+    libgbm
+  ]
+  ++ lib.optionals dvdnavSupport [
+    libdvdnav
+    libdvdnav.libdvdread
+  ]
+  ++ lib.optionals jackaudioSupport [ libjack2 ]
+  ++ lib.optionals javascriptSupport [ mujs ]
+  ++ lib.optionals openalSupport [ openalSoft ]
+  ++ lib.optionals pipewireSupport [ pipewire ]
+  ++ lib.optionals pulseSupport [ libpulseaudio ]
+  ++ lib.optionals rubberbandSupport [ rubberband ]
+  ++ lib.optionals sdl2Support [ SDL2 ]
+  ++ lib.optionals sixelSupport [ libsixel ]
+  ++ lib.optionals vaapiSupport [ libva ]
+  ++ lib.optionals vapoursynthSupport [ vapoursynth ]
+  ++ lib.optionals vdpauSupport [ libvdpau ]
+  ++ lib.optionals vulkanSupport [
+    shaderc
+    vulkan-headers
+    vulkan-loader
+  ]
+  ++ lib.optionals waylandSupport [
+    wayland
+    wayland-protocols
+    libxkbcommon
+  ]
+  ++ lib.optionals x11Support [
+    libX11
+    libXext
+    libGL
+    libXrandr
+    libXpresent
+    libXScrnSaver
+  ]
+  ++ lib.optionals zimgSupport [ zimg ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ nv-codec-headers-11 ];
+
+  # https://github.com/mpv-player/mpv/issues/15591#issuecomment-2764797522
+  # In file included from ../player/clipboard/clipboard-mac.m:19:
+  # ./osdep/mac/swift.h:270:9: fatal error: '.../app_bridge_objc-1.pch' file not found
+  env = lib.optionalAttrs (stdenv.hostPlatform.isDarwin) {
+    NIX_SWIFTFLAGS_COMPILE = "-disable-bridging-pch";
+  };
+
+  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    pushd .. # Must be run from the source dir because it uses relative paths
+    python3 TOOLS/osxbundle.py -s build/mpv
+    popd
+  '';
+
+  sandboxProfile = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    (allow mach-lookup (global-name "com.apple.coreservices.launchservicesd"))
+  '';
+
+  postInstall = ''
+    # Use a standard font
+    mkdir -p $out/share/mpv
+    ln -s ${freefont_ttf}/share/fonts/truetype/FreeSans.ttf $out/share/mpv/subfont.ttf
+
+    pushd ../TOOLS
+    cp mpv_identify.sh umpv $out/bin/
+    popd
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    pushd $out/share/applications
+
+    sed -e '/Icon=/ ! s|mpv|umpv|g; s|^Exec=.*|Exec=umpv %U|' \
+      mpv.desktop > umpv.desktop
+    printf "NoDisplay=true\n" >> umpv.desktop
+    printf "StartupNotify=false\n" >> umpv.desktop
+    popd
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    mkdir -p $out/Applications
+    cp -r mpv.app $out/Applications
+
+    # On macOS, many things won’t work properly unless `mpv(1)` is
+    # executed from the app bundle, such as spatial audio with
+    # `--ao=avfoundation`. This wrapper ensures that those features
+    # work reliably and also avoids shipping two copies of the entire
+    # `mpv` executable.
+    makeWrapper $out/Applications/mpv.app/Contents/MacOS/mpv $out/bin/mpv
+  '';
+
+  # Set RUNPATH so that libcuda in /run/opengl-driver(-32)/lib can be found.
+  # See the explanation in addDriverRunpath.
+  postFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    addDriverRunpath $out/bin/mpv
+    patchShebangs --update --host $out/bin/umpv $out/bin/mpv_identify.sh
+  '';
+
+  nativeInstallCheckInputs = [
+    versionCheckHook
+  ];
+  doInstallCheck = true;
+
+  passthru = {
+    inherit
+      # The wrapper consults luaEnv and lua.version
+      luaEnv
+      lua
+      # In the wrapper, we want to reference vapoursynth which has the `python3`
+      # passthru attribute (which has the `sitePrefix` attribute). This way we'll
+      # be sure that in the wrapper we'll use the same python3.sitePrefix used to
+      # build vapoursynth.
+      vapoursynthSupport
+      vapoursynth
+      ;
+
+    # Should be removed in the future. These can't be added to `pkgs/top-level/aliases.nix`.
+    scripts = throw "'mpv-unwrapped.scripts' has been removed. Please use 'mpvScripts' instead."; # Added 2025-12-29
+    wrapper = throw "'mpv-unwrapped.wrapper' has been removed. Please use 'mpv.override' instead."; # Added 2025-12-29
+
+    tests = {
+      inherit (nixosTests) mpv;
+
+      pkg-config = testers.hasPkgConfigModules {
+        package = finalAttrs.finalPackage;
+        moduleNames = [ "mpv" ];
+      };
+    };
+  };
+
+  meta = {
+    homepage = "https://mpv.io";
+    description = "General-purpose media player, fork of MPlayer and mplayer2";
+    longDescription = ''
+      mpv is a free and open-source general-purpose video player, based on the
+      MPlayer and mplayer2 projects, with great improvements above both.
+    '';
+    changelog = "https://github.com/mpv-player/mpv/releases/tag/v${finalAttrs.version}";
+    license = [
+      lib.licenses.gpl2Plus
+      lib.licenses.lgpl21Plus
+    ];
+    mainProgram = "mpv";
+    maintainers = with lib.maintainers; [
+      fpletz
+      SchweGELBin
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/package.nix b/pkgs/by-name/mp/mpv/package.nix
new file mode 100644
index 000000000000..fcd9accab107
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/package.nix
@@ -0,0 +1,154 @@
+{
+  stdenv,
+  buildEnv,
+  lib,
+  makeBinaryWrapper,
+  mpvScripts,
+  mpv-unwrapped,
+  symlinkJoin,
+  writeTextDir,
+  yt-dlp,
+  extraMakeWrapperArgs ? [ ],
+  youtubeSupport ? true,
+  # a set of derivations (probably from `mpvScripts`) where each is expected
+  # to have a `scriptName` passthru attribute that points to the name of the
+  # script that would reside in the script's derivation's
+  # `$out/share/mpv/scripts/`.
+  #
+  # A script can optionally also provide `passthru.extraWrapperArgs`
+  # attribute.
+  scripts ? [ ],
+  extraUmpvWrapperArgs ? [ ],
+}:
+
+let
+  binPath = lib.makeBinPath (
+    [
+      mpv-unwrapped.luaEnv
+    ]
+    ++ lib.optionals mpv-unwrapped.vapoursynthSupport [
+      mpv-unwrapped.vapoursynth.python3
+    ]
+  );
+
+  # With some tools, we want to prioritize tools that are in PATH. For example, users may want
+  # to quickly expose a newer version of yt-dlp through the nix shell because it needs to be
+  # kept up-to-date for it to work.
+  fallbackBinPath = lib.makeBinPath (lib.optionals youtubeSupport [ yt-dlp ]);
+
+  # All arguments besides the input and output binaries (${mpv-unwrapped}/bin/mpv and
+  # $out/bin/mpv). These are used by the darwin specific makeWrapper call
+  # used to wrap $out/Applications/mpv.app/Contents/MacOS/mpv as well.
+  mostMakeWrapperArgs = lib.strings.escapeShellArgs (
+    [
+      "--inherit-argv0"
+      # These are always needed (TODO: Explain why)
+      "--prefix"
+      "LUA_CPATH"
+      ";"
+      "${mpv-unwrapped.luaEnv}/lib/lua/${mpv-unwrapped.lua.luaversion}/?.so"
+      "--prefix"
+      "LUA_PATH"
+      ";"
+      "${mpv-unwrapped.luaEnv}/share/lua/${mpv-unwrapped.lua.luaversion}/?.lua"
+    ]
+    ++ lib.optionals mpv-unwrapped.vapoursynthSupport [
+      "--prefix"
+      "PYTHONPATH"
+      ":"
+      "${mpv-unwrapped.vapoursynth}/${mpv-unwrapped.vapoursynth.python3.sitePackages}"
+    ]
+    ++ lib.optionals (binPath != "") [
+      "--prefix"
+      "PATH"
+      ":"
+      binPath
+    ]
+    ++ lib.optionals (fallbackBinPath != "") [
+      "--suffix"
+      "PATH"
+      ":"
+      fallbackBinPath
+    ]
+    ++ (lib.lists.flatten (
+      map
+        # For every script in the `scripts` argument, add the necessary flags to the wrapper
+        (
+          script:
+          let
+            mkScriptArgs = script: scriptName: [
+              "--add-flags"
+              "--script=${script}/share/mpv/scripts/${scriptName}"
+            ];
+          in
+          # Here we rely on the existence of the `scriptName` passthru
+          # attribute of the script derivation from the `scripts`
+          (mkScriptArgs script script.scriptName)
+          # scripts might need others to be explicitly loaded
+          ++ (map (extraScriptName: mkScriptArgs script extraScriptName) (script.extraScriptsToLoad or [ ]))
+          # scripts can also set the `extraWrapperArgs` passthru
+          ++ (script.extraWrapperArgs or [ ])
+        )
+        scripts
+    ))
+    ++ extraMakeWrapperArgs
+  );
+  umpvWrapperArgs = lib.strings.escapeShellArgs (
+    [
+      "--inherit-argv0"
+      "--set"
+      "MPV"
+      "${placeholder "out"}/bin/mpv"
+    ]
+    ++ extraUmpvWrapperArgs
+  );
+in
+symlinkJoin {
+  name = "mpv-with-scripts-${mpv-unwrapped.version}";
+
+  # TODO: don't link all mpv outputs
+  paths = [ mpv-unwrapped.all ];
+
+  nativeBuildInputs = [ makeBinaryWrapper ];
+
+  passthru.unwrapped = mpv-unwrapped;
+
+  passthru.tests.mpv-scripts-should-not-collide = buildEnv {
+    name = "mpv-scripts-env";
+    paths = lib.pipe mpvScripts [
+      # filters "override" "overrideDerivation" "recurseForDerivations"
+      (lib.filterAttrs (key: script: lib.isDerivation script))
+      # replaces unfree and meta.broken scripts with decent placeholders
+      (lib.mapAttrsToList (
+        key: script:
+        if (builtins.tryEval script.outPath).success then
+          script
+        else
+          writeTextDir "share/mpv/scripts/${script.scriptName}" "placeholder of ${script.name}"
+      ))
+    ];
+  };
+
+  postBuild = ''
+    # wrapProgram can't operate on symlinks
+    rm "$out/bin/mpv"
+    makeWrapper "${mpv-unwrapped}/bin/mpv" "$out/bin/mpv" ${mostMakeWrapperArgs}
+    rm "$out/bin/umpv"
+    makeWrapper "${mpv-unwrapped}/bin/umpv" "$out/bin/umpv" ${umpvWrapperArgs}
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    # wrapProgram can't operate on symlinks
+    rm "$out/Applications/mpv.app/Contents/MacOS/mpv"
+    makeWrapper "${mpv-unwrapped}/Applications/mpv.app/Contents/MacOS/mpv" "$out/Applications/mpv.app/Contents/MacOS/mpv" ${mostMakeWrapperArgs}
+  '';
+
+  meta = {
+    inherit (mpv-unwrapped.meta)
+      homepage
+      description
+      longDescription
+      maintainers
+      ;
+    mainProgram = "mpv";
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts.nix b/pkgs/by-name/mp/mpv/scripts.nix
new file mode 100644
index 000000000000..b90501c0e7cf
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts.nix
@@ -0,0 +1,128 @@
+{
+  lib,
+  config,
+  newScope,
+  runCommand,
+}:
+
+let
+  unionOfDisjoints = lib.foldr lib.attrsets.unionOfDisjoint { };
+
+  addTests =
+    attrPath: drv:
+    if !lib.isDerivation drv then
+      drv
+    else
+      let
+        name = lib.concatStringsSep "." attrPath;
+
+        inherit (drv) scriptName;
+        scriptPath = "share/mpv/scripts/${scriptName}";
+        fullScriptPath = "${drv}/${scriptPath}";
+      in
+      drv.overrideAttrs (old: {
+        passthru = (old.passthru or { }) // {
+          tests = unionOfDisjoints [
+            (old.passthru.tests or { })
+
+            {
+              scriptName-is-valid =
+                runCommand "mpvScripts.${name}.passthru.tests.scriptName-is-valid"
+                  {
+                    meta.maintainers = with lib.maintainers; [ nicoo ];
+                    preferLocalBuild = true;
+                  }
+                  ''
+                    if [ -e "${fullScriptPath}" ]; then
+                      touch $out
+                    else
+                      echo "mpvScripts.${name} does not contain a script named \"${scriptName}\"" >&2
+                      exit 1
+                    fi
+                  '';
+            }
+
+            # can't check whether `fullScriptPath` is a directory, in pure-evaluation mode
+            (lib.optionalAttrs
+              (
+                !lib.any (s: lib.hasSuffix s drv.passthru.scriptName) [
+                  ".js"
+                  ".lua"
+                  ".so"
+                ]
+              )
+              {
+                single-main-in-script-dir =
+                  runCommand "mpvScripts.${name}.passthru.tests.single-main-in-script-dir"
+                    {
+                      meta.maintainers = with lib.maintainers; [ nicoo ];
+                      preferLocalBuild = true;
+                    }
+                    ''
+                      die() {
+                        echo "$@" >&2
+                        exit 1
+                      }
+
+                      cd "${drv}/${scriptPath}"  # so the glob expands to filenames only
+                      mains=( main.* )
+                      if [ "''${#mains[*]}" -eq 1 ]; then
+                        touch $out
+                      elif [ "''${#mains[*]}" -eq 0 ]; then
+                        die "'${scriptPath}' contains no 'main.*' file"
+                      else
+                        die "'${scriptPath}' contains multiple 'main.*' files:" "''${mains[*]}"
+                      fi
+                    '';
+              }
+            )
+          ];
+        };
+      });
+
+  scope =
+    self:
+    with lib;
+    pipe
+      {
+        inherit (self) callPackage;
+        directory = ./scripts;
+      }
+      [
+        packagesFromDirectoryRecursive
+        recurseIntoAttrs
+        (mapAttrsRecursiveCond (x: x.recurseForDerivations or false) addTests)
+      ];
+
+  mkAliases = self: {
+    inherit (self.builtins)
+      acompressor
+      autocrop
+      autodeint
+      autoload
+      ; # added 2024-11-28
+    inherit (self.eisa01)
+      smart-copy-paste-2
+      smartskip
+      ; # added 2025-03-09
+    inherit (self.occivink)
+      blacklistExtensions
+      crop
+      encode
+      seekTo
+      ; # added 2024-11-28
+    youtube-quality = throw "'youtube-quality' is no longer maintained, use 'quality-menu' instead"; # added 2023-07-14
+  };
+in
+
+lib.pipe scope [
+  (lib.makeScope newScope)
+  (
+    self:
+    let
+      aliases = mkAliases self;
+    in
+    assert builtins.intersectAttrs self aliases == { };
+    self // lib.optionalAttrs config.allowAliases aliases
+  )
+]
diff --git a/pkgs/by-name/mp/mpv/scripts/autosub.nix b/pkgs/by-name/mp/mpv/scripts/autosub.nix
new file mode 100644
index 000000000000..9f11ff840c9c
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/autosub.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  python3Packages,
+}:
+buildLua {
+  pname = "mpv-autosub";
+  version = "0-unstable-2021-06-29";
+  scriptPath = "autosub.lua";
+
+  src = fetchFromGitHub {
+    owner = "davidde";
+    repo = "mpv-autosub";
+    rev = "35115355bd339681f97d067538356c29e5b14afa";
+    hash = "sha256-BKT/Tzwl5ZA4fbdc/cxz0+CYc1zyY/KOXc58x5GYow0=";
+  };
+
+  preInstall = ''
+    substituteInPlace autosub.lua --replace-fail \
+      "local subliminal = '/home/david/.local/bin/subliminal'" \
+      "local subliminal = '${lib.getExe' python3Packages.subliminal "subliminal"}'"
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Fully automatic subtitle downloading for the MPV media player";
+    homepage = "https://github.com/davidde/mpv-autosub";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.octvs ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/autosubsync-mpv.nix b/pkgs/by-name/mp/mpv/scripts/autosubsync-mpv.nix
new file mode 100644
index 000000000000..0e39cef46902
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/autosubsync-mpv.nix
@@ -0,0 +1,38 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildLua,
+  ffsubsync,
+}:
+
+buildLua {
+  pname = "autosubsync-mpv";
+  version = "0-unstable-2024-10-29";
+
+  src = fetchFromGitHub {
+    owner = "joaquintorres";
+    repo = "autosubsync-mpv";
+    rev = "125ac13d1b84b3a64bb2e912225a8356c1c01364";
+    sha256 = "sha256-Xwu8WTB3p3YDTydfyidF/zpN6CyTQyZgQvGX/HAa9hw=";
+  };
+
+  # While nixpkgs only packages alass, we might as well make that the default
+  patchPhase = ''
+    runHook prePatch
+    substituteInPlace autosubsync.lua                                            \
+      --replace-warn 'ffsubsync_path = ""' 'ffsubsync_path = "${lib.getExe ffsubsync}"'   \
+      --replace-warn 'audio_subsync_tool = "ask"' 'audio_subsync_tool = "ffsubsync"' \
+      --replace-warn 'altsub_subsync_tool = "ask"' 'altsub_subsync_tool = "ffsubsync"'
+    runHook postPatch
+  '';
+
+  scriptPath = "./";
+  passthru.scriptName = "autosubsync-mpv";
+
+  meta = {
+    description = "Automatically sync subtitles in mpv using the `n` button";
+    homepage = "https://github.com/joaquintorres/autosubsync-mpv";
+    maintainers = with lib.maintainers; [ kovirobi ];
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
new file mode 100644
index 000000000000..05d8924e5e74
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/bdanmaku.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  nix-update-script,
+  biliass,
+}:
+
+buildLua {
+  pname = "bdanmaku";
+  version = "0-unstable-2025-01-15";
+
+  scriptPath = "bdanmaku.lua";
+  src = fetchFromGitHub {
+    owner = "UlyssesZh";
+    repo = "bdanmaku";
+    rev = "c9f2dca413a7148a662f006b8c524ccbd7a1945b";
+    hash = "sha256-XbkKXZoC+Rqn0gSyyw8sn2VJO73MlatOS0lm2tcwcfY=";
+  };
+
+  passthru.extraWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ biliass ])
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Mpv plugin to correctly display Bilibili danmaku, powered by biliass";
+    homepage = "https://github.com/UlyssesZh/bdanmaku";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ulysseszhan ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/buildLua.nix b/pkgs/by-name/mp/mpv/scripts/buildLua.nix
new file mode 100644
index 000000000000..d078790ee3cc
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/buildLua.nix
@@ -0,0 +1,107 @@
+{ lib, stdenvNoCC }:
+
+let
+  # Escape strings for embedding in shell scripts
+  escaped = s: "'${lib.escape [ "'" ] s}'";
+  escapedList = lib.concatMapStringsSep " " escaped;
+
+  fileName = pathStr: lib.last (lib.splitString "/" pathStr);
+  scriptsDir = "$out/share/mpv/scripts";
+
+  # similar to `lib.extends`, but with inverted precedence and recursive update
+  extendedBy =
+    args: orig: self:
+    let
+      super = args self;
+    in
+    lib.recursiveUpdate (orig super) super;
+in
+
+lib.makeOverridable (
+  args:
+  stdenvNoCC.mkDerivation (
+    extendedBy (if lib.isFunction args then args else (_: args)) (
+      {
+        pname,
+        extraScriptsToCopy ? [ ],
+        runtime-dependencies ? [ ],
+        ...
+      }@args:
+      let
+        strippedName =
+          with builtins;
+          let
+            groups = match "mpv[-_](.*)" pname;
+          in
+          if groups != null then head groups else pname;
+        # either passthru.scriptName, inferred from scriptPath, or from pname
+        scriptName =
+          (args.passthru or { }).scriptName
+            or (if args ? scriptPath then fileName args.scriptPath else "${strippedName}.lua");
+        scriptPath = args.scriptPath or "./${scriptName}";
+      in
+      {
+        dontBuild = true;
+        preferLocalBuild = true;
+
+        # Prevent `patch` from emitting `.orig` files (that end up in the output)
+        patchFlags = [
+          "--no-backup-if-mismatch"
+          "-p1"
+        ];
+
+        outputHashMode = "recursive";
+        installPhase = ''
+          runHook preInstall
+
+          if [ -d "${scriptPath}" ]; then
+            [ -f "${scriptPath}/main.lua" ] || {
+              echo "Script directory '${scriptPath}' does not contain 'main.lua'" >&2
+              exit 1
+            }
+            [ ${with builtins; toString (length extraScriptsToCopy)} -eq 0 ] || {
+              echo "mpvScripts.buildLua does not support 'extraScriptsToCopy'" \
+                   "when 'scriptPath' is a directory" >&2
+              exit 1
+            }
+            mkdir -p "${scriptsDir}"
+            cp -a "${scriptPath}" "${scriptsDir}/${scriptName}"
+          else
+            install -m644 -Dt "${scriptsDir}" ${escaped scriptPath}
+            ${lib.optionalString (
+              extraScriptsToCopy != [ ]
+            ) ''cp -at "${scriptsDir}/" ${escapedList extraScriptsToCopy}''}
+          fi
+
+          runHook postInstall
+        '';
+
+        passthru = {
+          inherit scriptName;
+        }
+        // lib.optionalAttrs (runtime-dependencies != [ ]) {
+          extraWrapperArgs = [
+            "--prefix"
+            "PATH"
+            ":"
+            (lib.makeBinPath runtime-dependencies)
+          ]
+          ++ args.passthru.extraWrapperArgs or [ ];
+        };
+        meta = {
+          platforms = lib.platforms.all;
+        }
+        // (
+          let
+            pos =
+              if (args.meta or { }) ? description then
+                builtins.unsafeGetAttrPos "description" args.meta
+              else
+                builtins.unsafeGetAttrPos "pname" args;
+          in
+          lib.optionalAttrs (pos != null) { position = "${pos.file}:${toString pos.line}"; }
+        );
+      }
+    )
+  )
+)
diff --git a/pkgs/by-name/mp/mpv/scripts/builtins.nix b/pkgs/by-name/mp/mpv/scripts/builtins.nix
new file mode 100644
index 000000000000..9263423035aa
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/builtins.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildLua,
+  mpv-unwrapped,
+}:
+
+let
+  mkBuiltin =
+    name: args:
+    let
+      srcPath = "TOOLS/lua/${name}.lua";
+    in
+    buildLua (
+      lib.attrsets.recursiveUpdate rec {
+        inherit (mpv-unwrapped) src version;
+        pname = "mpv-${name}";
+
+        dontUnpack = true;
+        scriptPath = "${src}/${srcPath}";
+
+        meta = {
+          inherit (mpv-unwrapped.meta) license;
+          homepage = "https://github.com/mpv-player/mpv/blob/v${version}/${srcPath}";
+        };
+      } args
+    );
+in
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkBuiltin name)) {
+    acompressor.meta = {
+      description = "Script to toggle and control ffmpeg's dynamic range compression filter";
+      maintainers = with lib.maintainers; [ nicoo ];
+    };
+
+    autocrop.meta.description = "This script uses the lavfi cropdetect filter to automatically insert a crop filter with appropriate parameters for the currently playing video";
+
+    autodeint.meta.description = "This script uses the lavfi idet filter to automatically insert the appropriate deinterlacing filter based on a short section of the currently playing video";
+
+    autoload.meta = {
+      description = "This script automatically loads playlist entries before and after the currently played file";
+      maintainers = [ lib.maintainers.dawidsowa ];
+    };
+  }
+)
diff --git a/pkgs/by-name/mp/mpv/scripts/chapterskip.nix b/pkgs/by-name/mp/mpv/scripts/chapterskip.nix
new file mode 100644
index 000000000000..b1b993df3692
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/chapterskip.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "chapterskip";
+
+  version = "0-unstable-2022-09-08";
+  src = fetchFromGitHub {
+    owner = "po5";
+    repo = "chapterskip";
+    rev = "b26825316e3329882206ae78dc903ebc4613f039";
+    hash = "sha256-OTrLQE3rYvPQamEX23D6HttNjx3vafWdTMxTiWpDy90=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Automatically skips chapters based on title";
+    longDescription = ''
+      MPV script that skips chapters based on their title, categorized using regexes.
+      The set of skipped categories can be configured globally, or by an auto-profile.
+    '';
+    homepage = "https://github.com/po5/chapterskip";
+    license = lib.licenses.unfree; # https://github.com/po5/chapterskip/issues/10
+    maintainers = with lib.maintainers; [ nicoo ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/convert.nix b/pkgs/by-name/mp/mpv/scripts/convert.nix
new file mode 100644
index 000000000000..34243ab928d3
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/convert.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchgit,
+  unstableGitUpdater,
+
+  buildLua,
+  libnotify,
+  mkvtoolnix-cli,
+  yad,
+}:
+
+buildLua {
+  pname = "mpv-convert-script";
+  version = "0-unstable-2015-07-02";
+  src = fetchgit {
+    url = "https://gist.github.com/Zehkul/25ea7ae77b30af959be0";
+    rev = "f95cee43e390e843a47e8ec9d1711a12a8cd343d";
+    sha256 = "13m7l4sy2r8jv2sfrb3vvqvnim4a9ilnv28q5drlg09v298z3mck";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  patches = [ ./convert.patch ];
+
+  postPatch = ''
+    substituteInPlace convert_script.lua \
+      --replace-fail 'mkvpropedit_exe = "mkvpropedit"' \
+                'mkvpropedit_exe = "${lib.getExe' mkvtoolnix-cli "mkvpropedit"}"' \
+      --replace-fail 'mkvmerge_exe = "mkvmerge"' \
+                'mkvmerge_exe = "${lib.getExe' mkvtoolnix-cli "mkvmerge"}"' \
+      --replace-fail 'yad_exe = "yad"' \
+                'yad_exe = "${lib.getExe yad}"' \
+      --replace-fail 'notify_send_exe = "notify-send"' \
+                'notify_send_exe = "${lib.getExe libnotify}"' \
+  '';
+
+  scriptPath = "convert_script.lua";
+
+  meta = {
+    description = "Convert parts of a video while you are watching it in mpv";
+    homepage = "https://gist.github.com/Zehkul/25ea7ae77b30af959be0";
+    maintainers = [ lib.maintainers.Profpatsch ];
+    longDescription = ''
+      When this script is loaded into mpv, you can hit Alt+W to mark the beginning
+      and Alt+W again to mark the end of the clip. Then a settings window opens.
+    '';
+    # author was asked to add a license https://gist.github.com/Zehkul/25ea7ae77b30af959be0#gistcomment-3715700
+    license = lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/convert.patch b/pkgs/by-name/mp/mpv/scripts/convert.patch
new file mode 100644
index 000000000000..d3a891bb34cd
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/convert.patch
@@ -0,0 +1,102 @@
+diff --git "a/Convert Script \342\200\223 README.md" "b/Convert Script \342\200\223 README.md"
+index 8e062c1..6e0d798 100644
+--- "a/Convert Script \342\200\223 README.md"	
++++ "b/Convert Script \342\200\223 README.md"	
+@@ -68,7 +68,7 @@ and set some options in ``mpv/lua-settings/convert_script.conf`` or with ``--scr
+     If you don’t want to upgrade your yad. Features like appending segments won’t be available. 
+ 
+     libvpx_fps
+-    Default: --oautofps
++    Default: ""
+     FPS settings (or any other settings really) for libvpx encoding. Set it to --ofps=24000/1001 for example. 
+ 
+-Warning: Some of these options aren’t very robust and setting them to bogus values will break the script. 
+\ No newline at end of file
++Warning: Some of these options aren’t very robust and setting them to bogus values will break the script. 
+diff --git a/convert_script.lua b/convert_script.lua
+index 17d3100..90f88ec 100644
+--- a/convert_script.lua
++++ b/convert_script.lua
+@@ -3,6 +3,12 @@ local msg = require 'mp.msg'
+ local opt = require 'mp.options'
+ local utils = require 'mp.utils'
+ 
++-- executables
++local mkvpropedit_exe = "mkvpropedit"
++local mkvmerge_exe = "mkvmerge"
++local yad_exe = "yad"
++local notify_send_exe = "notify-send"
++
+ -- default options, convert_script.conf is read
+ local options = {
+     bitrate_multiplier = 0.975,			-- to make sure the file won’t go over the target file size, set it to 1 if you don’t care
+@@ -14,7 +20,7 @@ local options = {
+     libvpx_options = "--ovcopts-add=cpu-used=0,auto-alt-ref=1,lag-in-frames=25,quality=good",
+     libvpx_vp9_options = "",
+     legacy_yad = false,				-- if you don’t want to upgrade to at least yad 0.18
+-    libvpx_fps = "--oautofps",			-- --ofps=24000/1001 for example
++    libvpx_fps = "",			-- --ofps=24000/1001 for example
+     audio_bitrate = 112,			-- mpv default, in kbps
+ }
+ 
+@@ -247,12 +253,12 @@ function encode(enc)
+     if string.len(vf) > 0 then
+         vf = vf .. ","
+     end
+-    local sub_file_table = mp.get_property_native("options/sub-file")
++    local sub_file_table = mp.get_property_native("options/sub-files")
+     local sub_file = ""
+     for index, param in pairs(sub_file_table) do
+         sub_file = sub_file .. " --sub-file='" .. string.gsub(tostring(param), "'", "'\\''") .. "'"
+     end
+-    local audio_file_table = mp.get_property_native("options/audio-file")
++    local audio_file_table = mp.get_property_native("options/audio-files")
+     local audio_file = ""
+     for index, param in pairs(audio_file_table) do
+         audio_file = audio_file .. " --audio-file='" .. string.gsub(tostring(param), "'", "'\\''") .. "'"
+@@ -354,9 +360,9 @@ function encode(enc)
+     if ovc == "gif" then
+         full_command = full_command .. ' --vf-add=lavfi=graph=\\"framestep=' .. framestep .. '\\" && convert ' 
+         .. tmpfolder .. '/*.png -set delay ' .. delay .. ' -loop 0 -fuzz ' .. fuzz .. '% ' .. dither .. ' -layers optimize '
+-        .. full_output_path .. ' && rm -rf ' .. tmpfolder .. ' && notify-send "Gif done") & disown'
++        .. full_output_path .. ' && rm -rf ' .. tmpfolder .. ' && ' .. notify_send_exe .. ' "Gif done") & disown'
+     else
+-        full_command = full_command .. ' && notify-send "Encoding done"; mkvpropedit '
++        full_command = full_command .. ' && ' .. notify_send_exe .. ' "Encoding done"; ' .. mkvpropedit_exe .. ' '
+         .. full_output_path .. ' -s title="' .. metadata_title .. '") & disown'
+     end
+     
+@@ -409,7 +415,7 @@ function encode_copy(enc)
+     sep = ",+"
+     
+     if enc then
+-        local command = "mkvmerge '" .. video .. "' " .. mkvmerge_parts .. " -o " .. full_output_path
++        local command = mkvmerge_exe .. " '" .. video .. "' " .. mkvmerge_parts .. " -o " .. full_output_path
+         msg.info(command)
+         os.execute(command)
+         clear()
+@@ -508,7 +514,7 @@ function call_gui ()
+     end
+     
+     
+-    local yad_command = [[LC_NUMERIC=C yad --title="Convert Script" --center --form --fixed --always-print-result \
++    local yad_command = [[LC_NUMERIC=C ]] .. yad_exe .. [[ --title="Convert Script" --center --form --fixed --always-print-result \
+     --name "convert script" --class "Convert Script" --field="Resize to height:NUM" "]] .. scale_sav		--yad_table 1
+     .. [[" --field="Resize to width instead:CHK" ]] .. resize_to_width_instead .. " "				--yad_table 2
+     if options.legacy_yad then
+@@ -524,7 +530,7 @@ function call_gui ()
+         yad_command = yad_command
+         .. [[--field="2pass:CHK" "false" ]]									--yad_table 5
+         .. [[--field="Encode options::CBE" '! --ovcopts=b=2000,cpu-used=0,auto-alt-ref=1,lag-in-frames=25,quality=good,threads=4' ]]	--yad_table 6
+-        .. [[--field="Output format::CBE" ' --ovc=libx264! --oautofps --of=webm --ovc=libvpx' ]]		
++        .. [[--field="Output format::CBE" ' --ovc=libx264! --of=webm --ovc=libvpx' ]]
+         .. [[--field="Simple:FBTN" 'bash -c "echo \"simple\" && kill -s SIGUSR1 \"$YAD_PID\""' ]]
+         advanced = true
+     else
+@@ -734,4 +740,4 @@ mp.set_key_bindings({
+ 
+ mp.add_key_binding("alt+w", "convert_script", convert_script_hotkey_call)
+ 
+-mp.register_event("tick", tick)
+\ No newline at end of file
++mp.register_event("tick", tick)
diff --git a/pkgs/by-name/mp/mpv/scripts/cutter.nix b/pkgs/by-name/mp/mpv/scripts/cutter.nix
new file mode 100644
index 000000000000..1cc12415f834
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/cutter.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  makeWrapper,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "video-cutter";
+  version = "0-unstable-2023-11-10";
+
+  src = fetchFromGitHub {
+    owner = "rushmj";
+    repo = "mpv-video-cutter";
+    rev = "01a0396c075d5f8bbd1de5b571e6231f8899ab65";
+    sha256 = "sha256-veoRFzUCRH8TrvR7x+WWoycpDyxqrJZ/bnp61dVc0pE=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  nativeBuildInputs = [ makeWrapper ];
+
+  postPatch = ''
+    substituteInPlace cutter.lua \
+      --replace-fail '~/.config/mpv/scripts/c_concat.sh' '${placeholder "out"}/share/mpv/scripts/c_concat.sh'
+
+    # needs to be ran separately so that we can replace everything, and not every single mention explicitly
+    # original script places them in the scripts folder, just spawning unnecessary errors
+    # i know that hardcoding .config and especially the .mpv directory isn't best practice, but I didn't want to deviate too much from upstream
+    substituteInPlace cutter.lua \
+      --replace-fail '~/.config/mpv/scripts' "''${XDG_CONFIG_HOME:-~/.config}/mpv/cutter"
+  '';
+
+  passthru.scriptName = "cutter.lua";
+  extraScriptsToCopy = [ "c_concat.sh" ];
+
+  postInstall = ''
+    wrapProgram $out/share/mpv/scripts/c_concat.sh \
+      --run "mkdir -p ~/.config/mpv/cutter/"
+  '';
+
+  meta = {
+    description = "Cut videos and concat them automatically";
+    homepage = "https://github.com/rushmj/mpv-video-cutter";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/dynamic-crop.nix b/pkgs/by-name/mp/mpv/scripts/dynamic-crop.nix
new file mode 100644
index 000000000000..8f33f5db9066
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/dynamic-crop.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+buildLua {
+  pname = "dynamic-crop";
+
+  version = "0-unstable-2024-09-14";
+  src = fetchFromGitHub {
+    owner = "Ashyni";
+    repo = "mpv-scripts";
+    rev = "d3f5685f5209ae548f8398b21d4dcbbea766d076";
+    hash = "sha256-9v8ZsBj9F5Odhfo/iWGA3Ak/+gFrbe0FldrTyCKF6tk=";
+  };
+  passthru.scriptName = "dynamic-crop.lua";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = ''Script to "cropping" dynamically, hard-coded black bars detected with lavfi-cropdetect filter for Ultra Wide Screen or any screen (Smartphone/Tablet)'';
+    homepage = "https://github.com/Ashyni/mpv-scripts";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.iynaix ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/easycrop.nix b/pkgs/by-name/mp/mpv/scripts/easycrop.nix
new file mode 100644
index 000000000000..1ed3d648cb2d
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/easycrop.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "easycrop";
+  version = "0-unstable-2018-01-24";
+
+  src = fetchFromGitHub {
+    owner = "aidanholm";
+    repo = "mpv-easycrop";
+    rev = "b8a67bb9039e19dec54d92ea57076c0c98e981aa";
+    hash = "sha256-VRQP8j/Z/OvVqrEpvWcLmJFotxbTRynHoqvfIQIQmqY=";
+  };
+
+  scriptPath = "easycrop.lua";
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Manually crop videos during playback in mpv";
+    longDescription = ''
+      A simple mpv script for manually cropping videos with ease.
+
+      - Works during video playback
+      - No need to re-encode or modify video files
+
+      Press "c" to begin cropping. Click at one corner of the desired
+      cropping rectangle, and click a second time at the opposite
+      corner; the video will be cropped immediately. Pressing "c" again
+      will undo the current crop.
+
+      If you wish to use a key other than "c" to crop, the keybind
+      `easy_crop` can be changed.
+    '';
+    homepage = "https://github.com/aidanholm/mpv-easycrop";
+    license = lib.licenses.gpl3;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ RossSmyth ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/eisa01.nix b/pkgs/by-name/mp/mpv/scripts/eisa01.nix
new file mode 100644
index 000000000000..47721d5bf6c0
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/eisa01.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+  xclip,
+}:
+
+let
+  mkScript =
+    pname: args:
+    let
+      self = {
+        inherit pname;
+        version = "25-09-2023-unstable-2025-06-21";
+
+        src = fetchFromGitHub {
+          owner = "Eisa01";
+          repo = "mpv-scripts";
+          rev = "b9e63743a858766c9cc7a801d77313b0cecdb049";
+          hash = "sha256-ohUZH6m+5Sk3VKi9qqEgwhgn2DMOFIvvC41pMkV6oPw=";
+          # avoid downloading screenshots and videos
+          sparseCheckout = [
+            "scripts/"
+            "script-opts/"
+          ];
+        };
+        passthru.updateScript = unstableGitUpdater { };
+
+        meta = {
+          homepage = "https://github.com/Eisa01/mpv-scripts";
+          license = lib.licenses.bsd2;
+        };
+
+        # Sadly needed to make `common-updaters` work here
+        pos = builtins.unsafeGetAttrPos "version" self;
+      };
+    in
+    buildLua (lib.attrsets.recursiveUpdate self args);
+in
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
+
+    # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
+    smart-copy-paste-2 = {
+      scriptPath = "scripts/SmartCopyPaste_II.lua";
+      prePatch = ''
+        substituteInPlace $scriptPath --replace-fail 'xclip' "${lib.getExe xclip}"
+      '';
+
+      meta = {
+        description = "Smart copy paste with logging and clipboard support";
+        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+      };
+    };
+
+    simplebookmark = {
+      scriptPath = "scripts/SimpleBookmark.lua";
+      meta = {
+        description = "Simple bookmarks script based on assigning keys";
+        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+      };
+    };
+
+    simplehistory = {
+      scriptPath = "scripts/SimpleHistory.lua";
+      meta = {
+        description = "Store videos in a history file, continue watching your last played or resume previously played videos, manage and play from your history, and more";
+        maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+      };
+    };
+
+    smartskip = {
+      scriptPath = "scripts/SmartSkip.lua";
+      meta = {
+        description = "Automatically or manually skip opening, intro, outro, and preview";
+        maintainers = with lib.maintainers; [ iynaix ];
+      };
+    };
+
+    undoredo = {
+      scriptPath = "scripts/UndoRedo.lua";
+      meta = {
+        description = "Undo / redo any accidental time jumps";
+        maintainers = with lib.maintainers; [ iynaix ];
+      };
+    };
+  }
+)
diff --git a/pkgs/by-name/mp/mpv/scripts/evafast.nix b/pkgs/by-name/mp/mpv/scripts/evafast.nix
new file mode 100644
index 000000000000..0663edf0bd71
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/evafast.nix
@@ -0,0 +1,28 @@
+{
+  fetchFromGitHub,
+  buildLua,
+  lib,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "evafast";
+  version = "0-unstable-2024-02-09";
+
+  src = fetchFromGitHub {
+    owner = "po5";
+    repo = "evafast";
+    rev = "92af3e2e1c756ce83f9d0129c780caeef1131a0b";
+    hash = "sha256-BGWD2XwVu8zOSiDJ+9oWi8aPN2Wkw0Y0gF58X4f+tdI=";
+  };
+
+  # Drop the `branch` parameter once upstream merges `rewrite` back into `master`
+  passthru.updateScript = unstableGitUpdater { branch = "rewrite"; };
+
+  meta = {
+    description = "Seeking and hybrid fastforwarding like VHS";
+    homepage = "https://github.com/po5/evafast";
+    license = lib.licenses.unfree; # no license; see https://github.com/po5/evafast/issues/15
+    maintainers = with lib.maintainers; [ purrpurrn ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/inhibit-gnome.nix b/pkgs/by-name/mp/mpv/scripts/inhibit-gnome.nix
new file mode 100644
index 000000000000..984e0e79ca5b
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/inhibit-gnome.nix
@@ -0,0 +1,43 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  pkg-config,
+  dbus,
+  mpv-unwrapped,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mpv-inhibit-gnome";
+  version = "0.1.3";
+
+  src = fetchFromGitHub {
+    owner = "Guldoman";
+    repo = "mpv_inhibit_gnome";
+    rev = "v${version}";
+    hash = "sha256-LSGg5gAQE2JpepBqhz6D6d3NlqYaU4bjvYf1F+oLphQ=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    dbus
+    mpv-unwrapped
+  ];
+
+  passthru.scriptName = "mpv_inhibit_gnome.so";
+
+  installPhase = ''
+    install -D ./lib/mpv_inhibit_gnome.so $out/share/mpv/scripts/mpv_inhibit_gnome.so
+  '';
+
+  meta = {
+    description = "This mpv plugin prevents screen blanking in GNOME";
+    homepage = "https://github.com/Guldoman/mpv_inhibit_gnome";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ myaats ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/manga-reader.nix b/pkgs/by-name/mp/mpv/scripts/manga-reader.nix
new file mode 100644
index 000000000000..20331bd190c7
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/manga-reader.nix
@@ -0,0 +1,29 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "manga-reader";
+
+  version = "0-unstable-2025-07-15";
+  src = fetchFromGitHub {
+    owner = "Dudemanguy";
+    repo = "mpv-manga-reader";
+    rev = "bb4ec1208feb440ce430f0963373ab2db5b7d743";
+    hash = "sha256-Zz2rPnnQHz2BqCM3jEJD/FuFLKtiNGWvAZpiH7jyLmo=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Manga reading script for mpv";
+    longDescription = ''
+      mpv-manga-reader is a script aimed at making mpv a usable manga reader.
+    '';
+    homepage = "https://github.com/Dudemanguy/mpv-manga-reader";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ idlip ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/memo.nix b/pkgs/by-name/mp/mpv/scripts/memo.nix
new file mode 100644
index 000000000000..5bbf3e1bf7e7
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/memo.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  buildLua,
+  lib,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "memo";
+  version = "0-unstable-2024-09-03";
+
+  src = fetchFromGitHub {
+    owner = "po5";
+    repo = "memo";
+    rev = "e0624611438b2e19ef4b7e24f53461c9d0304b07";
+    hash = "sha256-6+fI3TdBDfKcozxLcsykavgi17ywqRRhyiMK7PgAzGs=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Recent files menu for mpv";
+    homepage = "https://github.com/po5/memo";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ purrpurrn ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix b/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
new file mode 100644
index 000000000000..91c05d7012ae
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/modernx-zydezu.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  makeFontsConf,
+  nix-update-script,
+}:
+buildLua (finalAttrs: {
+  pname = "modernx-zydezu";
+  version = "0.4.4";
+
+  scriptPath = "modernx.lua";
+  src = fetchFromGitHub {
+    owner = "zydezu";
+    repo = "ModernX";
+    rev = finalAttrs.version;
+    hash = "sha256-s+TEHh4Oy6aWcmo4uc/vfVSVmBEA6fbKDqytsTrgqgQ=";
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/fonts
+    cp -r *.ttf $out/share/fonts
+  '';
+  passthru.extraWrapperArgs = [
+    "--set"
+    "FONTCONFIG_FILE"
+    (toString (makeFontsConf {
+      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
+    }))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern OSC UI replacement for MPV that retains the functionality of the default OSC";
+    changelog = "https://github.com/zydezu/ModernX/releases/tag/${finalAttrs.version}";
+    homepage = "https://github.com/zydezu/ModernX";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [
+      luftmensch-luftmensch
+      Guanran928
+    ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/modernx.nix b/pkgs/by-name/mp/mpv/scripts/modernx.nix
new file mode 100644
index 000000000000..a5ae4e7b3c6f
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/modernx.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  makeFontsConf,
+  nix-update-script,
+}:
+buildLua (finalAttrs: {
+  pname = "modernx";
+  version = "0.6.1";
+
+  scriptPath = "modernx.lua";
+  src = fetchFromGitHub {
+    owner = "cyl0";
+    repo = "ModernX";
+    rev = finalAttrs.version;
+    hash = "sha256-q7DwyfmOIM7K1L7vvCpq1EM0RVpt9E/drhAa9rLYb1k=";
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/fonts
+    cp -r *.ttf $out/share/fonts
+  '';
+  passthru.extraWrapperArgs = [
+    "--set"
+    "FONTCONFIG_FILE"
+    (toString (makeFontsConf {
+      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
+    }))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Modern OSC UI replacement for MPV that retains the functionality of the default OSC";
+    homepage = "https://github.com/cyl0/ModernX";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ Guanran928 ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/modernz.nix b/pkgs/by-name/mp/mpv/scripts/modernz.nix
new file mode 100644
index 000000000000..357736724488
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/modernz.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  makeFontsConf,
+  nix-update-script,
+}:
+buildLua (finalAttrs: {
+  pname = "modernz";
+  version = "0.2.8";
+
+  scriptPath = "modernz.lua";
+  src = fetchFromGitHub {
+    owner = "Samillion";
+    repo = "ModernZ";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-pQttcfCaw9K8BD/T2CZdRAb9QEFobyeUj/KmNStgzEg=";
+  };
+
+  postInstall = ''
+    install -Dt $out/share/fonts *.ttf
+  '';
+
+  passthru.extraWrapperArgs = [
+    "--set"
+    "FONTCONFIG_FILE"
+    (toString (makeFontsConf {
+      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
+    }))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Sleek and modern OSC for mpv designed to enhance functionality by adding more features, all while preserving the core standards of mpv's OSC";
+    homepage = "https://github.com/Samillion/ModernZ";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ Guanran928 ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/mpris.nix b/pkgs/by-name/mp/mpv/scripts/mpris.nix
new file mode 100644
index 000000000000..7d488c7e66fd
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpris.nix
@@ -0,0 +1,51 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  gitUpdater,
+  pkg-config,
+  glib,
+  mpv-unwrapped,
+  ffmpeg,
+}:
+
+stdenv.mkDerivation rec {
+  pname = "mpv-mpris";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "hoyon";
+    repo = "mpv-mpris";
+    rev = version;
+    hash = "sha256-vZIO6ILatIWa9nJYOp4AMKwvaZLahqYWRLMDOizyBI0=";
+  };
+  passthru.updateScript = gitUpdater { };
+
+  nativeBuildInputs = [ pkg-config ];
+
+  buildInputs = [
+    glib
+    mpv-unwrapped
+    ffmpeg
+  ];
+
+  postPatch = ''
+    substituteInPlace Makefile --replace-fail 'PKG_CONFIG =' 'PKG_CONFIG ?='
+  '';
+
+  installFlags = [ "SCRIPTS_DIR=${placeholder "out"}/share/mpv/scripts" ];
+
+  # Otherwise, the shared object isn't `strip`ped. See:
+  # https://discourse.nixos.org/t/debug-why-a-derivation-has-a-reference-to-gcc/7009
+  stripDebugList = [ "share/mpv/scripts" ];
+  passthru.scriptName = "mpris.so";
+
+  meta = {
+    description = "MPRIS plugin for mpv";
+    homepage = "https://github.com/hoyon/mpv-mpris";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.linux;
+    maintainers = with lib.maintainers; [ ajs124 ];
+    changelog = "https://github.com/hoyon/mpv-mpris/releases/tag/${version}";
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
new file mode 100644
index 000000000000..6c148bb84f11
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-cheatsheet.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  nodePackages,
+  stdenvNoCC,
+}:
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "mpv-cheatsheet";
+  version = "0.30.0.2";
+
+  src = fetchFromGitHub {
+    owner = "ento";
+    repo = "mpv-cheatsheet";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-MWK0CYto3zgn3fivmL43tvgZn6XrjPxKLp0lgTFdplM=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  nativeBuildInputs = [ nodePackages.browserify ];
+
+  buildPhase = ''
+    runHook preBuild
+
+    make dist/${finalAttrs.passthru.scriptName}
+
+    runHook postBuild
+  '';
+
+  installPhase = ''
+    runHook preInstall
+
+    install -D dist/${finalAttrs.passthru.scriptName} $out/share/mpv/scripts/${finalAttrs.passthru.scriptName}
+
+    runHook postInstall
+  '';
+
+  passthru.scriptName = "cheatsheet.js";
+
+  meta = {
+    description = "mpv script for looking up keyboard shortcuts";
+    homepage = "https://github.com/ento/mpv-cheatsheet";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ ambroisie ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-discord.nix b/pkgs/by-name/mp/mpv/scripts/mpv-discord.nix
new file mode 100644
index 000000000000..58d4940f548b
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-discord.nix
@@ -0,0 +1,44 @@
+{
+  fetchFromGitHub,
+  buildGoModule,
+  buildLua,
+  lib,
+}:
+let
+  version = "1.6.1";
+
+  src = fetchFromGitHub {
+    owner = "tnychn";
+    repo = "mpv-discord";
+    rev = "v${version}";
+    hash = "sha256-P1UaXGboOiqrXapfLzJI6IT3esNtflkQkcNXt4Umukc=";
+  };
+
+  core = buildGoModule {
+    name = "mpv-discord-core";
+    inherit version;
+
+    src = "${src}/mpv-discord";
+
+    vendorHash = "sha256-xe1jyWFQUD+Z4qBAVQ0SBY0gdxmi5XG9t29n3f/WKDs=";
+  };
+in
+buildLua {
+  pname = "mpv-discord";
+  inherit version src;
+
+  scriptPath = "scripts/discord.lua";
+
+  postInstall = ''
+    substituteInPlace $out/share/mpv/scripts/discord.lua \
+      --replace-fail 'binary_path = ""' 'binary_path = "${core}/bin/mpv-discord"'
+  '';
+
+  meta = {
+    description = "Cross-platform Discord Rich Presence integration for mpv with no external dependencies";
+    homepage = "https://github.com/tnychn/mpv-discord";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ bddvlpr ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-gallery-view.nix b/pkgs/by-name/mp/mpv/scripts/mpv-gallery-view.nix
new file mode 100644
index 000000000000..d62f03b83267
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-gallery-view.nix
@@ -0,0 +1,77 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+  extraThumbgens ? 0,
+}:
+let
+  zeroPad =
+    num: width:
+    let
+      len = builtins.stringLength (toString num);
+      padLen = lib.max 0 (width - len);
+      padding = lib.concatStrings (builtins.genList (_: "0") padLen);
+    in
+    "${padding}${toString num}";
+  width = builtins.stringLength (toString extraThumbgens);
+  extraThumbgenScripts = builtins.genList (
+    i: "gallery-thumbgen.${zeroPad (i + 1) width}.lua"
+  ) extraThumbgens;
+in
+buildLua (finalAttrs: {
+  pname = "mpv-gallery-view";
+  version = "0-unstable-2024-09-27";
+
+  src = fetchFromGitHub {
+    owner = "occivink";
+    repo = "mpv-gallery-view";
+    rev = "4a8e664d52679fff3f05f29aa7a54b86150704bc";
+    hash = "sha256-u4PQtTKdE357G1X+Ag0Dexd/jhmZVsAXxdUgEp8bMPw=";
+  };
+
+  postPatch = ''
+    substituteInPlace \
+      scripts/contact-sheet.lua \
+      scripts/playlist-view.lua \
+      --replace-fail "~~/script-modules/?.lua;" "$out/share/mpv/script-modules/?.lua;"
+  '';
+
+  dontFixup = true;
+
+  installPhase = ''
+    runHook preInstall
+
+    install -Dm444 -t $out/share/mpv/scripts scripts/*.lua
+    install -Dm444 -t $out/share/mpv/script-modules script-modules/*.lua
+
+    for thumbgen in ${lib.escapeShellArgs extraThumbgenScripts}; do
+      ln -s $out/share/mpv/scripts/gallery-thumbgen.lua $out/share/mpv/scripts/"$thumbgen"
+    done
+
+    runHook postInstall
+  '';
+
+  scriptPath = "playlist-view.lua";
+  extraScripts = [
+    "contact-sheet.lua"
+    "gallery-thumbgen.lua"
+  ]
+  ++ extraThumbgenScripts;
+
+  passthru = {
+    updateScript = unstableGitUpdater { };
+    extraWrapperArgs = map (script: [
+      "--add-flags"
+      "--script=${finalAttrs.finalPackage}/share/mpv/scripts/${script}"
+    ]) finalAttrs.extraScripts;
+  };
+
+  meta = {
+    description = "Gallery-view scripts for mpv";
+    homepage = "https://github.com/occivink/mpv-gallery-view";
+    platforms = lib.platforms.all;
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ musjj ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-image-viewer.nix b/pkgs/by-name/mp/mpv/scripts/mpv-image-viewer.nix
new file mode 100644
index 000000000000..a0a3dc97e7cd
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-image-viewer.nix
@@ -0,0 +1,58 @@
+{
+  buildLua,
+  fetchFromGitHub,
+  lib,
+  unstableGitUpdater,
+}:
+let
+  mkScript =
+    pname: args:
+    let
+      self = {
+        inherit pname;
+        version = "0-unstable-2024-11-23";
+        src = fetchFromGitHub {
+          owner = "occivink";
+          repo = "mpv-image-viewer";
+          rev = "128b498e3e57a14deea5ca9bbf662f8c1ca79e8d";
+          hash = "sha256-VwIL1529CW9MLK4N9jHHddSSZD5RsJ5bWGWqGJ751C0=";
+        };
+
+        sourceRoot = "${self.src.name}/scripts";
+
+        passthru = {
+          updateScript = unstableGitUpdater { };
+        };
+
+        meta = {
+          description = "Configuration, scripts and tips for using mpv as an image viewer";
+          longDescription = ''
+            ${pname} is a component of mpv-image-viewer.
+
+            mpv-image-viewer aggregates configurations, scripts and tips for using
+            mpv as an image viewer. The affectionate nickname mvi is given to mpv in
+            such case.
+
+            Each mpv-image-viewer script can be used on its own without depending on
+            any of the others. Refer to the README and script-opts/ directory for
+            additional configuration tips or examples.
+          '';
+          homepage = "https://github.com/occivink/mpv-image-viewer";
+          license = lib.licenses.unlicense;
+          maintainers = with lib.maintainers; [ colinsane ];
+        };
+      };
+    in
+    buildLua (lib.attrsets.recursiveUpdate self args);
+in
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
+    detect-image.meta.description = "Allows you to run specific commands when images are being displayed. Does not do anything by default, needs to be configured through detect_image.conf";
+    equalizer = { };
+    freeze-window.meta.description = "By default, mpv automatically resizes the window when the current file changes to fit its size. This script freezes the window so that this does not happen. There is no configuration";
+    image-positioning.meta.description = "Adds several high-level commands to zoom and pan";
+    minimap.meta.description = "Adds a minimap that displays the position of the image relative to the view";
+    ruler.meta.description = "Adds a ruler command that lets you measure positions, distances and angles in the image. Can be configured through ruler.conf";
+    status-line.meta.description = "Adds a status line that can show different properties in the corner of the window. By default it shows filename [positon/total] in the bottom left";
+  }
+)
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-notify-send.nix b/pkgs/by-name/mp/mpv/scripts/mpv-notify-send.nix
new file mode 100644
index 000000000000..024932cc0434
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-notify-send.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  libnotify,
+}:
+
+buildLua {
+  pname = "mpv-notify-send";
+  version = "0-unstable-2024-07-11";
+
+  src = fetchFromGitHub {
+    owner = "Parranoh";
+    repo = "mpv-notify-send";
+    rev = "d98d9fe566b222c5b909e3905e9e201eaec34959";
+    hash = "sha256-H8WIKfQnle27eiwnz2sxC8D1EwQplY4N7Qg5+c1e/uU=";
+  };
+
+  passthru.extraWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ libnotify ])
+  ];
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Lua script for mpv to send notifications with notify-send";
+    homepage = "https://github.com/Parranoh/mpv-notify-send";
+    license = lib.licenses.wtfpl;
+    maintainers = with lib.maintainers; [ r3n3gad3p3arl ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-osc-modern.nix b/pkgs/by-name/mp/mpv/scripts/mpv-osc-modern.nix
new file mode 100644
index 000000000000..89231e405a1f
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-osc-modern.nix
@@ -0,0 +1,40 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  makeFontsConf,
+  nix-update-script,
+}:
+buildLua (finalAttrs: {
+  pname = "mpv-osc-modern";
+  version = "1.1.1";
+
+  scriptPath = "modern.lua";
+  src = fetchFromGitHub {
+    owner = "maoiscat";
+    repo = "mpv-osc-modern";
+    rev = "v${finalAttrs.version}";
+    hash = "sha256-RMUy8UpSRSCEPAbnGLpJ2NjDsDdkjq8cNsdGwsQ5ANU=";
+  };
+
+  postInstall = ''
+    mkdir -p $out/share/fonts
+    cp -r *.ttf $out/share/fonts
+  '';
+  passthru.extraWrapperArgs = [
+    "--set"
+    "FONTCONFIG_FILE"
+    (toString (makeFontsConf {
+      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
+    }))
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Another MPV OSC Script";
+    homepage = "https://github.com/maoiscat/mpv-osc-modern";
+    license = lib.licenses.lgpl21Plus;
+    maintainers = with lib.maintainers; [ Guanran928 ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix b/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
new file mode 100644
index 000000000000..fe8908ba09d3
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-osc-tethys.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+}:
+buildLua (finalAttrs: {
+  pname = "mpv-osc-tethys";
+  version = "0-unstable-2024-08-19";
+
+  scriptPath = "osc_tethys.lua";
+  extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
+  extraScriptsToLoad = [ "mpv_thumbnail_script_server.lua" ];
+
+  src = fetchFromGitHub {
+    owner = "Zren";
+    repo = "mpv-osc-tethys";
+    rev = "c4167f88a0e9944738419e90a71f1f80fba39ccb";
+    hash = "sha256-eAY+ZUuOxPJiNCuL7lqMBU4iURCMz12LQdfaYj4WFQc=";
+  };
+
+  meta = {
+    description = "OSC UI replacement for MPV with icons from the bomi video player";
+    homepage = "https://github.com/Zren/mpv-osc-tethys";
+    license = lib.licenses.unfree; # no license specified
+    maintainers = with lib.maintainers; [ luftmensch-luftmensch ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix b/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix
new file mode 100644
index 000000000000..6c333dc56c08
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-playlistmanager.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  yt-dlp,
+}:
+
+buildLua {
+  pname = "mpv-playlistmanager";
+  version = "0-unstable-2025-12-17";
+
+  src = fetchFromGitHub {
+    owner = "jonniek";
+    repo = "mpv-playlistmanager";
+    rev = "75caa611c9dab164e74a04a62abfbf508e51d71e";
+    hash = "sha256-wSyxcR+qIWozbDjrZT+B6SgFaigSWofExdsZ2fF7/uY=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  postPatch = ''
+    substituteInPlace playlistmanager.lua \
+      --replace-fail 'youtube_dl_executable = "yt-dlp",' \
+      'youtube_dl_executable = "${lib.getExe yt-dlp}"',
+  '';
+
+  meta = {
+    description = "Mpv lua script to create and manage playlists";
+    homepage = "https://github.com/jonniek/mpv-playlistmanager";
+    license = lib.licenses.unlicense;
+    maintainers = with lib.maintainers; [ lunik1 ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-slicing.nix b/pkgs/by-name/mp/mpv/scripts/mpv-slicing.nix
new file mode 100644
index 000000000000..c46388f7ebea
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-slicing.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  ffmpeg,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "mpv-slicing";
+  version = "0-unstable-2017-11-25";
+
+  src = fetchFromGitHub {
+    owner = "Kagami";
+    repo = "mpv_slicing";
+    rev = "d09c11227704c8d5bdaa2c799ef64dce881c63a7";
+    hash = "sha256-MKoM0f74/XoctiHQVOB3LzFWtJXpsREfQh5icaebCJo=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  postPatch = ''
+    substituteInPlace slicing.lua \
+        --replace-fail ffmpeg ${lib.getExe ffmpeg}
+  '';
+
+  passthru.scriptName = "slicing.lua";
+
+  meta = {
+    description = "Lua script to cut fragments of the video in uncompressed RGB format";
+    homepage = "https://github.com/Kagami/mpv_slicing";
+    license = lib.licenses.cc0;
+    maintainers = with lib.maintainers; [ tomasajt ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix b/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix
new file mode 100644
index 000000000000..2e73d31c2bc0
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-subtitle-lines.nix
@@ -0,0 +1,27 @@
+{
+  fetchFromGitHub,
+  buildLua,
+  lib,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "mpv-subtitle-lines";
+  version = "0-unstable-2024-05-19";
+
+  src = fetchFromGitHub {
+    owner = "christoph-heinrich";
+    repo = "mpv-subtitle-lines";
+    rev = "f0a85c7ba3370b490c46a77dcb2e212c0b149a50";
+    hash = "sha256-m9LHIz/hAOEq0DzHY3Jd1LM1cfxZng6Iaqrug1PfnAE=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "List and search subtitle lines of the selected subtitle track";
+    homepage = "https://github.com/christoph-heinrich/mpv-subtitle-lines";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ purrpurrn ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
new file mode 100644
index 000000000000..8913b7621792
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpv-webm.nix
@@ -0,0 +1,35 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  luaPackages,
+  unstableGitUpdater,
+}:
+
+buildLua {
+  pname = "mpv-webm";
+  version = "0-unstable-2025-07-14";
+
+  src = fetchFromGitHub {
+    owner = "ekisu";
+    repo = "mpv-webm";
+    rev = "e15234567d2064791319df1e6193fcb433602d08";
+    hash = "sha256-C1N+fY5Xv6Y6tG3mTdymSlLlLYaA7XUvM0PZtkBTS4k=";
+  };
+  passthru.updateScript = unstableGitUpdater {
+    # only "latest" tag pointing at HEAD
+    hardcodeZeroVersion = true;
+  };
+
+  dontBuild = false;
+  nativeBuildInputs = [ luaPackages.moonscript ];
+  scriptPath = "build/webm.lua";
+
+  meta = {
+    description = "Simple WebM maker for mpv, with no external dependencies";
+    homepage = "https://github.com/ekisu/mpv-webm";
+    license = lib.licenses.mit;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ pbsds ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/mpvacious.nix b/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
new file mode 100644
index 000000000000..a515da1d6fb4
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/mpvacious.nix
@@ -0,0 +1,46 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  gitUpdater,
+  curl,
+  wl-clipboard,
+  xclip,
+}:
+
+buildLua rec {
+  pname = "mpvacious";
+  version = "0.41";
+
+  src = fetchFromGitHub {
+    owner = "Ajatt-Tools";
+    repo = "mpvacious";
+    rev = "v${version}";
+    sha256 = "sha256-bOW9hKDZ+S+/MJmZHN6N5rcZ9h6/s0bSPagYV7Zc2Yo=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  postPatch = ''
+    substituteInPlace utils/forvo.lua \
+      --replace-fail "'curl" "'${lib.getExe curl}"
+    substituteInPlace platform/nix.lua \
+      --replace-fail "'curl" "'${lib.getExe curl}" \
+      --replace-fail "'wl-copy" "'${lib.getExe' wl-clipboard "wl-copy"}" \
+      --replace-fail "'xclip" "'${lib.getExe xclip}"
+  '';
+
+  installPhase = ''
+    runHook preInstall
+    make PREFIX=$out/share/mpv install
+    runHook postInstall
+  '';
+
+  passthru.scriptName = "mpvacious";
+
+  meta = {
+    description = "Adds mpv keybindings to create Anki cards from movies and TV shows";
+    homepage = "https://github.com/Ajatt-Tools/mpvacious";
+    license = lib.licenses.gpl3Plus;
+    maintainers = with lib.maintainers; [ kmicklas ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/occivink.nix b/pkgs/by-name/mp/mpv/scripts/occivink.nix
new file mode 100644
index 000000000000..bcdc723728b2
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/occivink.nix
@@ -0,0 +1,62 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+  ffmpeg,
+}:
+
+let
+  camelToKebab =
+    let
+      inherit (lib.strings) match stringAsChars toLower;
+      isUpper = match "[A-Z]";
+    in
+    stringAsChars (c: if isUpper c != null then "-${toLower c}" else c);
+
+  mkScript =
+    name: args:
+    let
+      self = rec {
+        pname = camelToKebab name;
+        version = "0-unstable-2025-11-01";
+        src = fetchFromGitHub {
+          owner = "occivink";
+          repo = "mpv-scripts";
+          rev = "01f3e99558915bb715b614d7f4b052230360eb21";
+          hash = "sha256-v3TGsCzSg+a1vrOgI5NbTVf8Bh/iMRRgwMy194sNq1Y=";
+        };
+        passthru.updateScript = unstableGitUpdater { };
+
+        scriptPath = "scripts/${pname}.lua";
+
+        meta = {
+          homepage = "https://github.com/occivink/mpv-scripts";
+          license = lib.licenses.unlicense;
+          maintainers = with lib.maintainers; [ nicoo ];
+        };
+
+        # Sadly needed to make `common-updaters` work here
+        pos = builtins.unsafeGetAttrPos "version" self;
+      };
+    in
+    buildLua (lib.attrsets.recursiveUpdate self args);
+in
+lib.recurseIntoAttrs (
+  lib.mapAttrs (name: lib.makeOverridable (mkScript name)) {
+
+    # Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.seekTo ]; }`
+    crop.meta.description = "Crop the current video in a visual manner";
+    seekTo.meta.description = "Mpv script for seeking to a specific position";
+    blacklistExtensions.meta.description = "Automatically remove playlist entries based on their extension";
+
+    encode = {
+      meta.description = "Make an extract of the video currently playing using ffmpeg";
+
+      postPatch = ''
+        substituteInPlace scripts/encode.lua \
+            --replace-fail '"ffmpeg"' '"${lib.getExe ffmpeg}"'
+      '';
+    };
+  }
+)
diff --git a/pkgs/by-name/mp/mpv/scripts/quack.nix b/pkgs/by-name/mp/mpv/scripts/quack.nix
new file mode 100644
index 000000000000..f3226cb744d6
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/quack.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "mpv-quack";
+
+  version = "0-unstable-2020-05-27";
+  src = fetchFromGitHub {
+    owner = "CounterPillow";
+    repo = "mpv-quack";
+    rev = "1c87f36f9726d462dd112188c04be54d85692cf3";
+    hash = "sha256-dEnJbS8RJoAxpKINdoMHN4l7vpEdf7+C5JVWpK0VXMw=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Reduce audio volume after seeking";
+    longDescription = ''
+      quack is an mpv script to temporarily reduce the volume after a seek,
+      in order to avoid loud noises when scrubbing through a movie.
+
+      The volume is linearly increased back up to its original level.
+      Repeated seeks before the transition is done work as well.
+    '';
+    homepage = "https://github.com/CounterPillow/mpv-quack";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nicoo ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/quality-menu.nix b/pkgs/by-name/mp/mpv/scripts/quality-menu.nix
new file mode 100644
index 000000000000..cc40f9802176
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/quality-menu.nix
@@ -0,0 +1,30 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  gitUpdater,
+  oscSupport ? false,
+}:
+
+buildLua rec {
+  pname = "mpv-quality-menu";
+  version = "4.2.1";
+
+  src = fetchFromGitHub {
+    owner = "christoph-heinrich";
+    repo = "mpv-quality-menu";
+    rev = "v${version}";
+    hash = "sha256-W+6OYjh0S7nYrNC/P9sF7t6p1Rt/awOtO865cr6qtR0=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  extraScriptsToCopy = lib.optional oscSupport "quality-menu-osc.lua";
+  extraScriptsToLoad = lib.optional oscSupport "quality-menu-osc.lua";
+
+  meta = {
+    description = "Userscript for MPV that allows you to change youtube video quality (ytdl-format) on the fly";
+    homepage = "https://github.com/christoph-heinrich/mpv-quality-menu";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ lunik1 ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/reload.nix b/pkgs/by-name/mp/mpv/scripts/reload.nix
new file mode 100644
index 000000000000..be5bee75ce22
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/reload.nix
@@ -0,0 +1,31 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "mpv-reload";
+
+  version = "0-unstable-2024-03-22";
+  src = fetchFromGitHub {
+    owner = "4e6";
+    repo = "mpv-reload";
+    rev = "1a6a9383ba1774708fddbd976e7a9b72c3eec938";
+    hash = "sha256-BshxCjec/UNGyiC0/g1Rai2NvG2qOIHXDDEUYwwdij0=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Manual & automatic reloading of videos";
+    longDescription = ''
+      This script adds reloading of videos, automatically on timers (when stuck
+      buffering etc.) or manually on keybinds, to help with cases where a stream
+      is not loading further due to a network or remote issue.
+    '';
+    homepage = "https://github.com/4e6/mpv-reload";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ nicoo ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/simple-mpv-webui.nix b/pkgs/by-name/mp/mpv/scripts/simple-mpv-webui.nix
new file mode 100644
index 000000000000..ff8fd13871e0
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/simple-mpv-webui.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  gitUpdater,
+}:
+buildLua rec {
+  pname = "simple-mpv-ui";
+  version = "3.0.0";
+
+  src = fetchFromGitHub {
+    owner = "open-dynaMIX";
+    repo = "simple-mpv-webui";
+    rev = "v${version}";
+    hash = "sha256-I8lwpo3Hfpy3UnPMmHEJCdArVQnNL245NkxsYVmnMF0=";
+    sparseCheckout = [
+      "main.lua"
+      "webui-page"
+    ];
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  postInstall = ''
+    rm -f $out/share/mpv/scripts/webui/setup.cfg
+  '';
+
+  scriptPath = ".";
+  passthru.scriptName = "webui";
+
+  meta = {
+    description = "Web based user interface with controls for the mpv mediaplayer";
+    homepage = "https://github.com/open-dynaMIX/simple-mpv-webui";
+    maintainers = with lib.maintainers; [
+      cript0nauta
+      zopieux
+    ];
+    longDescription = ''
+      You can access the webui when accessing http://127.0.0.1:8080 or
+      http://[::1]:8080 in your webbrowser. By default it listens on
+      0.0.0.0:8080 and [::0]:8080
+    '';
+    license = lib.licenses.mit;
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/skipsilence.nix b/pkgs/by-name/mp/mpv/scripts/skipsilence.nix
new file mode 100644
index 000000000000..b872bd8ff478
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/skipsilence.nix
@@ -0,0 +1,27 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+}:
+
+buildLua {
+  pname = "mpv-skipsilence";
+  version = "0-unstable-2025-09-06";
+
+  src = fetchFromGitHub {
+    owner = "ferreum";
+    repo = "mpv-skipsilence";
+    rev = "75e1334e513682f0ece6790c614c1fcbd82257cc";
+    hash = "sha256-XmrVZRJAQctIiuznw/fQzs+9+QKOyTnJI2JOEWBWnVA=";
+  };
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Increase playback speed during silence";
+    homepage = "https://github.com/ferreum/mpv-skipsilence";
+    license = lib.licenses.gpl2Only;
+    maintainers = with lib.maintainers; [ mksafavi ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
new file mode 100644
index 000000000000..6bbc22cd4cd6
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock-minimal.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitea,
+  unstableGitUpdater,
+  curl,
+  coreutils,
+}:
+
+buildLua {
+  pname = "mpv_sponsorblock_minimal";
+  version = "0-unstable-2025-12-21";
+  scriptPath = "sponsorblock_minimal.lua";
+
+  src = fetchFromGitea {
+    domain = "codeberg.org";
+    owner = "jouni";
+    repo = "mpv_sponsorblock_minimal";
+    rev = "8f4b186d6ea46e6fe0e5e94a53dda2f50dceb576";
+    hash = "sha256-21qucigVnEaniQh7BKwFG/PDkwV51q0kzqe0ipVH6qY=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  preInstall = ''
+    substituteInPlace sponsorblock_minimal.lua \
+      --replace-fail "curl" "${lib.getExe curl}" \
+      --replace-fail "sha256sum" "${lib.getExe' coreutils "sha256sum"}"
+  '';
+
+  meta = {
+    description = "Minimal script to skip sponsored segments of YouTube videos";
+    homepage = "https://codeberg.org/jouni/mpv_sponsorblock_minimal";
+    license = lib.licenses.gpl3Only;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ arthsmn ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
new file mode 100644
index 000000000000..b65646c079a5
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/sponsorblock.nix
@@ -0,0 +1,52 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  fetchpatch,
+  python3,
+  nix-update-script,
+}:
+
+# Usage: `pkgs.mpv.override { scripts = [ pkgs.mpvScripts.sponsorblock ]; }`
+buildLua {
+  pname = "mpv_sponsorblock";
+  version = "0-unstable-2023-01-30";
+
+  src = fetchFromGitHub {
+    owner = "po5";
+    repo = "mpv_sponsorblock";
+    rev = "7785c1477103f2fafabfd65fdcf28ef26e6d7f0d";
+    sha256 = "sha256-iUXaTWWFEdxhxClu2NYbQcThlvYty3A2dEYGooeAVAQ=";
+  };
+
+  patches = [
+    # Use XDG_DATA_HOME and XDG_CACHE_HOME if defined for UID and DB
+    # Necessary to avoid sponsorblock to write in the nix store at runtime.
+    # https://github.com/po5/mpv_sponsorblock/pull/17
+    (fetchpatch {
+      url = "https://github.com/po5/mpv_sponsorblock/pull/17/commits/e65b360a7d03a3430b4829e457a6670b2f617b09.patch";
+      sha256 = "00wv0pvbz0dz2ibka66zhl2jk0pil4pyv6ipjfz37i81q6szyhs5";
+    })
+    (fetchpatch {
+      url = "https://github.com/po5/mpv_sponsorblock/pull/17/commits/3832304d959205e99120a14c0560ed3c37104b08.patch";
+      sha256 = "149ffvn714n2m3mqs8mgrbs24bcr74kqfkx7wyql36ndhm88xd2z";
+    })
+  ];
+
+  postPatch = ''
+    substituteInPlace sponsorblock.lua \
+      --replace-fail "python3" "${lib.getExe python3}" \
+      --replace-fail 'mp.find_config_file("scripts")' "\"$out/share/mpv/scripts\""
+  '';
+
+  extraScriptsToCopy = [ "sponsorblock_shared" ];
+
+  passthru.updateScript = nix-update-script { extraArgs = [ "--version=branch" ]; };
+
+  meta = {
+    description = "Script for mpv to skip sponsored segments of YouTube videos";
+    homepage = "https://github.com/po5/mpv_sponsorblock";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ euxane ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/thumbfast.nix b/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
new file mode 100644
index 000000000000..5dd0fc8c673c
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/thumbfast.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  fetchFromGitHub,
+  unstableGitUpdater,
+  buildLua,
+  mpv-unwrapped,
+}:
+
+buildLua {
+  pname = "mpv-thumbfast";
+  version = "0-unstable-2025-02-04";
+
+  src = fetchFromGitHub {
+    owner = "po5";
+    repo = "thumbfast";
+    rev = "9deb0733c4e36938cf90e42ddfb7a19a8b2f4641";
+    hash = "sha256-avG1CRBrs0UM4HcFMUVAQyOtcIFkZ/H+PbjZJKU7o2A=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  passthru.extraWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ mpv-unwrapped ])
+  ];
+
+  meta = {
+    description = "High-performance on-the-fly thumbnailer for mpv";
+    homepage = "https://github.com/po5/thumbfast";
+    license = lib.licenses.mpl20;
+    maintainers = with lib.maintainers; [ apfelkuchen6 ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/thumbnail.nix b/pkgs/by-name/mp/mpv/scripts/thumbnail.nix
new file mode 100644
index 000000000000..33b08d88cfb0
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/thumbnail.nix
@@ -0,0 +1,37 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  gitUpdater,
+  python3,
+}:
+
+buildLua rec {
+  pname = "mpv-thumbnail-script";
+  version = "0.5.4";
+
+  src = fetchFromGitHub {
+    owner = "marzzzello";
+    repo = "mpv_thumbnail_script";
+    rev = version;
+    sha256 = "sha256-nflavx25skLj9kitneL6Uz3zI2DyMMhQC595npofzbQ=";
+  };
+  passthru.updateScript = gitUpdater { };
+
+  nativeBuildInputs = [ python3 ];
+  postPatch = "patchShebangs concat_files.py";
+  dontBuild = false;
+
+  scriptPath = "mpv_thumbnail_script_client_osc.lua";
+  extraScriptsToCopy = [ "mpv_thumbnail_script_server.lua" ];
+  extraScriptsToLoad = [ "mpv_thumbnail_script_server.lua" ];
+
+  meta = {
+    description = "Lua script to show preview thumbnails in mpv's OSC seekbar";
+    homepage = "https://github.com/marzzzello/mpv_thumbnail_script";
+    changelog = "https://github.com/marzzzello/mpv_thumbnail_script/releases/tag/${version}";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ thegu5 ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix b/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
new file mode 100644
index 000000000000..dc8f8f71091f
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/twitch-chat.nix
@@ -0,0 +1,35 @@
+{
+  buildLua,
+  curl,
+  fetchFromGitHub,
+  lib,
+  nix-update-script,
+}:
+buildLua {
+  pname = "twitch-chat";
+  version = "0-unstable-2025-05-15";
+
+  src = fetchFromGitHub {
+    owner = "CrendKing";
+    repo = "mpv-twitch-chat";
+    rev = "4d88ac12c843da0e916b0ed1df4d087a3418501b";
+    hash = "sha256-owU0F976K4CX0kKYoRbdtz/sqCvd8kw2LqItEgY25gE=";
+
+    postFetch = "rm $out/screenshot.webp";
+  };
+
+  scriptPath = ".";
+
+  runtime-dependencies = [ curl ];
+
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--version=branch" ];
+  };
+
+  meta = {
+    description = "Show Twitch chat messages as subtitles when watching Twitch VOD with mpv";
+    homepage = "https://github.com/CrendKing/mpv-twitch-chat";
+    license = lib.licenses.mit;
+    maintainers = [ lib.maintainers.naho ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/uosc.nix b/pkgs/by-name/mp/mpv/scripts/uosc.nix
new file mode 100644
index 000000000000..7ac6405d2147
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/uosc.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  gitUpdater,
+  makeFontsConf,
+  buildLua,
+  buildGoModule,
+}:
+
+buildLua (finalAttrs: {
+  pname = "uosc";
+  version = "5.12.0";
+  scriptPath = "src/uosc";
+
+  src = fetchFromGitHub {
+    owner = "tomasklaen";
+    repo = "uosc";
+    rev = finalAttrs.version;
+    hash = "sha256-vSs6X++WIM9NfTvcsJgwiKmTuU0eu3i3cffsdCVSyV4=";
+  };
+  passthru.updateScript = gitUpdater { };
+
+  tools = buildGoModule {
+    pname = "uosc-bin";
+    inherit (finalAttrs) version src;
+    vendorHash = "sha256-oRXChHeVQj6nXvKOVV125sM8wD33Dxxv0r/S7sl6SxQ=";
+  };
+
+  # the script uses custom "texture" fonts as the background for ui elements.
+  # In order for mpv to find them, we need to adjust the fontconfig search path.
+  postInstall = "cp -r src/fonts $out/share";
+  passthru.extraWrapperArgs = [
+    "--set"
+    "FONTCONFIG_FILE"
+    (toString (makeFontsConf {
+      fontDirectories = [ "${finalAttrs.finalPackage}/share/fonts" ];
+    }))
+    "--set"
+    "MPV_UOSC_ZIGGY"
+    (lib.getExe' finalAttrs.tools "ziggy")
+  ];
+
+  meta = {
+    description = "Feature-rich minimalist proximity-based UI for MPV player";
+    homepage = "https://github.com/tomasklaen/uosc";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ apfelkuchen6 ];
+  };
+})
diff --git a/pkgs/by-name/mp/mpv/scripts/videoclip.nix b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
new file mode 100644
index 000000000000..44643207f144
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/videoclip.nix
@@ -0,0 +1,44 @@
+{
+  lib,
+  fetchFromGitHub,
+  curl,
+  xclip,
+  wl-clipboard,
+  stdenv,
+  buildLua,
+  unstableGitUpdater,
+}:
+buildLua {
+  pname = "videoclip";
+  version = "0-unstable-2025-11-20";
+
+  src = fetchFromGitHub {
+    owner = "Ajatt-Tools";
+    repo = "videoclip";
+    rev = "1c6531b649d3ee526cc7aa360e726aeedf43beb9";
+    hash = "sha256-lBXlvFrDC1Drz5JIiI6488UoFsXz18LAxqRpQmy1G0k=";
+  };
+
+  patchPhase = ''
+    substituteInPlace platform.lua \
+    --replace \'curl\' \'${lib.getExe curl}\' \
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    --replace xclip ${lib.getExe xclip} \
+    --replace wl-copy ${lib.getExe' wl-clipboard "wl-copy"}
+  '';
+
+  scriptPath = ".";
+  passthru.scriptName = "videoclip";
+  passthru.updateScript = unstableGitUpdater {
+    hardcodeZeroVersion = true;
+  };
+
+  meta = {
+    description = "Easily create videoclips with mpv";
+    homepage = "https://github.com/Ajatt-Tools/videoclip";
+    license = lib.licenses.gpl3Plus;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ BatteredBunny ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/visualizer.nix b/pkgs/by-name/mp/mpv/scripts/visualizer.nix
new file mode 100644
index 000000000000..a98fac130d0a
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/visualizer.nix
@@ -0,0 +1,24 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  unstableGitUpdater,
+}:
+buildLua {
+  pname = "visualizer";
+  version = "0-unstable-2025-11-07";
+
+  src = fetchFromGitHub {
+    owner = "mfcc64";
+    repo = "mpv-scripts";
+    rev = "fd73f95c6b642366adf1df8dd4ff998d89d2e13e";
+    sha256 = "+4QV1f+8YffevXNYETHDl4Rwb5cDx+YBbaDk7MscHEU=";
+  };
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Various audio visualization";
+    homepage = "https://github.com/mfcc64/mpv-scripts";
+    maintainers = with lib.maintainers; [ kmein ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/vr-reversal.nix b/pkgs/by-name/mp/mpv/scripts/vr-reversal.nix
new file mode 100644
index 000000000000..49d234b7b641
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/vr-reversal.nix
@@ -0,0 +1,42 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitHub,
+  gitUpdater,
+  ffmpeg,
+}:
+
+stdenvNoCC.mkDerivation rec {
+  pname = "vr-reversal";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "dfaker";
+    repo = "vr-reversal";
+    rev = "v${version}";
+    sha256 = "1wn2ngcvn7wcsl3kmj782x5q9130qw951lj6ilrkafp6q6zscpqr";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  dontBuild = true;
+
+  # reset_rot is only available in ffmpeg 5.0, see 5bcc61ce87922ecccaaa0bd303a7e195929859a8
+  postPatch = lib.optionalString (lib.versionOlder ffmpeg.version "5.0") ''
+    substituteInPlace 360plugin.lua --replace-fail ":reset_rot=1:" ":"
+  '';
+
+  installPhase = ''
+    mkdir -p $out/share/mpv/scripts
+    cp -r 360plugin.lua $out/share/mpv/scripts/
+  '';
+
+  passthru.scriptName = "360plugin.lua";
+
+  meta = {
+    description = "Script for mpv to play VR video with optional saving of head tracking data";
+    homepage = "https://github.com/dfaker/VR-reversal";
+    license = lib.licenses.unlicense;
+    platforms = lib.platforms.all;
+    maintainers = with lib.maintainers; [ schnusch ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix b/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix
new file mode 100644
index 000000000000..64d51a4392bf
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/webtorrent-mpv-hook.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  buildNpmPackage,
+  fetchFromGitHub,
+  gitUpdater,
+  nodejs,
+  cmake,
+  pkg-config,
+  openssl,
+  libdatachannel,
+  plog,
+}:
+
+let
+  # Modified from pkgs/by-name/ht/httptoolkit-server/package.nix
+  nodeDatachannel = buildNpmPackage {
+    pname = "node-datachannel";
+    version = "0.10.1";
+
+    src = fetchFromGitHub {
+      owner = "murat-dogan";
+      repo = "node-datachannel";
+      rev = "refs/tags/v${nodeDatachannel.version}";
+      hash = "sha256-r5tBg645ikIWm+RU7Muw/JYyd7AMpkImD0Xygtm1MUk=";
+    };
+
+    npmFlags = [ "--ignore-scripts" ];
+
+    makeCacheWritable = true;
+
+    npmDepsHash = "sha256-1ZJd0Y45B3CT2YPXDYfCuFMBo5uggWRuDH11eCobyyY=";
+
+    nativeBuildInputs = [
+      cmake
+      pkg-config
+    ];
+
+    buildInputs = [
+      openssl
+      libdatachannel
+      plog
+    ];
+
+    dontUseCmakeConfigure = true;
+
+    env.NIX_CFLAGS_COMPILE = "-I${nodejs}/include/node";
+
+    preBuild = ''
+      # don't use static libs and don't use FetchContent
+      substituteInPlace CMakeLists.txt \
+          --replace-fail 'OPENSSL_USE_STATIC_LIBS TRUE' 'OPENSSL_USE_STATIC_LIBS FALSE' \
+          --replace-fail 'if(NOT libdatachannel)' 'if(false)' \
+          --replace-fail 'datachannel-static' 'datachannel'
+      sed -i '2ifind_package(plog)' CMakeLists.txt
+
+      # don't fetch node headers
+      substituteInPlace node_modules/cmake-js/lib/dist.js \
+          --replace-fail '!this.downloaded' 'false'
+    '';
+
+    installPhase = ''
+      runHook preInstall
+      install -Dm755 build/Release/*.node -t $out/build/Release
+      runHook postInstall
+    '';
+  };
+in
+
+buildNpmPackage rec {
+  pname = "webtorrent-mpv-hook";
+  version = "1.4.4";
+
+  src = fetchFromGitHub {
+    owner = "mrxdst";
+    repo = "webtorrent-mpv-hook";
+    rev = "v${version}";
+    hash = "sha256-qFeQBVPZZFKkxz1fhK3+ah3TPDovklhhQwtv09TiSqo=";
+  };
+  passthru.updateScript = gitUpdater { rev-prefix = "v"; };
+
+  postPatch = ''
+    substituteInPlace src/webtorrent.ts --replace-fail "node_path: 'node'" "node_path: '${lib.getExe nodejs}'"
+    # This executable is just for telling non-Nix users how to install
+    substituteInPlace package.json --replace-fail '"bin": "build/bin.mjs",' ""
+    rm -rf src/bin.ts
+  '';
+
+  npmDepsHash = "sha256-fKzXdbtxC2+63/GZdvPOxvBpQ5rzgvfseigOgpP1n5I=";
+  makeCacheWritable = true;
+  npmFlags = [ "--ignore-scripts" ];
+
+  postConfigure = ''
+    # manually place our prebuilt `node-datachannel` binary into its place, since we used '--ignore-scripts'
+    ln -s ${nodeDatachannel}/build node_modules/node-datachannel/build
+  '';
+  postInstall = ''
+    mkdir -p $out/share/mpv/scripts/
+    ln -s $out/lib/node_modules/webtorrent-mpv-hook/build/webtorrent.js $out/share/mpv/scripts/
+  '';
+  passthru.scriptName = "webtorrent.js";
+
+  meta = {
+    description = "Adds a hook that allows mpv to stream torrents";
+    homepage = "https://github.com/mrxdst/webtorrent-mpv-hook";
+    maintainers = [ lib.maintainers.chuangzhu ];
+    license = lib.licenses.isc;
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix b/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix
new file mode 100644
index 000000000000..d621b92989da
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/youtube-chat.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildLua,
+  fetchFromGitHub,
+  yt-dlp,
+}:
+
+buildLua {
+  pname = "youtube-chat";
+  version = "unstable-2024-06-08";
+
+  src = fetchFromGitHub {
+    owner = "BanchouBoo";
+    repo = "mpv-youtube-chat";
+    rev = "4b8d6d5d3ace40d467bc0ed75f3af2a1aefce161";
+    hash = "sha256-uZC7iDYqLUuXnqSLke4j6rLoufc/vFTE6Ehnpu//dxY=";
+  };
+
+  scriptPath = "youtube-chat";
+
+  installPhase = ''
+    runHook preInstall
+    install -D -t $out/share/mpv/scripts/youtube-chat main.lua
+    runHook postInstall
+  '';
+
+  passthru.extraWrapperArgs = [
+    "--prefix"
+    "PATH"
+    ":"
+    (lib.makeBinPath [ yt-dlp ])
+  ];
+
+  meta = {
+    description = "MPV script to overlay youtube chat on top of a video using yt-dlp";
+    homepage = "https://github.com/BanchouBoo/mpv-youtube-chat";
+    license = lib.licenses.mit;
+    platforms = yt-dlp.meta.platforms;
+    maintainers = with lib.maintainers; [ fliegendewurst ];
+  };
+}
diff --git a/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix b/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix
new file mode 100644
index 000000000000..31a04caf87c6
--- /dev/null
+++ b/pkgs/by-name/mp/mpv/scripts/youtube-upnext.nix
@@ -0,0 +1,33 @@
+{
+  buildLua,
+  fetchFromGitHub,
+  curl,
+  unstableGitUpdater,
+  lib,
+}:
+
+buildLua rec {
+  pname = "youtube-upnext";
+  version = "1.1";
+
+  src = fetchFromGitHub {
+    owner = "cvzi";
+    repo = "mpv-youtube-upnext";
+    rev = "v${version}";
+    hash = "sha256-x9mfyc8JIlOpbSfGEwxXoUtsH0A+K3JPwT/8MHq7ks4=";
+  };
+
+  postPatch = ''
+    substituteInPlace youtube-upnext.lua \
+      --replace-fail '"curl"' '"${lib.getExe curl}"'
+  '';
+
+  passthru.updateScript = unstableGitUpdater { };
+
+  meta = {
+    description = "Userscript that allows you to play 'up next'/recommended youtube videos";
+    homepage = "https://github.com/cvzi/mpv-youtube-upnext";
+    maintainers = with lib.maintainers; [ bddvlpr ];
+    license = lib.licenses.unfree;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d30a39f917b6..a0d909d5c8c6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -11426,14 +11426,7 @@ with pkgs;
     // (config.mplayer or { })
   );
 
-  mpv-unwrapped = callPackage ../applications/video/mpv {
-    stdenv = if stdenv.hostPlatform.isDarwin then swiftPackages.stdenv else stdenv;
-  };
-
-  # Wrap avoiding rebuild
-  mpv = mpv-unwrapped.wrapper { mpv = mpv-unwrapped; };
-
-  mpvScripts = mpv-unwrapped.scripts;
+  mpvScripts = callPackage ../by-name/mp/mpv/scripts.nix { };
 
   mu-repo = python3Packages.callPackage ../applications/misc/mu-repo { };
 
