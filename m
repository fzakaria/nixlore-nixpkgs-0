From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "treewide: drop unused lua input"
Date: Tue, 06 Oct 2026 01:43:45 +0000
Message-ID: <570699.patch.1cc153cf856b@nixpkgs.nixlore.dev>
In-Reply-To: <570699@nixpkgs.nixlore.dev>
References: <570699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570699/commits/1cc153cf856bfe0c6fe84fce687cd5179a4baf33
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/animeko/package.nix                 | 2 ++
 pkgs/by-name/ba/bam/package.nix                     | 2 ++
 pkgs/by-name/de/desmume/package.nix                 | 2 ++
 pkgs/by-name/du/duckmarines/package.nix             | 2 ++
 pkgs/by-name/ha/hawkthorne-journey/package.nix      | 6 ++++++
 pkgs/by-name/li/libresprite/package.nix             | 2 ++
 pkgs/by-name/lu/lutris/package.nix                  | 1 +
 pkgs/by-name/mr/mrrescue/package.nix                | 2 ++
 pkgs/by-name/op/openscenegraph/package.nix          | 3 +++
 pkgs/by-name/ox/oxwm/package.nix                    | 2 ++
 pkgs/by-name/pd/pdns-recursor/package.nix           | 2 ++
 pkgs/by-name/sk/skyemu/package.nix                  | 2 ++
 pkgs/by-name/sw/swiften/package.nix                 | 2 ++
 pkgs/by-name/te/teeworlds/package.nix               | 2 ++
 pkgs/by-name/un/unvanquished/package.nix            | 2 ++
 pkgs/by-name/wi/widelands/package.nix               | 2 ++
 pkgs/development/tools/analysis/radare2/default.nix | 5 ++++-
 pkgs/top-level/all-packages.nix                     | 7 ++++++-
 18 files changed, 46 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/an/animeko/package.nix b/pkgs/by-name/an/animeko/package.nix
index 91471ef1da1a..5dd297d61972 100644
--- a/pkgs/by-name/an/animeko/package.nix
+++ b/pkgs/by-name/an/animeko/package.nix
@@ -53,6 +53,7 @@
   libmpeg2,
   libxcb-keysyms,
   lirc,
+  lua5_2,
   taglib,
   libspatialaudio,
   libmtp,
@@ -204,6 +205,7 @@ stdenv.mkDerivation (finalAttrs: {
     ffmpeg_6
     libxcb-keysyms
     lirc
+    lua5_2
     taglib
     libspatialaudio
     speexdsp
diff --git a/pkgs/by-name/ba/bam/package.nix b/pkgs/by-name/ba/bam/package.nix
index 0d186e64ccf1..d704f8e5fa0d 100644
--- a/pkgs/by-name/ba/bam/package.nix
+++ b/pkgs/by-name/ba/bam/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  lua5_3,
   python3,
 }:
 
@@ -17,6 +18,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
+    lua5_3
     python3
   ];
 
diff --git a/pkgs/by-name/de/desmume/package.nix b/pkgs/by-name/de/desmume/package.nix
index cfd9d34745e3..11292e32d42f 100644
--- a/pkgs/by-name/de/desmume/package.nix
+++ b/pkgs/by-name/de/desmume/package.nix
@@ -14,6 +14,7 @@
   libxmu,
   libpcap,
   libtool,
+  lua,
   meson,
   ninja,
   openal,
@@ -53,6 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
     desktop-file-utils
     intltool
     libtool
+    lua
     meson
     ninja
     pkg-config
diff --git a/pkgs/by-name/du/duckmarines/package.nix b/pkgs/by-name/du/duckmarines/package.nix
index cf93484fbfa1..436023074cce 100644
--- a/pkgs/by-name/du/duckmarines/package.nix
+++ b/pkgs/by-name/du/duckmarines/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   love,
+  lua,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -47,6 +48,7 @@ stdenv.mkDerivation rec {
     zip
   ];
   buildInputs = [
+    lua
     love
   ];
 
diff --git a/pkgs/by-name/ha/hawkthorne-journey/package.nix b/pkgs/by-name/ha/hawkthorne-journey/package.nix
index fe934c0c2d6e..9d8ee57c9306 100644
--- a/pkgs/by-name/ha/hawkthorne-journey/package.nix
+++ b/pkgs/by-name/ha/hawkthorne-journey/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   love,
+  lua,
   zip,
   makeWrapper,
   makeDesktopItem,
