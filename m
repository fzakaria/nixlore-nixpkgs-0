From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diopser: drop
Date: Thu, 03 Sep 2026 09:00:41 +0000
Message-ID: <559446.patch.d812e823287b@nixpkgs.nixlore.dev>
In-Reply-To: <559446@nixpkgs.nixlore.dev>
References: <559446@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559446/commits/d812e823287b8a0ea6ccf402ba47326aacc6ee40
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream archived it: https://github.com/robbert-vdh/diopser
---
 pkgs/by-name/di/diopser/package.nix | 106 ----------------------------
 pkgs/top-level/aliases.nix          |   1 +
 2 files changed, 1 insertion(+), 106 deletions(-)
 delete mode 100644 pkgs/by-name/di/diopser/package.nix

diff --git a/pkgs/by-name/di/diopser/package.nix b/pkgs/by-name/di/diopser/package.nix
deleted file mode 100644
index 50c18b102e95..000000000000
--- a/pkgs/by-name/di/diopser/package.nix
+++ /dev/null
@@ -1,106 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  fetchpatch,
-  cmake,
-  pkg-config,
-  libjack2,
-  alsa-lib,
-  freetype,
-  libx11,
-  libxrandr,
-  libxinerama,
-  libxext,
-  libxcursor,
-}:
-
-let
-
-  # Derived from subprojects/function2.wrap
-  function2 = rec {
-    version = "4.1.0";
-    src = fetchFromGitHub {
-      owner = "Naios";
-      repo = "function2";
-      rev = version;
-      hash = "sha256-JceZU8ZvtYhFheh8BjMvjjZty4hcYxHEK+IIo5X4eSk=";
-    };
-  };
-
-  juce = {
-    version = "6.0.8-unstable-2021-04-08";
-    src = fetchFromGitHub {
-      owner = "juce-framework";
-      repo = "JUCE";
-      rev = "1a5fb5992a1a4e28e998708ed8dce2cc864a30d7";
-      sha256 = "1ri7w4sz3sy5xilibg53ls9526fx7jwbv8rc54ccrqfhxqyin308";
-    };
-  };
-
-in
-stdenv.mkDerivation {
-  pname = "diopser";
-  version = "0-unstable-2021-04-13";
-
-  src = fetchFromGitHub {
-    owner = "robbert-vdh";
-    repo = "diopser";
-    fetchSubmodules = true;
-    rev = "d5fdc92f1caf5a828e071dac99e106e58f06d84d";
-    sha256 = "06y1h895yxh44gp4vxzrna59lf7nlfw7aacd3kk4l1g56jhy9pdx";
-  };
-
-  patches = [
-    (fetchpatch {
-      name = "fix-gcc-11-build.patch";
-      url = "https://github.com/robbert-vdh/diopser/commit/a7284439bd4e23455132e7806a214f9db12efae9.patch";
-      hash = "sha256-r3yxhnhPUQ47srhfAKeurpe2xyEBdSvqIbgqs9/6gD4=";
-    })
-  ];
-
-  postUnpack = ''
-    (
-      cd "$sourceRoot"
-      cp -R --no-preserve=mode,ownership ${function2.src} function2
-      cp -R --no-preserve=mode,ownership ${juce.src} JUCE
-      sed -i 's@CPMAddPackage("gh:juce-framework/JUCE.*@add_subdirectory(JUCE)@g' CMakeLists.txt
-      sed -i 's@CPMAddPackage("gh:Naios/function2.*@add_subdirectory(function2)@g' CMakeLists.txt
-      patchShebangs .
-    )
-  '';
-
-  installPhase = ''
-    mkdir -p $out/lib/vst3
-    cp -r Diopser_artefacts/Release/VST3/Diopser.vst3 $out/lib/vst3
-  '';
-
-  nativeBuildInputs = [
-    cmake
-    pkg-config
-  ];
-
-  buildInputs = [
-    libjack2
-    alsa-lib
-    freetype
-    libx11
-    libxrandr
-    libxinerama
-    libxext
-    libxcursor
-  ];
-
-  cmakeFlags = [
-    "-DCMAKE_AR=${stdenv.cc.cc}/bin/gcc-ar"
-    "-DCMAKE_RANLIB=${stdenv.cc.cc}/bin/gcc-ranlib"
-  ];
-
-  meta = {
-    description = "Totally original phase rotation plugin";
-    homepage = "https://github.com/robbert-vdh/diopser";
-    license = lib.licenses.gpl3Plus;
-    maintainers = with lib.maintainers; [ magnetophon ];
-    platforms = lib.platforms.all;
-  };
-}
diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 35cbb274e051..fd93cda7cb72 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -683,6 +683,7 @@ mapAliases {
   devdocs-desktop = throw "'devdocs-desktop' has been removed as it is unmaintained upstream and vendors insecure dependencies"; # Added 2025-06-11
   devmem2 = throw "'devmem2' has been removed due to being broken and lack of maintenance. Consider using the devmem command from 'busybox' or 'toybox'."; # Added 2026-07-24
   dfilemanager = throw "'dfilemanager' has been dropped as it was unmaintained"; # Added 2025-06-03
+  diopser = throw "'diopser' has been removed because upstream archived the project in May 2022. Use 'nih-plug' instead."; # Added 2026-09-02
   discord-screenaudio = throw "discord-screenaudio has been removed because it was archived upstream. Use vesktop instead."; # added 2025-11-29
   disk-inventory-x = throw "disk-inventory-x has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
