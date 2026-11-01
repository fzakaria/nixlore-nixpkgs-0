From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] np2kai: 0.86rev22-unstable-2026-02-08 -> 0.86rev22-unstable-2026-09-05, drop gtk2
Date: Sun, 01 Nov 2026 16:37:00 +0000
Message-ID: <581823.patch.6056d500dfc0@nixpkgs.nixlore.dev>
In-Reply-To: <581823@nixpkgs.nixlore.dev>
References: <581823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581823/commits/6056d500dfc0234611faaddc071be3e86fd32fd9
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 ...t-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch | 33 --------
 ...l-x-fontmng.c-Fix-GlyphMetrics-calls.patch | 72 -----------------
 ...ong-order-of-arguments-to-fgets-call.patch | 27 -------
 pkgs/by-name/np/np2kai/package.nix            | 80 +++++--------------
 4 files changed, 20 insertions(+), 192 deletions(-)
 delete mode 100644 pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
 delete mode 100644 pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
 delete mode 100644 pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch

diff --git a/pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch b/pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
deleted file mode 100644
index 7762e0a27f48..000000000000
--- a/pkgs/by-name/np/np2kai/1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
+++ /dev/null
@@ -1,33 +0,0 @@
-From 3d23274eefcf9c494358662539c29eebd8996cbf Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 23 Feb 2026 17:00:24 +0100
-Subject: [PATCH 1/3] CMakeLists.txt: Fix CMAKE_CXX_FLAGS_{RELEASE,DEBUG} being
- lists of strings
-
-g++ /* ... */ -O2 -Wall -DNDEBUG;-Wno-implicit-function-declaration -Wno-incompatible-pointer-types /* ... */ -o CMakeFiles/sdlnp2kai_sdl2.dir/sound/fmgen/fmgen_file.cpp.o -c /build/source/sound/fmgen/fmgen_file.cpp
-ld: <glibc>/lib/Scrt1.o: in function `_start':
-(.text+0x1b): undefined reference to `main'
-collect2: error: ld returned 1 exit status
-bash: line 1: -Wno-implicit-function-declaration: command not found
----
- CMakeLists.txt | 4 ++--
- 1 file changed, 2 insertions(+), 2 deletions(-)
-
-diff --git a/CMakeLists.txt b/CMakeLists.txt
-index 5a9884f..9c14d94 100644
---- a/CMakeLists.txt
-+++ b/CMakeLists.txt
-@@ -323,8 +323,8 @@ if(NOT CMAKE_BUILD_TYPE)
- endif()
- if(NOT EMSCRIPTEN)
- set(COMMON_C_CXX_FLAGS "-Wno-implicit-function-declaration -Wno-incompatible-pointer-types -Wno-incompatible-function-pointer-types -Wno-int-conversion -fno-sized-deallocation")
--set(CMAKE_CXX_FLAGS_DEBUG "-O0 -g -Wall -DDEBUG -DTRACE" ${COMMON_C_CXX_FLAGS})
--set(CMAKE_CXX_FLAGS_RELEASE "-O2 -Wall -DNDEBUG" ${COMMON_C_CXX_FLAGS})
-+set(CMAKE_CXX_FLAGS_DEBUG "-O0 -g -Wall -DDEBUG -DTRACE ${COMMON_C_CXX_FLAGS}")
-+set(CMAKE_CXX_FLAGS_RELEASE "-O2 -Wall -DNDEBUG ${COMMON_C_CXX_FLAGS}")
- set(CMAKE_CXX_FLAGS_MINSIZEREL "-Os -Wall")
- set(CMAKE_CXX_FLAGS_RELWITHDEBINFO "-Og -g -Wall -DNDEBUG")
- endif()
--- 
-2.52.0
-
diff --git a/pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch b/pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
deleted file mode 100644
index 0cb6c396a30f..000000000000
--- a/pkgs/by-name/np/np2kai/1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
+++ /dev/null
@@ -1,72 +0,0 @@
-From a6b3a5d71c9c31b690f8045ba2fd6d9c529da92c Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 23 Feb 2026 17:18:58 +0100
-Subject: [PATCH 2/3] {sdl,x}/fontmng.c: Fix GlyphMetrics calls
-
-/build/source/sdl/fontmng.c:503:58: error: passing argument 2 of 'TTF_GlyphMetrics' makes integer from pointer without a cast [-Wint-conversion]
-In file included from /build/source/sdl/fontmng.c:20:
-<SDL2_ttf>/include/SDL2/SDL_ttf.h:800:69: note: expected 'Uint16' {aka 'short unsigned int'} but argument is of type 'SDL_Surface *'
----
- sdl/fontmng.c | 8 ++++----
- x/fontmng.c   | 8 ++++----
- 2 files changed, 8 insertions(+), 8 deletions(-)
-
-diff --git a/sdl/fontmng.c b/sdl/fontmng.c
-index 487e563..27b7a47 100644
---- a/sdl/fontmng.c
-+++ b/sdl/fontmng.c
-@@ -498,9 +498,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		{
- #if !defined(_WINDOWS)
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- #endif
- 			for (y = 0; y < fdat->height; y++)
-@@ -532,9 +532,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		{
- #if !defined(_WINDOWS)
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- #endif
- 			for (y = 0; y < fdat->height; y++)
-diff --git a/x/fontmng.c b/x/fontmng.c
-index a284ba6..01ed817 100755
---- a/x/fontmng.c
-+++ b/x/fontmng.c
-@@ -484,9 +484,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		if (_this->fonttype & FDAT_ALIAS)
- 		{
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- 			for (y = 0; y < fdat->height; y++)
- 			{
-@@ -510,9 +510,9 @@ static void TTFGetFont1(FNTMNG _this, FNTDAT fdat, UINT16 c)
- 		else
- 		{
- #if USE_SDL_VERSION >= 3
--			TTF_GetGlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GetGlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #else
--			TTF_GlyphMetrics(_this->ttf_font,s,&minx,NULL,NULL,&maxy,&advance);
-+			TTF_GlyphMetrics(_this->ttf_font,c,&minx,NULL,NULL,&maxy,&advance);
- #endif
- 			for (y = 0; y < fdat->height; y++)
- 			{
--- 
-2.52.0
-
diff --git a/pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch b/pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
deleted file mode 100644
index d7a06cccc55a..000000000000
--- a/pkgs/by-name/np/np2kai/1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
+++ /dev/null
@@ -1,27 +0,0 @@
-From 697fac371b414212526aae25e7c9774f167f4ef3 Mon Sep 17 00:00:00 2001
-From: OPNA2608 <opna2608@protonmail.com>
-Date: Mon, 23 Feb 2026 17:26:26 +0100
-Subject: [PATCH 3/3] sdl/np2.c: Fix wrong order of arguments to fgets call
-
-/build/source/sdl/np2.c:373:19: error: passing argument 2 of 'fgets' makes integer from pointer without a cast [-Wint-conversion]
-/build/source/sdl/np2.c:373:25: error: passing argument 3 of 'fgets' makes pointer from integer without a cast [-Wint-conversion]
----
- sdl/np2.c | 2 +-
- 1 file changed, 1 insertion(+), 1 deletion(-)
-
-diff --git a/sdl/np2.c b/sdl/np2.c
-index 6712ac1..002ee33 100755
---- a/sdl/np2.c
-+++ b/sdl/np2.c
-@@ -370,7 +370,7 @@ char np2_main_read_m3u(const char *file)
- #if defined(__LIBRETRO__)
-   while (filestream_gets(f, line, sizeof(line)) && np2_main_disk_images_count < sizeof(np2_main_disk_images_paths) / MAX_PATH)
- #else
--  while (fgets(f, line, sizeof(line)) && np2_main_disk_images_count < sizeof(np2_main_disk_images_paths) / MAX_PATH)
-+  while (fgets(f, sizeof(line), line) && np2_main_disk_images_count < sizeof(np2_main_disk_images_paths) / MAX_PATH)
- #endif
-   {
-     if (line[0] == '#')
--- 
-2.52.0
-
diff --git a/pkgs/by-name/np/np2kai/package.nix b/pkgs/by-name/np/np2kai/package.nix
index 947addd0aa32..4448b4c31cd8 100644
--- a/pkgs/by-name/np/np2kai/package.nix
+++ b/pkgs/by-name/np/np2kai/package.nix
@@ -5,100 +5,60 @@
   unstableGitUpdater,
   writeShellApplication,
   cmake,
-  fontconfig,
-  freetype,
-  glib,
-  gtk2,
+  libcdio,
+  libpng,
   libusb1,
-  libx11,
   openssl,
   pkg-config,
-  SDL2,
-  SDL2_ttf,
-
-  enable16Bit ? true,
-  enableX11 ? stdenv.hostPlatform.isLinux,
+  sdl3,
+  sdl3-ttf,
+  zlib,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "np2kai";
-  version = "0.86rev22-unstable-2026-02-08";
+  version = "0.86rev22-unstable-2026-09-05";
 
   src = fetchFromGitHub {
     owner = "AZO234";
     repo = "NP2kai";
-    rev = "44c8a8c61640f2d5476af5224dbd88a36079f45d";
-    hash = "sha256-zLhUkUojsjMYN75jsPa3OHOdv79MmMVvwlvuYC6NZqA=";
+    rev = "5939e0c6d5985c4c08fc70f289a83290e5d3e6f7";
+    hash = "sha256-b7l/0V9+Wb7ytVCq9oNESLqbZTKJGaICT8A4v/YMXEA=";
+    fetchSubmodules = true;
   };
 
-  patches = [
-    # https://github.com/AZO234/NP2kai/pull/202
-    ./1001-CMakeLists.txt-Fix-CMAKE_CXX_FLAGS_-RELEASE-DEBUG.patch
-    ./1002-sdl-x-fontmng.c-Fix-GlyphMetrics-calls.patch
-    ./1003-sdl-np2.c-Fix-wrong-order-of-arguments-to-fgets-call.patch
-  ];
-
   # - Don't require Git
   postPatch = ''
     substituteInPlace CMakeLists.txt \
       --replace-fail 'if(NOT git_result EQUAL 0)' 'if(FALSE)'
-  ''
-  # Directory included is <SDL2_ttf>/include/SDL2
-  + ''
-    substituteInPlace {sdl,x}/fontmng.c \
-      --replace-fail '<SDL2_ttf/SDL_ttf.h>' '<SDL_ttf.h>'
-  ''
-  # https://github.com/AZO234/NP2kai/issues/203
-  # This really needs to be adjusted abit to really be POSIX-compliant & still Windows-compatible, but at least on Linux this should be fine...
-  + ''
-    substituteInPlace network/net.c \
-      --replace-fail 'np2net_hThreadR = NULL' 'np2net_hThreadR = 0' \
-      --replace-fail 'np2net_hThreadW = NULL' 'np2net_hThreadW = 0'
-  ''
-  # Stub out the IDE dialogue when the target doesn't support IDE
-  # https://github.com/AZO234/NP2kai/issues/204
-  + ''
-    echo '#ifdef SUPPORT_IDEIO' > tmp
-    cat x/gtk2/dialog_ide.c >> tmp
-    echo '#endif' >> tmp
-    mv tmp x/gtk2/dialog_ide.c
   '';
 
   strictDeps = true;
 
   nativeBuildInputs = [
     cmake
-  ]
-  ++ lib.optionals enableX11 [
     pkg-config
   ];
 
   buildInputs = [
+    libcdio
+    libpng
     libusb1
     openssl
-    SDL2
-    SDL2_ttf
-  ]
-  ++ lib.optionals enableX11 [
-    fontconfig
-    freetype
-    glib
-    gtk2
-    libx11
+    sdl3
+    sdl3-ttf
+    zlib
   ];
 
   cmakeFlags = [
     (lib.strings.cmakeBool "BUILD_SDL" true)
-    (lib.strings.cmakeBool "BUILD_X" enableX11)
-    (lib.strings.cmakeBool "BUILD_I286" enable16Bit)
+    (lib.strings.cmakeBool "BUILD_WX" false)
+    (lib.strings.cmakeBool "BUILD_X" false)
     (lib.strings.cmakeBool "BUILD_HAXM" false)
-
-    (lib.strings.cmakeBool "USE_SDL3" false) # WIP, doesn't really seem to build yet
-    (lib.strings.cmakeBool "USE_SDL2" true)
-    (lib.strings.cmakeBool "USE_SDL" true)
-    (lib.strings.cmakeBool "USE_SDL_TTF" true)
-    (lib.strings.cmakeBool "USE_X" enableX11)
     (lib.strings.cmakeBool "USE_HAXM" false)
+    (lib.strings.cmakeFeature "USE_SDL" "3")
+    # On this branch, BUILD_I286 builds the i286 targets instead of the IA-32 ones
+    (lib.strings.cmakeBool "BUILD_I286" false)
   ];
 
   env = {
@@ -125,7 +85,7 @@ stdenv.mkDerivation (finalAttrs: {
     # This is a fork from the original np2, which lacked any licensing information for most of its code -> Unfree
     license = lib.licenses.unfree;
     maintainers = [ ];
-    mainProgram = "${if enableX11 then "x" else "sdl"}np21kai";
+    mainProgram = "sdlnp21kai";
     platforms = lib.platforms.x86;
   };
 })
