From: "matthewcroughan" <matt@croughan.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] applewin: init at 1.30.21.0.b
Date: Wed, 21 Jan 2026 14:06:36 +0000
Message-ID: <482284.patch.7ebf00d0d7f6@nixpkgs.nixlore.dev>
In-Reply-To: <482284@nixpkgs.nixlore.dev>
References: <482284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482284/commits/7ebf00d0d7f6df98de0e6327dc36e73657f40ab4
X-GitHub-Login: MatthewCroughan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ap/applewin/package.nix | 106 +++++++++++++++++++++++++++
 1 file changed, 106 insertions(+)
 create mode 100644 pkgs/by-name/ap/applewin/package.nix

diff --git a/pkgs/by-name/ap/applewin/package.nix b/pkgs/by-name/ap/applewin/package.nix
new file mode 100644
index 000000000000..db41883579d4
--- /dev/null
+++ b/pkgs/by-name/ap/applewin/package.nix
@@ -0,0 +1,106 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  ninja,
+  pkg-config,
+  ncurses,
+  libevdev,
+  SDL2,
+  SDL2_image,
+  libglvnd,
+  libslirp,
+  libdeflate,
+  zlib,
+  boost,
+  libpcap,
+  xxd,
+  libnl,
+  libtiff,
+  libjpeg,
+  libwebp,
+  libpng,
+  xz,
+  libsysprof-capture,
+  lerc,
+  libX11,
+  libXext,
+  qt6Packages,
+  qt6,
+  enableQt6 ? true,
+  enableNcurses ? true,
+  enableSdl2 ? true,
+  enableLibretro ? true,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "applewin";
+  version = "1.30.21.0.b";
+
+  src = fetchFromGitHub {
+    owner = "audetto";
+    repo = "AppleWin";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-g1780lODOsnjlUYzapvkmJMGh8ovOHRAfyl+1E1wHNY=";
+    fetchSubmodules = true;
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    xxd
+  ]
+  ++ lib.optionals enableQt6 [
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    ncurses
+    libevdev
+    SDL2
+    SDL2_image
+    libglvnd
+    libslirp
+    xz
+    lerc
+    libsysprof-capture
+    libdeflate
+    zlib
+    boost
+    libpcap
+    libnl
+    libtiff
+    libjpeg
+    libwebp
+    libpng
+    libX11
+    libXext
+  ]
+  ++ lib.optionals enableQt6 [
+    qt6Packages.qtbase
+    qt6Packages.qtmultimedia
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "BUILD_APPLEN" enableNcurses)
+    (lib.cmakeBool "BUILD_QAPPLE" enableQt6)
+    (lib.cmakeBool "BUILD_SA2" enableSdl2)
+    (lib.cmakeBool "BUILD_LIBRETRO" enableLibretro)
+  ];
+
+  meta = {
+    description = "Apple II emulator for Linux";
+    longDescription = ''
+      AppleWin on Linux is a linux port of AppleWin that shares 100% of the code
+      of the core emulator and video generation. Audio, UI, scheduling and other
+      peripherals are reimplemented.
+    '';
+    homepage = "https://github.com/audetto/AppleWin";
+    license = lib.licenses.gpl2Only;
+    maintainers = [ lib.maintainers.matthewcroughan ];
+    platforms = lib.platforms.linux;
+    mainProgram = "qapple";
+  };
+})
