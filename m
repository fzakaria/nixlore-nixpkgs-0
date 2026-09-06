From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stepmania: 5.1.0-b2-unstable-2022-11-14 -> 5.1.0-b2-unstable-2026-08-22
Date: Sun, 06 Sep 2026 05:59:15 +0000
Message-ID: <560435.patch.614c004d6df5@nixpkgs.nixlore.dev>
In-Reply-To: <560435@nixpkgs.nixlore.dev>
References: <560435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560435/commits/614c004d6df5e45d1c0218fac37dbe5ca0096379
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- track 5_1-new branch latest (last tag 2018-07-24) for macOS 11+ and
  ffmpeg 7 fixes
- use fetchSubmodules and modernize build: cmake, perl, pkg-config,
  copyDesktopItems
- add darwin support via desktopToDarwinBundle, bundle resources
- add __structuredAttrs, strictDeps, longDescription, changelog
- disable hardening on darwin for bundled objects with text relocations
- add libGLU for the bundled GLEW build on Linux
- use a wrapper on Linux so StepMania locates installed game assets beside its
  executable instead of searching the wrapper's bin directory

Assisted-by: Codex (gpt-6-luna)
---
 pkgs/by-name/st/stepmania/ffmpeg-7.patch |  11 --
 pkgs/by-name/st/stepmania/package.nix    | 157 +++++++++++++++--------
 2 files changed, 103 insertions(+), 65 deletions(-)
 delete mode 100644 pkgs/by-name/st/stepmania/ffmpeg-7.patch

diff --git a/pkgs/by-name/st/stepmania/ffmpeg-7.patch b/pkgs/by-name/st/stepmania/ffmpeg-7.patch
deleted file mode 100644
index 80b4b8b6a2b7..000000000000
--- a/pkgs/by-name/st/stepmania/ffmpeg-7.patch
+++ /dev/null
@@ -1,11 +0,0 @@
---- a/src/arch/MovieTexture/MovieTexture_FFMpeg.cpp
-+++ b/src/arch/MovieTexture/MovieTexture_FFMpeg.cpp
-@@ -273,7 +273,7 @@
- 		bool bSkipThisFrame =
- 			fTargetTime != -1 &&
- 			GetTimestamp() + GetFrameDuration() < fTargetTime &&
--			(m_pStreamCodec->frame_number % 2) == 0;
-+			(m_pStreamCodec->frame_num % 2) == 0;
- 
- 		int iGotFrame;
- 		int len;
diff --git a/pkgs/by-name/st/stepmania/package.nix b/pkgs/by-name/st/stepmania/package.nix
index 096d4dbb807c..7445e717af26 100644
--- a/pkgs/by-name/st/stepmania/package.nix
+++ b/pkgs/by-name/st/stepmania/package.nix
@@ -2,102 +2,151 @@
   lib,
   stdenv,
   fetchFromGitHub,
-  fetchpatch,
   cmake,
+  makeWrapper,
   nasm,
+  perl,
+  pkg-config,
+  copyDesktopItems,
+  desktopToDarwinBundle,
+  unstableGitUpdater,
   alsa-lib,
-  ffmpeg_7,
-  glew,
   glib,
   gtk3,
-  libmad,
-  libogg,
-  libpng,
+  libGLU,
   libpulseaudio,
-  libvorbis,
+  libusb-compat-0_1,
   udev,
   libxtst,
+  libx11,
+  libxinerama,
+  libxrandr,
   zlib,
 }:
 
-stdenv.mkDerivation {
+stdenv.mkDerivation (finalAttrs: {
   pname = "stepmania";
-  version = "5.1.0-b2-unstable-2022-11-14";
+  # 5.1.0-b2 is last tag (2018-07-24). Upstream is active on 5_1-new; track latest with macOS 11+ and ffmpeg-7 fixes.
+  version = "5.1.0-b2-unstable-2026-08-22";
 
   src = fetchFromGitHub {
     owner = "stepmania";
     repo = "stepmania";
-    rev = "d55acb1ba26f1c5b5e3048d6d6c0bd116625216f";
-    hash = "sha256-49H2Q61R4l/G0fWsjCjiAUXeWwG3lcsDpV5XvR3l3QE=";
+    rev = "825467bcd81c812b33ad684dc04dd151b2d5dec3";
+    hash = "sha256-FgsmRG65WsZw84MtJkyUVJYb36+6lc7jVpQKdIWkP/A=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    (fetchpatch {
-      # Fix building with newer FFmpeg
-      name = "fix-building-with-newer-ffmpeg.patch";
-      url = "https://github.com/stepmania/stepmania/commit/3fef5ef60b7674d6431f4e1e4ba8c69b0c21c023.patch?full_index=1";
-      hash = "sha256-m+5sP+mIpcSjioRBdzChqja5zwNcwdSNAfvSJ2Lww+g=";
-    })
-    (fetchpatch {
-      # Fix crash on loading animated previews while using newer FFmpeg
-      name = "fix-crash-newer-ffmpeg.patch";
-      url = "https://github.com/stepmania/stepmania/commit/e0d2a5182dcd855e181fffa086273460c553c7ff.patch?full_index=1";
-      hash = "sha256-XacaMn29FwG3WgFBfB890I8mzVrvuOL4wPWcHHNYfXM=";
-    })
-    # FFmpeg 7 frame_number compatibility fix
-    ./ffmpeg-7.patch
-  ];
+  postPatch =
+    lib.optionalString stdenv.hostPlatform.isDarwin ''
+      # Bundled ffmpeg's configure defaults to `gcc`, which is absent on Nix darwin
+      substituteInPlace CMake/SetupFfmpeg.cmake \
+        --replace-fail '"--enable-static"' '"--enable-static" "--cc=clang" "--cxx=clang++" "--ld=clang"'
+    ''
+    + lib.optionalString stdenv.hostPlatform.isLinux ''
+      # Upstream passes the pkg-config result name instead of the find_package
+      # name, which triggers a developer warning with newer CMake versions :(
+      substituteInPlace CMake/Modules/FindPulseAudio.cmake \
+        --replace-fail 'find_package_handle_standard_args(PULSEAUDIO' 'find_package_handle_standard_args(PulseAudio'
 
-  postPatch = ''
-    sed '1i#include <ctime>' -i src/arch/ArchHooks/ArchHooks.h # gcc12
+      # This revision removed Installer/setup.sh but its Linux install rule remains.
+      substituteInPlace src/CMakeLists.txt \
+        --replace-fail 'install(PROGRAMS "''${SM_ROOT_DIR}/Installer/setup.sh" DESTINATION ".")' ""
+    '';
 
-    substituteInPlace CMakeLists.txt \
-      --replace-fail 'cmake_minimum_required(VERSION 2.8.12)' 'cmake_minimum_required(VERSION 3.10)'
-  '';
+  __structuredAttrs = true;
+  strictDeps = true;
+
+  cmakeBuildDir = "Build";
+
+  # Bundled ffmpeg/minimp3 use text relocations and legacy flags; Darwin hardening rejects them.
+  hardeningDisable = lib.optionals stdenv.hostPlatform.isDarwin [ "all" ];
 
   nativeBuildInputs = [
     cmake
+    copyDesktopItems
+    makeWrapper
     nasm
-  ];
+    perl
+    pkg-config
+  ]
+  ++ lib.optional stdenv.hostPlatform.isDarwin desktopToDarwinBundle;
 
