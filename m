From: "John Rinehart" <johnrichardrinehart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] audacity_4: init at 4.0.0
Date: Thu, 03 Sep 2026 19:02:39 +0000
Message-ID: <559620.patch.203402a339cc@nixpkgs.nixlore.dev>
In-Reply-To: <559620@nixpkgs.nixlore.dev>
References: <559620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559620/commits/203402a339cc6ca4dd2f49fe1dbf6993de5b9c7d
X-GitHub-Login: johnrichardrinehart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Audacity 4 uses Qt 6 and a new build system. Keep Audacity 3 as the unversioned package during the major-version transition.

Use the official source archive because it includes pinned offline sources for sandboxed builds. Resolve supported libraries from nixpkgs.

Disable WebKit in wxWidgets because Audacity links only wxBase.

Assisted-by: OpenAI Codex / GPT-5.6-sol
---
 pkgs/by-name/au/audacity_4/package.nix | 148 +++++++++++++++++++++++++
 1 file changed, 148 insertions(+)
 create mode 100644 pkgs/by-name/au/audacity_4/package.nix

diff --git a/pkgs/by-name/au/audacity_4/package.nix b/pkgs/by-name/au/audacity_4/package.nix
new file mode 100644
index 000000000000..f5e310b3ede1
--- /dev/null
+++ b/pkgs/by-name/au/audacity_4/package.nix
@@ -0,0 +1,148 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+
+  # nativeBuildInputs
+  cmake,
+  git,
+  linuxHeaders,
+  ninja,
+  pkg-config,
+  python3,
+  qt6,
+  wrapGAppsHook3,
+
+  # buildInputs
+  alsa-lib,
+  ffmpeg,
+  flac,
+  freetype,
+  harfbuzz,
+  lame,
+  libjack2,
+  libogg,
+  libopus,
+  libsndfile,
+  libvorbis,
+  mpg123,
+  opusfile,
+  portaudio,
+  pugixml,
+  utf8cpp,
+  wavpack,
+  wxwidgets_3_2,
+  zlib,
+}:
+let
+  wxwidgets = wxwidgets_3_2.override { withWebKit = false; };
+in
+stdenv.mkDerivation (finalAttrs: {
+  pname = "audacity";
+  version = "4.0.0";
+
+  src = fetchurl {
+    url = "https://github.com/audacity/audacity/releases/download/Audacity-${finalAttrs.version}/audacity-sources-${finalAttrs.version}.tar.xz";
+    hash = "sha256-spB2+Z+l0vUi0AHbRyqJbbgfnv/v0VlIyUBXF1OFgFg=";
+  };
+
+  postPatch = lib.optionalString stdenv.hostPlatform.isLinux ''
+    substituteInPlace au3/libraries/au3-files/FileNames.cpp \
+      --replace-fail /usr/include/linux/magic.h ${linuxHeaders}/include/linux/magic.h
+  '';
+
+  nativeBuildInputs = [
+    cmake
+    git
+    ninja
+    pkg-config
+    python3
+    qt6.qttools
+    qt6.wrapQtAppsHook
+    wxwidgets
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    linuxHeaders
+    wrapGAppsHook3
+  ];
+
+  buildInputs = [
+    ffmpeg
+    flac
+    freetype
+    harfbuzz
+    lame
+    libjack2
+    libogg
+    libopus
+    libsndfile
+    libvorbis
+    mpg123
+    opusfile
+    portaudio
+    pugixml
+    qt6.qt5compat
+    qt6.qtbase
+    qt6.qtdeclarative
+    qt6.qtnetworkauth
+    qt6.qtshadertools
+    qt6.qtsvg
+    utf8cpp
+    wavpack
+    wxwidgets
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    alsa-lib
+    qt6.qtwayland
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeFeature "AU4_BUILD_MODE" "release")
+    (lib.cmakeFeature "EXTDEPS_OVERRIDE_ALL" "SYSTEM")
+    (lib.cmakeBool "MUSE_COMPILE_USE_CCACHE" false)
+    (lib.cmakeBool "MUSE_ENABLE_UNIT_TESTS" finalAttrs.finalPackage.doCheck)
+    (lib.cmakeBool "MUSE_MODULE_DIAGNOSTICS_CRASHPAD_CLIENT" false)
+  ];
+
+  preConfigure = ''
+    cmakeFlagsArray+=("-DEXTDEPS_CACHE=$PWD/offline-deps")
+  '';
+
+  qtWrapperArgs = [
+    "--prefix"
+    "${lib.optionalString stdenv.hostPlatform.isDarwin "DY"}LD_LIBRARY_PATH"
+    ":"
+    (lib.makeLibraryPath [
+      ffmpeg
+      libjack2
+    ])
+  ];
+
+  preFixup = lib.optionalString stdenv.hostPlatform.isLinux ''
+    qtWrapperArgs+=("''${gappsWrapperArgs[@]}")
+  '';
+
+  dontWrapGApps = true;
+
+  strictDeps = true;
+
+  doCheck = false;
+
+  meta = {
+    description = "Sound editor with graphical UI";
+    mainProgram = "audacity";
+    homepage = "https://www.audacityteam.org";
+    changelog = "https://github.com/audacity/audacity/releases/tag/Audacity-${finalAttrs.version}";
+    license = with lib.licenses; [
+      gpl2Plus
+      gpl3
+      cc-by-30
+    ];
+    maintainers = with lib.maintainers; [
+      veprbl
+      wegank
+    ];
+    platforms = lib.platforms.unix;
+  };
+})
