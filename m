From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/22] vcmi: modernize, move to by-name/
Date: Fri, 24 Oct 2025 23:58:22 +0000
Message-ID: <455402.patch.a3d628aa8b67@nixpkgs.nixlore.dev>
In-Reply-To: <455402@nixpkgs.nixlore.dev>
References: <455402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455402/commits/a3d628aa8b67bd3d3e6bf0fbc200dec51259228e
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vc/vcmi/package.nix | 110 ++++++++++++++++++++++++++++++
 pkgs/games/vcmi/default.nix      | 112 -------------------------------
 pkgs/top-level/all-packages.nix  |   2 -
 3 files changed, 110 insertions(+), 114 deletions(-)
 create mode 100644 pkgs/by-name/vc/vcmi/package.nix
 delete mode 100644 pkgs/games/vcmi/default.nix

diff --git a/pkgs/by-name/vc/vcmi/package.nix b/pkgs/by-name/vc/vcmi/package.nix
new file mode 100644
index 000000000000..b7aa3e7dbdd9
--- /dev/null
+++ b/pkgs/by-name/vc/vcmi/package.nix
@@ -0,0 +1,110 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  SDL2,
+  SDL2_image,
+  SDL2_mixer,
+  SDL2_ttf,
+  boost,
+  cmake,
+  ffmpeg,
+  fuzzylite,
+  innoextract,
+  luajit,
+  minizip,
+  ninja,
+  pkg-config,
+  python3,
+  onetbb,
+  unshield,
+  xz,
+  zlib,
+  testers,
+  vcmi,
+  libsForQt5,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "vcmi";
+  version = "1.6.8";
+
+  src = fetchFromGitHub {
+    owner = "vcmi";
+    repo = "vcmi";
+    tag = finalAttrs.version;
+    fetchSubmodules = true;
+    hash = "sha256-k6tkylNXEzU+zzYoFWtx+AkoHQzAwbBxPB2DVevsryw=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    ninja
+    pkg-config
+    python3
+    libsForQt5.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    SDL2
+    SDL2_image
+    SDL2_mixer
+    SDL2_ttf
+    boost
+    ffmpeg
+    fuzzylite
+    luajit
+    minizip
+    libsForQt5.qtbase
+    libsForQt5.qttools
+    onetbb
+    xz
+    zlib
+  ];
+
+  cmakeFlags = [
+    "-DENABLE_LUA:BOOL=ON"
+    "-DENABLE_ERM:BOOL=ON"
+    "-DENABLE_GOLDMASTER:BOOL=ON"
+    "-DENABLE_PCH:BOOL=OFF"
+    "-DENABLE_TEST:BOOL=OFF" # Tests require HOMM3 data files.
+    "-DFORCE_BUNDLED_MINIZIP:BOOL=OFF"
+    "-DFORCE_BUNDLED_FL:BOOL=OFF"
+    "-DCMAKE_INSTALL_RPATH:STRING=$out/lib/vcmi"
+    "-DCMAKE_INSTALL_BINDIR:STRING=bin"
+    "-DCMAKE_INSTALL_LIBDIR:STRING=lib"
+    "-DCMAKE_INSTALL_DATAROOTDIR:STRING=share"
+  ];
+
+  postFixup = ''
+    wrapProgram $out/bin/vcmibuilder \
+      --prefix PATH : "${
+        lib.makeBinPath [
+          innoextract
+          ffmpeg
+          unshield
+        ]
+      }"
+  '';
+
+  passthru.tests.version = testers.testVersion {
+    package = vcmi;
+    command = ''
+      XDG_DATA_HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR" XDG_CONFIG_HOME="$TMPDIR" \
+        vcmiclient --version
+    '';
+  };
+
+  meta = {
+    description = "Open-source engine for Heroes of Might and Magic III";
+    homepage = "https://vcmi.eu";
+    changelog = "https://github.com/vcmi/vcmi/blob/${finalAttrs.src.rev}/ChangeLog.md";
+    license = with lib.licenses; [
+      gpl2Plus
+      cc-by-sa-40
+    ];
+    maintainers = with lib.maintainers; [ azahi ];
+    platforms = lib.platforms.linux;
+    mainProgram = "vcmilauncher";
+  };
+})
diff --git a/pkgs/games/vcmi/default.nix b/pkgs/games/vcmi/default.nix
deleted file mode 100644
index 88b26e0a1175..000000000000
--- a/pkgs/games/vcmi/default.nix
+++ /dev/null
@@ -1,112 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  SDL2,
-  SDL2_image,
-  SDL2_mixer,
-  SDL2_ttf,
-  boost,
-  cmake,
-  ffmpeg,
-  fuzzylite,
-  innoextract,
-  luajit,
-  minizip,
-  ninja,
-  pkg-config,
-  python3,
-  qtbase,
-  qttools,
-  onetbb,
-  unshield,
-  wrapQtAppsHook,
-  xz,
-  zlib,
-  testers,
-  vcmi,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "vcmi";
-  version = "1.6.8";
-
-  src = fetchFromGitHub {
-    owner = "vcmi";
-    repo = "vcmi";
-    rev = version;
-    fetchSubmodules = true;
-    hash = "sha256-k6tkylNXEzU+zzYoFWtx+AkoHQzAwbBxPB2DVevsryw=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    ninja
-    pkg-config
-    python3
-    wrapQtAppsHook
-  ];
-
-  buildInputs = [
-    SDL2
-    SDL2_image
-    SDL2_mixer
-    SDL2_ttf
-    boost
-    ffmpeg
-    fuzzylite
-    luajit
-    minizip
-    qtbase
-    qttools
-    onetbb
-    xz
-    zlib
-  ];
-
-  cmakeFlags = [
-    "-DENABLE_LUA:BOOL=ON"
-    "-DENABLE_ERM:BOOL=ON"
-    "-DENABLE_GOLDMASTER:BOOL=ON"
-    "-DENABLE_PCH:BOOL=OFF"
-    "-DENABLE_TEST:BOOL=OFF" # Tests require HOMM3 data files.
-    "-DFORCE_BUNDLED_MINIZIP:BOOL=OFF"
-    "-DFORCE_BUNDLED_FL:BOOL=OFF"
-    "-DCMAKE_INSTALL_RPATH:STRING=$out/lib/vcmi"
-    "-DCMAKE_INSTALL_BINDIR:STRING=bin"
-    "-DCMAKE_INSTALL_LIBDIR:STRING=lib"
-    "-DCMAKE_INSTALL_DATAROOTDIR:STRING=share"
-  ];
-
-  postFixup = ''
-    wrapProgram $out/bin/vcmibuilder \
-      --prefix PATH : "${
-        lib.makeBinPath [
-          innoextract
-          ffmpeg
-          unshield
-        ]
-      }"
-  '';
-
-  passthru.tests.version = testers.testVersion {
-    package = vcmi;
-    command = ''
-      XDG_DATA_HOME="$TMPDIR" XDG_CACHE_HOME="$TMPDIR" XDG_CONFIG_HOME="$TMPDIR" \
-        vcmiclient --version
-    '';
-  };
-
-  meta = with lib; {
-    description = "Open-source engine for Heroes of Might and Magic III";
-    homepage = "https://vcmi.eu";
-    changelog = "https://github.com/vcmi/vcmi/blob/${src.rev}/ChangeLog.md";
-    license = with licenses; [
-      gpl2Plus
-      cc-by-sa-40
-    ];
-    maintainers = with maintainers; [ azahi ];
-    platforms = platforms.linux;
-    mainProgram = "vcmilauncher";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9068bf30a766..834c9c214811 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4146,8 +4146,6 @@ with pkgs;
 
   vacuum = libsForQt5.callPackage ../applications/networking/instant-messengers/vacuum { };
 
-  vcmi = libsForQt5.callPackage ../games/vcmi { };
-
   video2midi = callPackage ../tools/audio/video2midi {
     pythonPackages = python3Packages;
   };