+  # These keep upstream's default-enabled Linux display, audio, input, and
+  # PacDrive support; the corresponding options do not exist on Darwin.
   buildInputs = [
+    zlib
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
     alsa-lib
-    ffmpeg_7
-    glew
     glib
     gtk3
-    libmad
-    libogg
-    libpng
+    libGLU
     libpulseaudio
-    libvorbis
+    libusb-compat-0_1
     udev
     libxtst
-    zlib
+    libx11
+    libxrandr
+    libxinerama
   ];
 
-  cmakeFlags = [
-    "-DWITH_SYSTEM_FFMPEG=1"
-    "-DWITH_SYSTEM_PNG=on"
-    "-DWITH_SYSTEM_ZLIB=on"
-  ];
+  cmakeFlags =
+    lib.optionals stdenv.hostPlatform.isDarwin [
+      (lib.cmakeFeature "CMAKE_OSX_ARCHITECTURES" stdenv.hostPlatform.darwinArch)
+      (lib.cmakeFeature "CMAKE_SYSTEM_PROCESSOR" stdenv.hostPlatform.parsed.cpu.name)
+    ]
+    # Upstream bundles prebuilt x86-only libmmmagic archives and falls back to
+    # the 32-bit one on other CPUs, which cannot link on e.g. aarch64-linux.
+    ++ lib.optional (stdenv.hostPlatform.isLinux && !stdenv.hostPlatform.isx86) (
+      lib.cmakeBool "WITH_MINIMAID" false
+    );
+
+  # Upstream enables -Werror; newer clang/gcc emit extra warnings that break the build.
+  env.NIX_CFLAGS_COMPILE = "-Wno-error";
 
   postInstall = ''
-    mkdir -p $out/bin
-    ln -s $out/stepmania-5.1/stepmania $out/bin/stepmania
+    mkdir -p "$out/bin" "$out/share"
+    ${
+      if stdenv.hostPlatform.isDarwin then
+        ''ln -s "$out/StepMania/StepMania.app/Contents/MacOS/StepMania" "$out/bin/stepmania"''
+      else
+        ''makeWrapper "$out/stepmania/stepmania" "$out/bin/stepmania"''
+    }
+    cp -r "$src/icons" "$out/share/"
+  '';
 
-    mkdir -p $out/share/
-    cp -r $src/icons $out/share/
+  desktopItems = [
+    "${finalAttrs.src}/stepmania.desktop"
+  ];
 
-    install -Dm444 $src/stepmania.desktop -t $out/share/applications
+  # desktopToDarwinBundle supplies the launcher bundle; expose the resources
+  # from upstream's build bundle through it.
+  postFixup = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    ln -s "$out/StepMania/StepMania.app/Contents/Resources/"* \
+      "$out/Applications/StepMania.app/Contents/Resources/"
   '';
 
+  passthru.updateScript = unstableGitUpdater {
+    url = "https://github.com/stepmania/stepmania.git";
+    tagPrefix = "v";
+  };
+
   meta = {
     homepage = "https://www.stepmania.com/";
     description = "Free dance and rhythm game for Windows, Mac, and Linux";
-    platforms = lib.platforms.linux;
-    license = lib.licenses.mit; # expat version
-    maintainers = with lib.maintainers; [ h7x4 ];
+    longDescription = ''
+      StepMania is a rhythm game supporting dance pads, keyboards, and
+      controllers. This package tracks the 5_1-new branch with upstream
+      fixes for ffmpeg 7 and macOS 11+.
+    '';
+    changelog = "https://github.com/stepmania/stepmania/commits/5_1-new";
+    platforms = lib.platforms.unix;
+    license = lib.licenses.mit; # expat, bundled songs CC-NC
+    maintainers = with lib.maintainers; [
+      h7x4
+      philocalyst
+    ];
     mainProgram = "stepmania";
   };
-}
+})
