From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] arx-libertatis: migrate to pkgs/by-name
Date: Wed, 22 Oct 2025 00:52:25 +0000
Message-ID: <454406.patch.c6c8d045eb62@nixpkgs.nixlore.dev>
In-Reply-To: <454406@nixpkgs.nixlore.dev>
References: <454406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/454406/commits/c6c8d045eb627d12e1d3b41cf75edef92e68f6b4
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arx-libertatis/package.nix |  99 ++++++++++++++++++++
 pkgs/games/arx-libertatis/default.nix      | 100 ---------------------
 pkgs/top-level/all-packages.nix            |   2 -
 3 files changed, 99 insertions(+), 102 deletions(-)
 create mode 100644 pkgs/by-name/ar/arx-libertatis/package.nix
 delete mode 100644 pkgs/games/arx-libertatis/default.nix

diff --git a/pkgs/by-name/ar/arx-libertatis/package.nix b/pkgs/by-name/ar/arx-libertatis/package.nix
new file mode 100644
index 000000000000..c956a4f2b78b
--- /dev/null
+++ b/pkgs/by-name/ar/arx-libertatis/package.nix
@@ -0,0 +1,99 @@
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
+  libsForQt5,
+  curl ? null,
+  gdb ? null,
+}:
+
+let
+  inherit (lib)
+    licenses
+    maintainers
+    optionals
+    optionalString
+    platforms
+    ;
+in
+
+stdenv.mkDerivation rec {
+  pname = "arx-libertatis";
+  version = "1.2.1";
+
+  src = fetchFromGitHub {
+    owner = "arx";
+    repo = "ArxLibertatis";
+    rev = version;
+    sha256 = "GBJcsibolZP3oVOTSaiVqG2nMmvXonKTp5i/0NNODKY=";
+  };
+
+  nativeBuildInputs = [
+    cmake
+    inkscape
+    imagemagick
+    optipng
+  ]
+  ++ optionals withCrashReporter [ libsForQt5.wrapQtAppsHook ];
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
+  ++ optionals withCrashReporter [
+    libsForQt5.qtbase
+    curl
+  ]
+  ++ optionals stdenv.hostPlatform.isLinux [ gdb ];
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
+  + optionalString withCrashReporter ''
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
+    license = licenses.gpl3;
+    maintainers = with maintainers; [ rnhmjoj ];
+    platforms = platforms.linux;
+  };
+
+}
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
index 1084db40b90f..4bc9f799f250 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13208,8 +13208,6 @@ with pkgs;
     fftw = fftwSinglePrec;
   };
 
-  arx-libertatis = libsForQt5.callPackage ../games/arx-libertatis { };
-
   asc = callPackage ../games/asc {
     lua = lua5_1;
     physfs = physfs_2;
