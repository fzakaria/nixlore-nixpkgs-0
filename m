From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] arx-libertatis: migrate to by-name
Date: Fri, 14 Nov 2025 15:43:29 +0000
Message-ID: <461613.patch.c306b3bc0dbe@nixpkgs.nixlore.dev>
In-Reply-To: <461613@nixpkgs.nixlore.dev>
References: <461613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/461613/commits/c306b3bc0dbe2dc4663cb7102e62f446ca6ac51e
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Move package from pkgs/games/arx-libertatis/default.nix
  to pkgs/by-name/ar/arx-libertatis/package.nix
- Switch mkDerivation to finalAttrs style
- Replace local `let inherit (lib)` bindings with explicit `lib.*` references
- Use `libsForQt5` instead of separate qtbase/wrapQtAppsHook args
- Update fetchFromGitHub to use `tag`/`hash` instead of rev/sha256
- Drop top-level all-packages.nix entry; by-name layout exposes
  `pkgs.arx-libertatis` automatically
---
 pkgs/by-name/ar/arx-libertatis/package.nix |  89 ++++++++++++++++++
 pkgs/games/arx-libertatis/default.nix      | 100 ---------------------
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 89 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/ar/arx-libertatis/package.nix
 delete mode 100644 pkgs/games/arx-libertatis/default.nix

diff --git a/pkgs/by-name/ar/arx-libertatis/package.nix b/pkgs/by-name/ar/arx-libertatis/package.nix
new file mode 100644
index 000000000000..8b1276196a14
--- /dev/null
+++ b/pkgs/by-name/ar/arx-libertatis/package.nix
@@ -0,0 +1,89 @@
+{
+  lib,
+  stdenv,
+  fetchFromGitHub,
+  cmake,
+  zlib,
+  boost,
+  openal,
+  glm,
+  freetype,
+  libGLU,
+  SDL2,
+  libepoxy,
+  dejavu_fonts,
+  inkscape,
+  optipng,
+  imagemagick,
+  withCrashReporter ? !stdenv.hostPlatform.isDarwin,
+  libsForQt5 ? null,
+  curl ? null,
+  gdb ? null,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "arx-libertatis";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "arx";
+    repo = "ArxLibertatis";
+    tag = finalAttrs.version;
+    hash = "sha256-GBJcsibolZP3oVOTSaiVqG2nMmvXonKTp5i/0NNODKY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    inkscape
+    imagemagick
+    optipng
+  ]
+  ++ lib.optionals withCrashReporter [ libsForQt5.wrapQtAppsHook ];
+
+  buildInputs = [
+    zlib
+    boost
+    openal
+    glm
+    freetype
+    libGLU
+    SDL2
+    libepoxy
+  ]
+  ++ lib.optionals withCrashReporter [
+    libsForQt5.qtbase
+    curl
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [ gdb ];
+
+  cmakeFlags = [
+    "-DDATA_DIR_PREFIXES=$out/share"
+    "-DImageMagick_convert_EXECUTABLE=${imagemagick.out}/bin/convert"
+    "-DImageMagick_mogrify_EXECUTABLE=${imagemagick.out}/bin/mogrify"
+  ];
+
+  dontWrapQtApps = true;
+
+  postInstall = ''
+    ln -sf \
+      ${dejavu_fonts}/share/fonts/truetype/DejaVuSansMono.ttf \
+      $out/share/games/arx/misc/dejavusansmono.ttf
+  ''
+  + lib.optionalString withCrashReporter ''
+    wrapQtApp "$out/libexec/arxcrashreporter"
+  '';
+
+  meta = {
+    description = "First-person role-playing game / dungeon crawler";
+    longDescription = ''
+      A cross-platform, open source port of Arx Fatalis, a 2002
+      first-person role-playing game / dungeon crawler
+      developed by Arkane Studios.
+    '';
+    homepage = "https://arx-libertatis.org/";
+    license = lib.licenses.gpl3;
+    maintainers = with lib.maintainers; [ rnhmjoj ];
+    platforms = lib.platforms.linux;
+  };
+
+})
diff --git a/pkgs/games/arx-libertatis/default.nix b/pkgs/games/arx-libertatis/default.nix
deleted file mode 100644
index 49a961d0c10a..000000000000
--- a/pkgs/games/arx-libertatis/default.nix
+++ /dev/null
@@ -1,100 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchFromGitHub,
-  cmake,
-  zlib,
-  boost,
-  openal,
-  glm,
-  freetype,
-  libGLU,
-  SDL2,
-  libepoxy,
-  dejavu_fonts,
-  inkscape,
-  optipng,
-  imagemagick,
-  withCrashReporter ? !stdenv.hostPlatform.isDarwin,
-  qtbase ? null,
-  wrapQtAppsHook ? null,
-  curl ? null,
-  gdb ? null,
-}:
-
-let
-  inherit (lib)
-    licenses
-    maintainers
-    optionals
-    optionalString
-    platforms
-    ;
-in
-
-stdenv.mkDerivation rec {
-  pname = "arx-libertatis";
-  version = "1.2.1";
-
-  src = fetchFromGitHub {
-    owner = "arx";
-    repo = "ArxLibertatis";
-    rev = version;
-    sha256 = "GBJcsibolZP3oVOTSaiVqG2nMmvXonKTp5i/0NNODKY=";
-  };
-
-  nativeBuildInputs = [
-    cmake
-    inkscape
-    imagemagick
-    optipng
-  ]
-  ++ optionals withCrashReporter [ wrapQtAppsHook ];
-
-  buildInputs = [
-    zlib
-    boost
-    openal
-    glm
-    freetype
-    libGLU
-    SDL2
-    libepoxy
-  ]
-  ++ optionals withCrashReporter [
-    qtbase
-    curl
-  ]
-  ++ optionals stdenv.hostPlatform.isLinux [ gdb ];
-
-  cmakeFlags = [
-    "-DDATA_DIR_PREFIXES=$out/share"
-    "-DImageMagick_convert_EXECUTABLE=${imagemagick.out}/bin/convert"
-    "-DImageMagick_mogrify_EXECUTABLE=${imagemagick.out}/bin/mogrify"
-  ];
-
-  dontWrapQtApps = true;
-
-  postInstall = ''
-    ln -sf \
-      ${dejavu_fonts}/share/fonts/truetype/DejaVuSansMono.ttf \
-      $out/share/games/arx/misc/dejavusansmono.ttf
-  ''
-  + optionalString withCrashReporter ''
-    wrapQtApp "$out/libexec/arxcrashreporter"
-  '';
-
-  meta = {
-    description = "First-person role-playing game / dungeon crawler";
-    longDescription = ''
-      A cross-platform, open source port of Arx Fatalis, a 2002
-      first-person role-playing game / dungeon crawler
-      developed by Arkane Studios.
-    '';
-    homepage = "https://arx-libertatis.org/";
-    license = licenses.gpl3;
-    maintainers = with maintainers; [ rnhmjoj ];
-    platforms = platforms.linux;
-  };
-
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d79a0a739829..5ce5302adbf5 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -12937,8 +12937,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  arx-libertatis = libsForQt5.callPackage ../games/arx-libertatis { };
-
   asc = callPackage ../games/asc {
     lua = lua5_1;
     physfs = physfs_2;
