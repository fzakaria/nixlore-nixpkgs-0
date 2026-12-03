From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] maelstrom: 3.0.7 -> 4.0.2
Date: Thu, 03 Dec 2026 20:05:55 +0000
Message-ID: <597188.patch.affdd5d67f60@nixpkgs.nixlore.dev>
In-Reply-To: <597188@nixpkgs.nixlore.dev>
References: <597188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597188/commits/affdd5d67f60108e857d856d8e75a44d71d9e6dd
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../add-maelstrom-netd-include-time.diff      |  12 --
 pkgs/by-name/ma/maelstrom/c++17-fixes.diff    |  32 -----
 .../ma/maelstrom/fix-compilation.patch        |  42 ------
 pkgs/by-name/ma/maelstrom/package.nix         | 131 ++++++++++++++----
 4 files changed, 105 insertions(+), 112 deletions(-)
 delete mode 100644 pkgs/by-name/ma/maelstrom/add-maelstrom-netd-include-time.diff
 delete mode 100644 pkgs/by-name/ma/maelstrom/c++17-fixes.diff
 delete mode 100644 pkgs/by-name/ma/maelstrom/fix-compilation.patch

diff --git a/pkgs/by-name/ma/maelstrom/add-maelstrom-netd-include-time.diff b/pkgs/by-name/ma/maelstrom/add-maelstrom-netd-include-time.diff
deleted file mode 100644
index a4741b40e222..000000000000
--- a/pkgs/by-name/ma/maelstrom/add-maelstrom-netd-include-time.diff
+++ /dev/null
@@ -1,12 +0,0 @@
-diff --git a/Maelstrom-netd.c b/Maelstrom-netd.c
-index 3e6e942..41ed9a5 100644
---- a/Maelstrom-netd.c
-+++ b/Maelstrom-netd.c
-@@ -13,6 +13,7 @@
- #include <arpa/inet.h>
- #include <netdb.h>
- #include <unistd.h>
-+#include <time.h>
-
- /* We wait in a loop for players to connect and tell us how many people
-    are playing.  Then, once all players have connected, then we broadcast
diff --git a/pkgs/by-name/ma/maelstrom/c++17-fixes.diff b/pkgs/by-name/ma/maelstrom/c++17-fixes.diff
deleted file mode 100644
index fa43edfb6747..000000000000
--- a/pkgs/by-name/ma/maelstrom/c++17-fixes.diff
+++ /dev/null
@@ -1,32 +0,0 @@
-diff --git a/fastrand.cpp b/fastrand.cpp
-index 3714f02..d1cf224 100644
---- a/fastrand.cpp
-+++ b/fastrand.cpp
-@@ -30,10 +30,10 @@ Uint32 GetRandSeed(void)
- Uint16 FastRandom(Uint16 range)
- {
- 	Uint16 result;
--	register Uint32 calc;
--	register Uint32 regD0;
--	register Uint32 regD1;
--	register Uint32 regD2;
-+	Uint32 calc;
-+	Uint32 regD0;
-+	Uint32 regD1;
-+	Uint32 regD2;
- 
- #ifdef SERIOUS_DEBUG
-   fprintf(stderr, "FastRandom(%hd)  Seed in: %lu ", range, randomSeed);
-diff --git a/screenlib/SDL_FrameBuf.cpp b/screenlib/SDL_FrameBuf.cpp
-index 2f7b44c..c8e394b 100644
---- a/screenlib/SDL_FrameBuf.cpp
-+++ b/screenlib/SDL_FrameBuf.cpp
-@@ -555,7 +555,7 @@ static inline void memswap(Uint8 *dst, Uint8 *src, Uint8 len)
- 	}
- #else
- 	/* Swap two buffers using a temporary variable */
--	register Uint8 tmp;
-+	Uint8 tmp;
- 
- 	while ( len-- ) {
- 		tmp = *dst;
diff --git a/pkgs/by-name/ma/maelstrom/fix-compilation.patch b/pkgs/by-name/ma/maelstrom/fix-compilation.patch
deleted file mode 100644
index 3fa8980c5ee1..000000000000
--- a/pkgs/by-name/ma/maelstrom/fix-compilation.patch
+++ /dev/null
@@ -1,42 +0,0 @@
-diff -Naur Maelstrom-3.0.7/buttonlist.h Maelstrom-3.0.7-patched/buttonlist.h
---- Maelstrom-3.0.7/buttonlist.h	2000-01-25 11:41:32.000000000 -0500
-+++ Maelstrom-3.0.7-patched/buttonlist.h	2021-02-22 08:34:01.000000000 -0500
-@@ -16,7 +16,7 @@
- 
- 	void Add_Button(Uint16 x, Uint16 y, Uint16 width, Uint16 height, 
- 						void (*callback)(void)) {
--		struct button *belem;
-+        button *belem;
- 		
- 		for ( belem=&button_list; belem->next; belem=belem->next );
- 		belem->next = new button;
-@@ -30,7 +30,7 @@
- 	}
- 
- 	void Activate_Button(Uint16 x, Uint16 y) {
--		struct button *belem;
-+        button *belem;
- 
- 		for ( belem=button_list.next; belem; belem=belem->next ) {
- 			if ( (x >= belem->x1) && (x <= belem->x2) &&
-@@ -42,7 +42,7 @@
- 	}
- 
- 	void Delete_Buttons(void) {
--		struct button *belem, *btemp;
-+        button *belem, *btemp;
- 
- 		for ( belem=button_list.next; belem; ) {
- 			btemp = belem;
-diff -Naur Maelstrom-3.0.7/main.cpp Maelstrom-3.0.7-patched/main.cpp
---- Maelstrom-3.0.7/main.cpp	2021-02-04 11:50:27.000000000 -0500
-+++ Maelstrom-3.0.7-patched/main.cpp	2021-02-22 08:34:34.000000000 -0500
-@@ -153,7 +153,7 @@
- 	error("or\n");
- 	error("Usage: %s <options>\n\n", progname);
- 	error("Where <options> can be any of:\n\n"
--"	-fullscreen		# Run Maelstrom in full-screen mode\n"
-+"	-windowed		# Run Maelstrom in windowed mode\n"
- "	-gamma [0-8]		# Set the gamma correction\n"
- "	-volume [0-8]		# Set the sound volume\n"
- "	-netscores		# Use the world-wide network score server\n"
diff --git a/pkgs/by-name/ma/maelstrom/package.nix b/pkgs/by-name/ma/maelstrom/package.nix
index 3a58566d423a..74c25bcb6e18 100644
--- a/pkgs/by-name/ma/maelstrom/package.nix
+++ b/pkgs/by-name/ma/maelstrom/package.nix
@@ -1,56 +1,135 @@
 {
   lib,
   stdenv,
-  fetchurl,
+  fetchFromGitHub,
+  cmake,
+  copyDesktopItems,
+  libicns,
   makeDesktopItem,
-  SDL2,
-  SDL2_net,
+  makeWrapper,
+  pkg-config,
+  physfs,
+  sdl3,
+  sdl3-net,
+  writeText,
+  nix-update-script,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "maelstrom";
-  version = "3.0.7";
+  version = "4.0.2";
 
-  src = fetchurl {
-    url = "https://www.libsdl.org/projects/Maelstrom/src/Maelstrom-${finalAttrs.version}.tar.gz";
-    sha256 = "0dm0m5wd7amrsa8wnrblkv34sq4v4lglc2wfx8klfkdhyhi06s4k";
+  src = fetchFromGitHub {
+    owner = "libsdl-org";
+    repo = "Maelstrom";
+    tag = "release-${finalAttrs.version}";
+    fetchSubmodules = true;
+    # Only external/physfs/extras is needed, the Steamworks SDK is unfree
+    postFetch = ''
+      rm -r $out/external/{SDL,SDL_net,SteamworksSDK}
+    '';
+    hash = "sha256-jADK5YgHf+5bbgseqY6wcqHdGukjRvVXVt4SOe55EQg=";
   };
 
-  patches = [
-    # this fixes a typedef compilation error with gcc-3.x
-    ./fix-compilation.patch
-    # removes register keyword
-    ./c++17-fixes.diff
-    # fix build with gcc14
-    ./add-maelstrom-netd-include-time.diff
+  strictDeps = true;
+  __structuredAttrs = true;
+
+  nativeBuildInputs = [
+    cmake
+    pkg-config
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    copyDesktopItems
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    libicns
+    makeWrapper
   ];
 
   buildInputs = [
-    SDL2
-    SDL2_net
+    physfs
+    sdl3
+    sdl3-net
+  ];
+
+  cmakeFlags = [
+    (lib.cmakeBool "STANDALONE_INSTALL" false)
+    (lib.cmakeBool "STEAM" false)
+    (lib.cmakeBool "USE_VENDORED_PHYSFS" false)
+    (lib.cmakeBool "USE_VENDORED_SDL" false)
+    (lib.cmakeBool "USE_VENDORED_SDL_NET" false)
   ];
 
-  postInstall = ''
-    mkdir -p $out/bin
-    ln -s $out/games/Maelstrom/Maelstrom $out/bin/maelstrom
-  '';
+  postInstall =
+    let
+      # Same values as in upstream's Xcode project
+      infoPlist = writeText "Info.plist" (
+        lib.generators.toPlist { escape = true; } {
+          CFBundleExecutable = "Maelstrom";
+          CFBundleIconFile = "Maelstrom";
+          CFBundleIdentifier = "org.libsdl.Maelstrom";
+          CFBundleInfoDictionaryVersion = "6.0";
+          CFBundleName = "Maelstrom";
+          CFBundlePackageType = "APPL";
+          CFBundleShortVersionString = finalAttrs.version;
+          CFBundleVersion = finalAttrs.version;
+          LSApplicationCategoryType = "public.app-category.arcade-games";
+          LSMinimumSystemVersion = stdenv.hostPlatform.darwinMinVersion;
+          NSBluetoothAlwaysUsageDescription = "Maelstrom would like to use Bluetooth controllers for input.";
+          NSHighResolutionCapable = true;
+          NSLocalNetworkUsageDescription = "Maelstrom can play with other players on the local network.";
+        }
+      );
+    in
+    lib.optionalString stdenv.hostPlatform.isLinux ''
+      mv $out/bin/Maelstrom $out/bin/maelstrom
+
+      for size in 16 32 64 128 256 512; do
+        install -Dm644 ../Xcode/Assets.xcassets/AppIcon.appiconset/icon-$size.png \
+          $out/share/icons/hicolor/''${size}x$size/apps/maelstrom.png
+      done
+    ''
+    + lib.optionalString stdenv.hostPlatform.isDarwin ''
+      contents=$out/Applications/Maelstrom.app/Contents
+      install -Dm644 ${infoPlist} $contents/Info.plist
+      mkdir -p $contents/{MacOS,Resources}
+      png2icns $contents/Resources/Maelstrom.icns \
+        ../Xcode/Assets.xcassets/AppIcon.appiconset/icon-{16,32,128,256,512,1024}.png
+      mv $out/bin/Maelstrom $contents/MacOS/
+      makeWrapper $contents/MacOS/Maelstrom $out/bin/maelstrom
+    '';
 
   desktopItems = [
     (makeDesktopItem {
       name = "maelstrom";
       exec = "maelstrom";
+      icon = "maelstrom";
       desktopName = "Maelstrom";
-      genericName = "Maelstrom";
-      comment = "An arcade-style game resembling Asteroids";
-      categories = [ "Game" ];
+      comment = finalAttrs.meta.description;
+      categories = [
+        "Game"
+        "ArcadeGame"
+      ];
     })
   ];
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [
+      "--version-regex"
+      "^release-([0-9.]+)$"
+    ];
+  };
+
   meta = {
     description = "Arcade-style game resembling Asteroids";
-    mainProgram = "maelstrom";
-    license = lib.licenses.gpl2Plus;
-    platforms = lib.platforms.all;
+    homepage = "https://github.com/libsdl-org/Maelstrom";
+    changelog = "https://github.com/libsdl-org/Maelstrom/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      zlib
+      cc-by-30 # artwork
+    ];
     maintainers = with lib.maintainers; [ tmountain ];
+    mainProgram = "maelstrom";
+    platforms = lib.platforms.unix;
   };
 })
