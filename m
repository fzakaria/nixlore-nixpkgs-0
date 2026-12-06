From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nestopia-ue: 1.53.2 -> 2.0.0
Date: Sun, 06 Dec 2026 11:00:40 +0000
Message-ID: <598279.patch.140eb780a4e0@nixpkgs.nixlore.dev>
In-Reply-To: <598279@nixpkgs.nixlore.dev>
References: <598279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598279/commits/140eb780a4e01baac5ab8612a42db87e50573b61
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ne/nestopia-ue/jg.nix      |  33 ++++++++
 pkgs/by-name/ne/nestopia-ue/package.nix | 103 ++++++++++++------------
 2 files changed, 86 insertions(+), 50 deletions(-)
 create mode 100644 pkgs/by-name/ne/nestopia-ue/jg.nix

diff --git a/pkgs/by-name/ne/nestopia-ue/jg.nix b/pkgs/by-name/ne/nestopia-ue/jg.nix
new file mode 100644
index 000000000000..d916d6d08bfa
--- /dev/null
+++ b/pkgs/by-name/ne/nestopia-ue/jg.nix
@@ -0,0 +1,33 @@
+{
+  lib,
+  stdenvNoCC,
+  fetchFromGitLab,
+}:
+
+stdenvNoCC.mkDerivation (finalAttrs: {
+  pname = "jg";
+  version = "2.0.0";
+
+  src = fetchFromGitLab {
+    owner = "jgemu";
+    repo = "jg";
+    tag = finalAttrs.version;
+    hash = "sha256-tBZQlMprO1JguavOJAM8oR27D7pwkrmxWUNzRd1O9x4=";
+  };
+
+  __structuredAttrs = true;
+
+  # Header-only: the Makefile only has an install target.
+  dontBuild = true;
+
+  makeFlags = [ "PREFIX=${placeholder "out"}" ];
+
+  meta = {
+    description = "Jolly Good API, a plugin API for emulators";
+    homepage = "https://gitlab.com/jgemu/jg";
+    changelog = "https://gitlab.com/jgemu/jg/-/blob/${finalAttrs.version}/ChangeLog";
+    license = lib.licenses.zlib;
+    maintainers = [ ];
+    platforms = lib.platforms.all;
+  };
+})
diff --git a/pkgs/by-name/ne/nestopia-ue/package.nix b/pkgs/by-name/ne/nestopia-ue/package.nix
index 618c7c9cefb5..7bb98df31a2f 100644
--- a/pkgs/by-name/ne/nestopia-ue/package.nix
+++ b/pkgs/by-name/ne/nestopia-ue/package.nix
@@ -1,79 +1,82 @@
 {
   lib,
-  SDL2,
-  alsa-lib,
-  autoconf-archive,
-  autoreconfHook,
-  fetchFromGitHub,
-  fltk,
-  libGL,
-  libGLU,
-  libao,
+  stdenv,
+  callPackage,
+  fetchFromGitLab,
+  cmake,
   libarchive,
   libepoxy,
-  makeWrapper,
   pkg-config,
-  libsamplerate,
-  stdenv,
-  unzip,
-  wrapGAppsHook3,
-  xdg-utils,
+  qt6,
+  sdl3,
+  speexdsp,
 }:
 
+let
+  # Jolly Good API headers, only needed to build.
+  jg = callPackage ./jg.nix { };
+
+  # QTea frontend; it only supports building statically against one core.
+  qtea = fetchFromGitLab {
+    owner = "jgemu";
+    repo = "qtea";
+    tag = "0.1.2";
+    hash = "sha256-gWvVjnTDfVH5Rsjtb4jca0p9iTllXJemrxJwi0zcagc=";
+  };
+in
 stdenv.mkDerivation (finalAttrs: {
   pname = "nestopia";
-  version = "1.53.2";
+  version = "2.0.0";
 
-  src = fetchFromGitHub {
-    owner = "0ldsk00l";
+  src = fetchFromGitLab {
+    owner = "jgemu";
     repo = "nestopia";
-    rev = finalAttrs.version;
-    hash = "sha256-sKemwbmEr637KL951wsmDxLFDvWh+0K+exdDd0+Iq1c=";
+    tag = finalAttrs.version;
+    hash = "sha256-ZttOR2UUl0Ht0e7q670k7gtf+2eUzNItXbEBzIccPpo=";
   };
 
-  buildInputs = [
-    SDL2
-    alsa-lib
-    fltk
-    libepoxy
-
-    libGLU
-    libGL
-    libarchive
-    libao
-    xdg-utils
-    libsamplerate
-  ];
-
   nativeBuildInputs = [
-    SDL2
-    autoconf-archive
-    autoreconfHook
-    fltk
+    cmake
     pkg-config
-    makeWrapper
-    wrapGAppsHook3
-    unzip
+    qt6.wrapQtAppsHook
+  ];
+
+  buildInputs = [
+    jg
+    libarchive
+    libepoxy
+    qt6.qtbase
+    sdl3
+    speexdsp
   ];
 
   strictDeps = true;
+  __structuredAttrs = true;
 
-  preInstall = ''
-    mkdir -p $out/{bin,share/nestopia}
+  postUnpack = ''
+    cp -r ${qtea} $sourceRoot/qtea
   '';
 
-  preFixup = ''
-    for f in $out/bin/*; do
-      wrapProgram $f \
-        --prefix XDG_DATA_DIRS : "$GSETTINGS_SCHEMAS_PATH:$out/share"
-    done
+  cmakeDir = "../qtea";
+
+  preConfigure = ''
+    # QTea links the core statically from its build directory.
+    make -j$NIX_BUILD_CORES ENABLE_STATIC_JG=1 DISABLE_MODULE=1
+    appendToVar cmakeFlags "-DQTEA_CORE_DIR=$PWD/nestopia"
   '';
 
+  passthru = {
+    inherit jg;
+  };
+
   meta = {
     homepage = "http://0ldsk00l.ca/nestopia/";
     description = "Cross-platform Nestopia emulator core with a GUI";
-    changelog = "https://raw.githubusercontent.com/0ldsk00l/nestopia/${finalAttrs.src.rev}/ChangeLog";
-    license = lib.licenses.gpl2Plus;
+    changelog = "https://gitlab.com/jgemu/nestopia/-/blob/${finalAttrs.version}/ChangeLog";
+    license = with lib.licenses; [
+      gpl2Plus
+      bsd3 # QTea
+    ];
     mainProgram = "nestopia";
     maintainers = [ ];
     platforms = lib.platforms.linux;
