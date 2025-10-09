From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bloodspilot-client: move to by-name, modernize
Date: Thu, 09 Oct 2025 11:23:07 +0000
Message-ID: <450247.patch.355e927e8cb7@nixpkgs.nixlore.dev>
In-Reply-To: <450247@nixpkgs.nixlore.dev>
References: <450247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450247/commits/355e927e8cb7d4128898a2afefde1a0a7e77ae2f
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bloodspilot-sdl-window-fix.patch          | 95 +++++++++++++++++++
 .../by-name/bl/bloodspilot-client/package.nix | 47 +++++++++
 pkgs/games/xpilot/bloodspilot-client.nix      | 47 ---------
 .../xpilot/bloodspilot-sdl-window-fix.patch   | 95 -------------------
 pkgs/top-level/all-packages.nix               |  1 -
 5 files changed, 142 insertions(+), 143 deletions(-)
 create mode 100644 pkgs/by-name/bl/bloodspilot-client/bloodspilot-sdl-window-fix.patch
 create mode 100644 pkgs/by-name/bl/bloodspilot-client/package.nix
 delete mode 100644 pkgs/games/xpilot/bloodspilot-client.nix
 delete mode 100644 pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch

diff --git a/pkgs/by-name/bl/bloodspilot-client/bloodspilot-sdl-window-fix.patch b/pkgs/by-name/bl/bloodspilot-client/bloodspilot-sdl-window-fix.patch
new file mode 100644
index 000000000000..8ce71780a0f6
--- /dev/null
+++ b/pkgs/by-name/bl/bloodspilot-client/bloodspilot-sdl-window-fix.patch
@@ -0,0 +1,95 @@
+--- a/src/client/sdl/scrap.c	2012-09-02 11:25:23.000000000 +0200
++++ b/src/client/sdl/scrap.c	2025-03-23 12:01:51.968751308 +0100
+@@ -71,13 +71,13 @@
+ #if defined(X11_SCRAP)
+ /* * */
+ static Display *SDL_Display;
+-static Window SDL_Window;
++static Window BloodsPilot_SDL_Window;
+ static void (*Lock_Display) (void);
+ static void (*Unlock_Display) (void);
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-static HWND SDL_Window;
++static HWND BloodsPilot_SDL_Window;
+ 
+ #elif defined(QNX_SCRAP)
+ /* * */
+@@ -274,7 +274,7 @@
+ /* * */
+ 		if (info.subsystem == SDL_SYSWM_X11) {
+ 			SDL_Display = info.info.x11.display;
+-			SDL_Window = info.info.x11.window;
++			BloodsPilot_SDL_Window = info.info.x11.window;
+ 			Lock_Display = info.info.x11.lock_func;
+ 			Unlock_Display = info.info.x11.unlock_func;
+ 
+@@ -290,7 +290,7 @@
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-		SDL_Window = info.window;
++		BloodsPilot_SDL_Window = info.window;
+ 		retval = 0;
+ 
+ #elif defined(QNX_SCRAP)
+@@ -310,12 +310,12 @@
+ #if defined(X11_SCRAP)
+ /* * */
+ 	Lock_Display();
+-	retval = (XGetSelectionOwner(SDL_Display, XA_PRIMARY) != SDL_Window);
++	retval = (XGetSelectionOwner(SDL_Display, XA_PRIMARY) != BloodsPilot_SDL_Window);
+ 	Unlock_Display();
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-	retval = (GetClipboardOwner() != SDL_Window);
++	retval = (GetClipboardOwner() != BloodsPilot_SDL_Window);
+ 
+ #elif defined(QNX_SCRAP)
+ /* * */
+@@ -346,14 +346,14 @@
+ 				(unsigned char *) dst, dstlen);
+ 		free(dst);
+ 		if (lost_scrap())
+-			XSetSelectionOwner(SDL_Display, XA_PRIMARY, SDL_Window,
++			XSetSelectionOwner(SDL_Display, XA_PRIMARY, BloodsPilot_SDL_Window,
+ 					   CurrentTime);
+ 		Unlock_Display();
+ 	}
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-	if (OpenClipboard(SDL_Window)) {
++	if (OpenClipboard(BloodsPilot_SDL_Window)) {
+ 		HANDLE hMem;
+ 
+ 		hMem = GlobalAlloc((GMEM_MOVEABLE | GMEM_DDESHARE), dstlen);
+@@ -441,7 +441,7 @@
+ 		Lock_Display();
+ 		owner = XGetSelectionOwner(SDL_Display, XA_PRIMARY);
+ 		Unlock_Display();
+-		if ((owner == None) || (owner == SDL_Window)) {
++		if ((owner == None) || (owner == BloodsPilot_SDL_Window)) {
+ 			owner = DefaultRootWindow(SDL_Display);
+ 			selection1 = XA_CUT_BUFFER0;
+ 		}
+@@ -449,7 +449,7 @@
+ 			int selection_response = 0;
+ 			SDL_Event event;
+ 
+-			owner = SDL_Window;
++			owner = BloodsPilot_SDL_Window;
+ 			Lock_Display();
+ 			selection1 = XInternAtom(SDL_Display, "SDL_SELECTION", False);
+ 			XConvertSelection(SDL_Display, XA_PRIMARY, format,
+@@ -485,7 +485,7 @@
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-	if (IsClipboardFormatAvailable(format) && OpenClipboard(SDL_Window)) {
++	if (IsClipboardFormatAvailable(format) && OpenClipboard(BloodsPilot_SDL_Window)) {
+ 		HANDLE hMem;
+ 		char *src;
+ 
diff --git a/pkgs/by-name/bl/bloodspilot-client/package.nix b/pkgs/by-name/bl/bloodspilot-client/package.nix
new file mode 100644
index 000000000000..7436908119bb
--- /dev/null
+++ b/pkgs/by-name/bl/bloodspilot-client/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libX11,
+  SDL,
+  libGLU,
+  libGL,
+  expat,
+  zlib,
+  SDL_ttf,
+  SDL_image,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  version = "1.5.0";
+  pname = "bloodspilot-client";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/bloodspilot/client-sdl/v${finalAttrs.version}/bloodspilot-client-sdl-${finalAttrs.version}.tar.gz";
+    hash = "sha256-svOVg8b33cUpsesd9Xq8PRHvnZFKnxoA/cKqslVJlOM=";
+  };
+
+  patches = [ ./bloodspilot-sdl-window-fix.patch ];
+
+  buildInputs = [
+    libX11
+    SDL
+    SDL_ttf
+    SDL_image
+    libGLU
+    libGL
+    expat
+    zlib
+  ];
+
+  NIX_LDFLAGS = "-lX11";
+
+  meta = {
+    description = "Multiplayer space combat game (client part)";
+    mainProgram = "bloodspilot-client-sdl";
+    homepage = "http://bloodspilot.sf.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/games/xpilot/bloodspilot-client.nix b/pkgs/games/xpilot/bloodspilot-client.nix
deleted file mode 100644
index b87907a3a7f3..000000000000
--- a/pkgs/games/xpilot/bloodspilot-client.nix
+++ /dev/null
@@ -1,47 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libX11,
-  SDL,
-  libGLU,
-  libGL,
-  expat,
-  zlib,
-  SDL_ttf,
-  SDL_image,
-}:
-
-stdenv.mkDerivation rec {
-  version = "1.5.0";
-  pname = "bloodspilot-client";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/bloodspilot/client-sdl/v${version}/bloodspilot-client-sdl-${version}.tar.gz";
-    sha256 = "1qwl95av5an2zl01m7saj6fyy49xpixga7gbn4lwbpgpqs1rbwxj";
-  };
-
-  patches = [ ./bloodspilot-sdl-window-fix.patch ];
-
-  buildInputs = [
-    libX11
-    SDL
-    SDL_ttf
-    SDL_image
-    libGLU
-    libGL
-    expat
-    zlib
-  ];
-
-  NIX_LDFLAGS = "-lX11";
-
-  meta = {
-    description = "Multiplayer space combat game (client part)";
-    mainProgram = "bloodspilot-client-sdl";
-    homepage = "http://bloodspilot.sf.net/";
-    license = lib.licenses.gpl2Plus;
-    maintainers = [ lib.maintainers.raskin ];
-    platforms = lib.platforms.linux;
-  };
-}
diff --git a/pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch b/pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch
deleted file mode 100644
index 8ce71780a0f6..000000000000
--- a/pkgs/games/xpilot/bloodspilot-sdl-window-fix.patch
+++ /dev/null
@@ -1,95 +0,0 @@
---- a/src/client/sdl/scrap.c	2012-09-02 11:25:23.000000000 +0200
-+++ b/src/client/sdl/scrap.c	2025-03-23 12:01:51.968751308 +0100
-@@ -71,13 +71,13 @@
- #if defined(X11_SCRAP)
- /* * */
- static Display *SDL_Display;
--static Window SDL_Window;
-+static Window BloodsPilot_SDL_Window;
- static void (*Lock_Display) (void);
- static void (*Unlock_Display) (void);
- 
- #elif defined(WIN_SCRAP)
- /* * */
--static HWND SDL_Window;
-+static HWND BloodsPilot_SDL_Window;
- 
- #elif defined(QNX_SCRAP)
- /* * */
-@@ -274,7 +274,7 @@
- /* * */
- 		if (info.subsystem == SDL_SYSWM_X11) {
- 			SDL_Display = info.info.x11.display;
--			SDL_Window = info.info.x11.window;
-+			BloodsPilot_SDL_Window = info.info.x11.window;
- 			Lock_Display = info.info.x11.lock_func;
- 			Unlock_Display = info.info.x11.unlock_func;
- 
-@@ -290,7 +290,7 @@
- 
- #elif defined(WIN_SCRAP)
- /* * */
--		SDL_Window = info.window;
-+		BloodsPilot_SDL_Window = info.window;
- 		retval = 0;
- 
- #elif defined(QNX_SCRAP)
-@@ -310,12 +310,12 @@
- #if defined(X11_SCRAP)
- /* * */
- 	Lock_Display();
--	retval = (XGetSelectionOwner(SDL_Display, XA_PRIMARY) != SDL_Window);
-+	retval = (XGetSelectionOwner(SDL_Display, XA_PRIMARY) != BloodsPilot_SDL_Window);
- 	Unlock_Display();
- 
- #elif defined(WIN_SCRAP)
- /* * */
--	retval = (GetClipboardOwner() != SDL_Window);
-+	retval = (GetClipboardOwner() != BloodsPilot_SDL_Window);
- 
- #elif defined(QNX_SCRAP)
- /* * */
-@@ -346,14 +346,14 @@
- 				(unsigned char *) dst, dstlen);
- 		free(dst);
- 		if (lost_scrap())
--			XSetSelectionOwner(SDL_Display, XA_PRIMARY, SDL_Window,
-+			XSetSelectionOwner(SDL_Display, XA_PRIMARY, BloodsPilot_SDL_Window,
- 					   CurrentTime);
- 		Unlock_Display();
- 	}
- 
- #elif defined(WIN_SCRAP)
- /* * */
--	if (OpenClipboard(SDL_Window)) {
-+	if (OpenClipboard(BloodsPilot_SDL_Window)) {
- 		HANDLE hMem;
- 
- 		hMem = GlobalAlloc((GMEM_MOVEABLE | GMEM_DDESHARE), dstlen);
-@@ -441,7 +441,7 @@
- 		Lock_Display();
- 		owner = XGetSelectionOwner(SDL_Display, XA_PRIMARY);
- 		Unlock_Display();
--		if ((owner == None) || (owner == SDL_Window)) {
-+		if ((owner == None) || (owner == BloodsPilot_SDL_Window)) {
- 			owner = DefaultRootWindow(SDL_Display);
- 			selection1 = XA_CUT_BUFFER0;
- 		}
-@@ -449,7 +449,7 @@
- 			int selection_response = 0;
- 			SDL_Event event;
- 
--			owner = SDL_Window;
-+			owner = BloodsPilot_SDL_Window;
- 			Lock_Display();
- 			selection1 = XInternAtom(SDL_Display, "SDL_SELECTION", False);
- 			XConvertSelection(SDL_Display, XA_PRIMARY, format,
-@@ -485,7 +485,7 @@
- 
- #elif defined(WIN_SCRAP)
- /* * */
--	if (IsClipboardFormatAvailable(format) && OpenClipboard(SDL_Window)) {
-+	if (IsClipboardFormatAvailable(format) && OpenClipboard(BloodsPilot_SDL_Window)) {
- 		HANDLE hMem;
- 		char *src;
- 
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d62dc543d9eb..a2941ea8f42c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13738,7 +13738,6 @@ with pkgs;
   xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
 
   bloodspilot-server = callPackage ../games/xpilot/bloodspilot-server.nix { };
-  bloodspilot-client = callPackage ../games/xpilot/bloodspilot-client.nix { };
 
   inherit
     (callPackage ../games/quake2/yquake2 {