@@ -25,6 +26,11 @@ stdenv.mkDerivation (finalAttrs: {
     zip
     makeWrapper
     copyDesktopItems
+  ];
+
+  buildInputs = [
+    love
+    lua
     tmx2lua
   ];
 
diff --git a/pkgs/by-name/li/libresprite/package.nix b/pkgs/by-name/li/libresprite/package.nix
index fd4d63a16e68..5e9898612924 100644
--- a/pkgs/by-name/li/libresprite/package.nix
+++ b/pkgs/by-name/li/libresprite/package.nix
@@ -21,6 +21,7 @@
   zlib,
   SDL2,
   SDL2_image,
+  lua,
 
   nixosTests,
 }:
@@ -64,6 +65,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
     SDL2
     SDL2_image
+    lua
     # no v8 due to missing libplatform and libbase
   ]
   ++ lib.optionals (!stdenv.hostPlatform.isDarwin) [
diff --git a/pkgs/by-name/lu/lutris/package.nix b/pkgs/by-name/lu/lutris/package.nix
index badb812fbe5b..2ec975da987d 100644
--- a/pkgs/by-name/lu/lutris/package.nix
+++ b/pkgs/by-name/lu/lutris/package.nix
@@ -87,6 +87,7 @@ buildFHSEnv {
       libnghttp2
 
       # Desmume
+      lua
       agg
       soundtouch
       openal
diff --git a/pkgs/by-name/mr/mrrescue/package.nix b/pkgs/by-name/mr/mrrescue/package.nix
index a878c9794d38..f765f4c6c75f 100644
--- a/pkgs/by-name/mr/mrrescue/package.nix
+++ b/pkgs/by-name/mr/mrrescue/package.nix
@@ -4,6 +4,7 @@
   fetchFromGitHub,
   fetchurl,
   love,
+  lua,
   makeWrapper,
   makeDesktopItem,
   strip-nondeterminism,
@@ -40,6 +41,7 @@ stdenv.mkDerivation {
   };
 
   nativeBuildInputs = [
+    lua
     love
     makeWrapper
     strip-nondeterminism
diff --git a/pkgs/by-name/op/openscenegraph/package.nix b/pkgs/by-name/op/openscenegraph/package.nix
index e8b215c96838..36717494c811 100644
--- a/pkgs/by-name/op/openscenegraph/package.nix
+++ b/pkgs/by-name/op/openscenegraph/package.nix
@@ -48,6 +48,8 @@
   libvncserver,
   lasSupport ? false,
   liblas,
+  luaSupport ? false,
+  lua,
   sdlSupport ? false,
   SDL2,
   restSupport ? false,
@@ -105,6 +107,7 @@ stdenv.mkDerivation (finalAttrs: {
     ++ lib.optional pdfSupport poppler
     ++ lib.optional vncSupport libvncserver
     ++ lib.optional lasSupport liblas
+    ++ lib.optional luaSupport lua
     ++ lib.optional sdlSupport SDL2
     ++ lib.optional restSupport asio
     ++ lib.optionals withExamples [ fltk ]
diff --git a/pkgs/by-name/ox/oxwm/package.nix b/pkgs/by-name/ox/oxwm/package.nix
index 554e364fb51e..aa3d944000aa 100644
--- a/pkgs/by-name/ox/oxwm/package.nix
+++ b/pkgs/by-name/ox/oxwm/package.nix
@@ -8,6 +8,7 @@
   libx11,
   libxft,
   libxinerama,
+  lua5_4,
   freetype,
   fontconfig,
   writableTmpDirAsHomeHook,
@@ -39,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxft
     libxinerama
+    lua5_4
     freetype
     fontconfig
   ];
diff --git a/pkgs/by-name/pd/pdns-recursor/package.nix b/pkgs/by-name/pd/pdns-recursor/package.nix
index b7225a31d243..8b5564834f6e 100644
--- a/pkgs/by-name/pd/pdns-recursor/package.nix
+++ b/pkgs/by-name/pd/pdns-recursor/package.nix
@@ -7,6 +7,7 @@
   nixosTests,
   openssl,
   systemd,
+  lua,
   luajit,
   protobuf,
   libsodium,
@@ -47,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     boost
     openssl
     systemd
+    lua
     luajit
     libsodium
     curl
diff --git a/pkgs/by-name/sk/skyemu/package.nix b/pkgs/by-name/sk/skyemu/package.nix
index 4d8f08daa463..e4d13f1a453b 100644
--- a/pkgs/by-name/sk/skyemu/package.nix
+++ b/pkgs/by-name/sk/skyemu/package.nix
@@ -14,6 +14,7 @@
   libx11,
   libxi,
   libxcursor,
+  lua,
   makeDesktopItem,
   copyDesktopItems,
 }:
@@ -48,6 +49,7 @@ stdenv.mkDerivation (finalAttrs: {
     libx11
     libxi
     libxcursor
+    lua
   ];
 
   cmakeFlags = [
diff --git a/pkgs/by-name/sw/swiften/package.nix b/pkgs/by-name/sw/swiften/package.nix
index 2bac847b7f2a..b3ccb17599ee 100644
--- a/pkgs/by-name/sw/swiften/package.nix
+++ b/pkgs/by-name/sw/swiften/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   libidn,
+  lua,
   miniupnpc,
   expat,
   zlib,
@@ -45,6 +46,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     libidn
+    lua
     miniupnpc
     expat
     zlib
diff --git a/pkgs/by-name/te/teeworlds/package.nix b/pkgs/by-name/te/teeworlds/package.nix
index d36a738c125d..6808477dbf63 100644
--- a/pkgs/by-name/te/teeworlds/package.nix
+++ b/pkgs/by-name/te/teeworlds/package.nix
@@ -10,6 +10,7 @@
   libx11,
   libGLU,
   SDL2,
+  lua5_3,
   zlib,
   freetype,
   wavpack,
@@ -77,6 +78,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     python3
+    lua5_3
     zlib
     wavpack
   ]
diff --git a/pkgs/by-name/un/unvanquished/package.nix b/pkgs/by-name/un/unvanquished/package.nix
index ef48c14a251e..bf1133275743 100644
--- a/pkgs/by-name/un/unvanquished/package.nix
+++ b/pkgs/by-name/un/unvanquished/package.nix
@@ -21,6 +21,7 @@
   libvorbis,
   libwebp,
   libx11,
+  lua5,
   makeDesktopItem,
   ncurses,
   nettle,
@@ -157,6 +158,7 @@ stdenv.mkDerivation rec {
     zlib
     ncurses
     geoip
+    lua5
     nettle
     curl
     sdl3
diff --git a/pkgs/by-name/wi/widelands/package.nix b/pkgs/by-name/wi/widelands/package.nix
index 0fd2c8770e3b..ccc9bc3bb6f1 100644
--- a/pkgs/by-name/wi/widelands/package.nix
+++ b/pkgs/by-name/wi/widelands/package.nix
@@ -18,6 +18,7 @@
   icu,
   installShellFiles,
   libpng,
+  lua,
   python3,
   zlib,
   minizip,
@@ -72,6 +73,7 @@ stdenv.mkDerivation rec {
     glew
     icu
     libpng
+    lua
     python3
     zlib
     minizip
diff --git a/pkgs/development/tools/analysis/radare2/default.nix b/pkgs/development/tools/analysis/radare2/default.nix
index 4e6ed2481a76..5888d17bc7a2 100644
--- a/pkgs/development/tools/analysis/radare2/default.nix
+++ b/pkgs/development/tools/analysis/radare2/default.nix
@@ -11,6 +11,7 @@
   libusb-compat-0_1,
   libuv,
   libzip,
+  lua,
   lz4,
   meson,
   ninja,
@@ -27,6 +28,7 @@
   zydis,
   useX11 ? false,
   rubyBindings ? false,
+  luaBindings ? false,
 }:
 let
   binaryninja = fetchFromGitHub {
@@ -104,7 +106,8 @@ stdenv.mkDerivation (finalAttrs: {
     vte
     gtk2
   ]
-  ++ lib.optionals rubyBindings [ ruby ];
+  ++ lib.optionals rubyBindings [ ruby ]
+  ++ lib.optionals luaBindings [ lua ];
 
   propagatedBuildInputs = [
     # radare2 exposes r_lib which depends on these libraries
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index ae4e402e14aa..29453644aeb6 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5202,7 +5202,12 @@ with pkgs;
 
   pycritty = with python3Packages; toPythonApplication pycritty;
 
-  radare2 = callPackage ../development/tools/analysis/radare2 (config.radare or { });
+  radare2 = callPackage ../development/tools/analysis/radare2 (
+    {
+      lua = lua5;
+    }
+    // (config.radare or { })
+  );
 
   rizinPlugins = recurseIntoAttrs rizin.plugins;
 
