From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] ufoai: add darwin support
Date: Fri, 27 Nov 2026 22:42:07 +0000
Message-ID: <594366.patch.cb6feb29b35c@nixpkgs.nixlore.dev>
In-Reply-To: <594366@nixpkgs.nixlore.dev>
References: <594366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594366/commits/cb6feb29b35c75d20f407d364152e545a52eec10
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../uf/ufoai/darwin-fullscreen-desktop.patch  | 44 ++++++++++++++++++
 pkgs/by-name/uf/ufoai/package.nix             | 45 +++++++++++++++++--
 2 files changed, 85 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/uf/ufoai/darwin-fullscreen-desktop.patch

diff --git a/pkgs/by-name/uf/ufoai/darwin-fullscreen-desktop.patch b/pkgs/by-name/uf/ufoai/darwin-fullscreen-desktop.patch
new file mode 100644
index 000000000000..0aa60035efaa
--- /dev/null
+++ b/pkgs/by-name/uf/ufoai/darwin-fullscreen-desktop.patch
@@ -0,0 +1,44 @@
+diff -ru a/src/client/input/cl_input.cpp b/src/client/input/cl_input.cpp
+--- a/src/client/input/cl_input.cpp
++++ b/src/client/input/cl_input.cpp
+@@ -893,7 +893,7 @@
+ #if SDL_VERSION_ATLEAST(2,0,0)
+ 	const int mask = SDL_WINDOW_FULLSCREEN_DESKTOP;
+ 	const bool isFullScreen = SDL_GetWindowFlags(cls.window) & mask;
+-	SDL_SetWindowFullscreen(cls.window, isFullScreen ? 0 : SDL_WINDOW_FULLSCREEN);
++	SDL_SetWindowFullscreen(cls.window, isFullScreen ? 0 : SDL_WINDOW_FULLSCREEN_DESKTOP);
+ 	return SDL_GetWindowFlags(cls.window) & mask;
+ #else
+ #ifdef _WIN32
+diff -ru a/src/client/renderer/r_main.cpp b/src/client/renderer/r_main.cpp
+--- a/src/client/renderer/r_main.cpp
++++ b/src/client/renderer/r_main.cpp
+@@ -696,6 +696,16 @@
+ 	}
+ 	newCtx.width = vidmode.width;
+ 	newCtx.height = vidmode.height;
++#if SDL_VERSION_ATLEAST(2,0,0)
++	/* fullscreen uses the desktop's mode, so render at the desktop's size */
++	if (newCtx.fullscreen) {
++		SDL_DisplayMode desktopMode;
++		if (SDL_GetDesktopDisplayMode(0, &desktopMode) == 0) {
++			newCtx.width = desktopMode.w;
++			newCtx.height = desktopMode.h;
++		}
++	}
++#endif
+ 	result = R_InitGraphics(&newCtx);
+ 	if (!result) {
+ 		/* failed, revert */
+diff -ru a/src/client/renderer/r_sdl.cpp b/src/client/renderer/r_sdl.cpp
+--- a/src/client/renderer/r_sdl.cpp
++++ b/src/client/renderer/r_sdl.cpp
+@@ -215,7 +215,7 @@
+ 	flags = SDL_WINDOW_OPENGL | SDL_WINDOW_SHOWN;
+ 
+ 	if (context->fullscreen)
+-		flags |= SDL_WINDOW_FULLSCREEN | SDL_WINDOW_BORDERLESS;
++		flags |= SDL_WINDOW_FULLSCREEN_DESKTOP;
+ 
+ 	const int videoDrivers = SDL_GetNumVideoDrivers();
+ 	for (int i = 0; i < videoDrivers; ++i) {
diff --git a/pkgs/by-name/uf/ufoai/package.nix b/pkgs/by-name/uf/ufoai/package.nix
index 1df42c07b945..27e477f1fb31 100644
--- a/pkgs/by-name/uf/ufoai/package.nix
+++ b/pkgs/by-name/uf/ufoai/package.nix
@@ -6,6 +6,7 @@
   fetchurl,
   installShellFiles,
   makeDesktopItem,
+  makeWrapper,
   pkg-config,
   libtheora,
   xvidcore,
@@ -45,9 +46,13 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-XnBqQkr/ai6jCkx5gSnWME6Jc4fq34CFKBKbUSt9zbA=";
   };
 
+  # switching the display mode for fullscreen breaks the mouse on macOS, so
+  # use the desktop's mode and render at its size instead
+  patches = lib.optionals stdenv.hostPlatform.isDarwin [ ./darwin-fullscreen-desktop.patch ];
+
   env = {
     # to avoid occasional runtime error in finding libgcc_s.so.1
-    NIX_CFLAGS_LINK = "-lgcc_s";
+    NIX_CFLAGS_LINK = lib.optionalString stdenv.hostPlatform.isLinux "-lgcc_s";
   };
 
   preConfigure = ''tar xvf "${finalAttrs.srcData}"'';
@@ -66,7 +71,8 @@ stdenv.mkDerivation (finalAttrs: {
     copyDesktopItems
     installShellFiles
     pkg-config
-  ];
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ makeWrapper ];
 
   buildInputs = [
     libtheora
@@ -95,7 +101,38 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm644 src/ports/linux/ufo.png $out/share/icons/hicolor/32x32/apps/ufoai.png
     install -Dm644 src/ports/linux/ufoded.png $out/share/icons/hicolor/32x32/apps/ufoded.png
     installManPage debian/ufo.6 debian/ufoded.6 debian/ufo2map.6
-  '';
+  ''
+  # upstream's macOS bundle layout: the game changes into the bundle at
+  # startup and expects its data in UFOAI.app/base
+  + lib.optionalString stdenv.hostPlatform.isDarwin (
+    let
+      # not included in GitHub's source archive
+      bundleFile =
+        path: hash:
+        fetchurl {
+          url = "https://raw.githubusercontent.com/ufoaiorg/ufoai/${finalAttrs.src.rev}/contrib/installer/mac/UFOAI.app/Contents/${path}";
+          inherit hash;
+        };
+    in
+    ''
+      app=$out/Applications/UFOAI.app
+      mkdir -p $app/Contents/{MacOS,Resources}
+      mv $out/games/ufo/{ufo,ufoded,ufo2map,ufomodel,ufoslicer} $app/Contents/MacOS/
+      mv $out/games/ufo/base $app/base
+      rmdir $out/games/ufo $out/games
+
+      substitute ${bundleFile "Info.plist.in" "sha256-oRjLMbXUqEXP/1w3LdogdGJT7/73LE4kpLcPZFqoglo="} \
+        $app/Contents/Info.plist \
+        --replace-fail @UFOAI_VERSION@ ${lib.versions.majorMinor finalAttrs.version}
+      install -Dm644 ${bundleFile "Resources/ufo.icns" "sha256-gnndStojWNflOyc7uDKVlY9Kb0pkBz36y+un39Yy4ac="} \
+        $app/Contents/Resources/ufo.icns
+
+      for prog in ufo ufoded; do
+        rm $out/bin/$prog
+        makeWrapper $app/Contents/MacOS/$prog $out/bin/$prog
+      done
+    ''
+  );
 
   desktopItems = [
     (makeDesktopItem {
@@ -128,7 +165,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Squad-based tactical strategy game in the tradition of X-Com";
     license = lib.licenses.gpl2Plus;
     maintainers = with lib.maintainers; [ iedame ];
-    platforms = lib.platforms.linux;
+    platforms = lib.platforms.linux ++ lib.platforms.darwin;
     hydraPlatforms = [ ];
   };
 })
