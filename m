From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] xpilot-ng: move to by-name, modernize
Date: Thu, 09 Oct 2025 11:23:06 +0000
Message-ID: <450247.patch.c4028683adfe@nixpkgs.nixlore.dev>
In-Reply-To: <450247@nixpkgs.nixlore.dev>
References: <450247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450247/commits/c4028683adfe6384b4ed7c8b4dcf36ec8dbdbf6c
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpilot-ng/package.nix         |  50 ++++++
 .../xp/xpilot-ng/xpilot-ng-gcc-14-fix.patch   | 168 ++++++++++++++++++
 .../xpilot-ng/xpilot-ng-sdl-window-fix.patch  |  96 ++++++++++
 pkgs/games/xpilot/default.nix                 |  50 ------
 pkgs/games/xpilot/xpilot-ng-gcc-14-fix.patch  | 168 ------------------
 .../xpilot/xpilot-ng-sdl-window-fix.patch     |  96 ----------
 pkgs/top-level/all-packages.nix               |   1 -
 7 files changed, 314 insertions(+), 315 deletions(-)
 create mode 100644 pkgs/by-name/xp/xpilot-ng/package.nix
 create mode 100644 pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-14-fix.patch
 create mode 100644 pkgs/by-name/xp/xpilot-ng/xpilot-ng-sdl-window-fix.patch
 delete mode 100644 pkgs/games/xpilot/default.nix
 delete mode 100644 pkgs/games/xpilot/xpilot-ng-gcc-14-fix.patch
 delete mode 100644 pkgs/games/xpilot/xpilot-ng-sdl-window-fix.patch

diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
new file mode 100644
index 000000000000..b5e54059c896
--- /dev/null
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  libX11,
+  libSM,
+  libXext,
+  SDL,
+  libGLU,
+  libGL,
+  expat,
+  SDL_ttf,
+  SDL_image,
+  zlib,
+  libXxf86misc,
+}:
+stdenv.mkDerivation (finalAttrs: {
+  pname = "xpilot-ng";
+  version = "4.7.3";
+  src = fetchurl {
+    url = "mirror://sourceforge/xpilot/xpilot_ng/xpilot-ng-${finalAttrs.version}/xpilot-ng-${finalAttrs.version}.tar.gz";
+    hash = "sha256-8ocJPHV6cSMgAPIQ7kpO3szJ6K8IF9W+QwhOhK69Rwk=";
+  };
+  buildInputs = [
+    libX11
+    libSM
+    libXext
+    SDL
+    SDL_ttf
+    SDL_image
+    libGLU
+    libGL
+    expat
+    zlib
+    libXxf86misc
+  ];
+
+  patches = [
+    ./xpilot-ng-gcc-14-fix.patch
+    ./xpilot-ng-sdl-window-fix.patch
+  ];
+
+  meta = {
+    description = "Multiplayer X11 space combat game";
+    homepage = "http://xpilot.sf.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-14-fix.patch b/pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-14-fix.patch
new file mode 100644
index 000000000000..e66ed96971fe
--- /dev/null
+++ b/pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-14-fix.patch
@@ -0,0 +1,168 @@
+diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/mapedit/proto.h xpilot-ng-4.7.3-fixed/src/mapedit/proto.h
+--- xpilot-ng-4.7.3/src/mapedit/proto.h	2010-03-05 02:03:49.000000000 +0100
++++ xpilot-ng-4.7.3-fixed/src/mapedit/proto.h	2024-12-31 14:25:55.790083767 +0100
+@@ -73,15 +73,15 @@
+ int ResizeWidth(HandlerInfo_t info);
+ int ResizeHeight(HandlerInfo_t info);
+ int OpenPreferencesPopup(HandlerInfo_t info);
+-int OpenMapInfoPopup(void);
+-int OpenRobotsPopup(void);
+-int OpenVisibilityPopup(void);
+-int OpenCannonsPopup(void);
+-int OpenRoundsPopup(void);
+-int OpenInitItemsPopup(void);
+-int OpenMaxItemsPopup(void);
+-int OpenProbsPopup(void);
+-int OpenScoringPopup(void);
++int OpenMapInfoPopup(HandlerInfo_t info);
++int OpenRobotsPopup(HandlerInfo_t info);
++int OpenVisibilityPopup(HandlerInfo_t info);
++int OpenCannonsPopup(HandlerInfo_t info);
++int OpenRoundsPopup(HandlerInfo_t info);
++int OpenInitItemsPopup(HandlerInfo_t info);
++int OpenMaxItemsPopup(HandlerInfo_t info);
++int OpenProbsPopup(HandlerInfo_t info);
++int OpenScoringPopup(HandlerInfo_t info);
+ int ValidateCoordHandler(HandlerInfo_t info);
+ int ShowHoles(HandlerInfo_t info);
+ char MapData(int x, int y);
+diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/mapedit/tools.c xpilot-ng-4.7.3-fixed/src/mapedit/tools.c
+--- xpilot-ng-4.7.3/src/mapedit/tools.c	2010-03-05 02:03:49.000000000 +0100
++++ xpilot-ng-4.7.3-fixed/src/mapedit/tools.c	2024-12-31 14:26:29.168082279 +0100
+@@ -747,7 +747,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenMapInfoPopup()
++int OpenMapInfoPopup(HandlerInfo_t info)
+ {
+     Window *temp;
+ 
+@@ -790,7 +790,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenRobotsPopup()
++int OpenRobotsPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, robots);
+     return 0;
+@@ -801,7 +801,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenVisibilityPopup()
++int OpenVisibilityPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, visibility);
+     return 0;
+@@ -812,7 +812,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenCannonsPopup()
++int OpenCannonsPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, cannons);
+     return 0;
+@@ -823,7 +823,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenRoundsPopup()
++int OpenRoundsPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, rounds);
+     return 0;
+@@ -834,7 +834,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenInitItemsPopup()
++int OpenInitItemsPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, inititems);
+     return 0;
+@@ -845,7 +845,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenMaxItemsPopup()
++int OpenMaxItemsPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, maxitems);
+     return 0;
+@@ -856,7 +856,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenProbsPopup()
++int OpenProbsPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, probs);
+     return 0;
+@@ -867,7 +867,7 @@
+ /* Arguments :                                                             */
+ /* Purpose :                                                               */
+ /***************************************************************************/
+-int OpenScoringPopup()
++int OpenScoringPopup(HandlerInfo_t info)
+ {
+     XMapWindow(display, scoring);
+     return 0;
+diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/server/suibotdef.c xpilot-ng-4.7.3-fixed/src/server/suibotdef.c
+--- xpilot-ng-4.7.3/src/server/suibotdef.c	2010-03-05 02:03:49.000000000 +0100
++++ xpilot-ng-4.7.3-fixed/src/server/suibotdef.c	2024-12-31 14:07:28.316133143 +0100
+@@ -338,12 +338,6 @@
+ 
+ /* } */
+ 
+-struct collans {
+-    int line;
+-    int point;
+-    clvec_t moved;
+-};
+-
+ static bool Wall_in_between_points(int cx1, int cy1, int cx2, int cy2);
+ static bool Wall_in_between_points(int cx1, int cy1, int cx2, int cy2){ /* Wall between two given points?*/
+   
+@@ -405,7 +399,7 @@
+   /* ignore if there is enough time to deal with this object  later */
+   if((time_until_closest < 0) || (time_until_closest > maxtime))
+     /*option instead of fixed value: options.dodgetime))*/
+-    return;
++    return false;
+ 
+   /* get the square of the distance */
+   sqdistance =
+diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/server/walls.c xpilot-ng-4.7.3-fixed/src/server/walls.c
+--- xpilot-ng-4.7.3/src/server/walls.c	2010-03-05 02:03:49.000000000 +0100
++++ xpilot-ng-4.7.3-fixed/src/server/walls.c	2024-12-31 14:09:46.086127001 +0100
+@@ -54,12 +54,6 @@
+ #error "This code assumes that negative numbers round upwards."
+ #endif
+ 
+-struct collans {
+-    int line;
+-    int point;
+-    clvec_t moved;
+-};
+-
+ struct tl2 {
+     int base;
+     int x;
+diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/server/walls.h xpilot-ng-4.7.3-fixed/src/server/walls.h
+--- xpilot-ng-4.7.3/src/server/walls.h	2010-03-05 02:03:49.000000000 +0100
++++ xpilot-ng-4.7.3-fixed/src/server/walls.h	2024-12-31 14:04:50.198140193 +0100
+@@ -187,4 +187,11 @@
+ 
+ extern int num_polys, num_pstyles, num_estyles, num_bstyles;
+ 
++struct collans {
++    int line;
++    int point;
++    clvec_t moved;
++};
++
++extern void Move_point(const move_t *move, struct collans *answer);
+ #endif
diff --git a/pkgs/by-name/xp/xpilot-ng/xpilot-ng-sdl-window-fix.patch b/pkgs/by-name/xp/xpilot-ng/xpilot-ng-sdl-window-fix.patch
new file mode 100644
index 000000000000..d1dfa7b16c2a
--- /dev/null
+++ b/pkgs/by-name/xp/xpilot-ng/xpilot-ng-sdl-window-fix.patch
@@ -0,0 +1,96 @@
+XPilot-NG uses SDL_Window (now an SDL type name) as a variable name
+
+--- a/src/client/sdl/scrap.c	2025-03-23 11:48:45.045699445 +0100
++++ b.src/client/sdl/scrap.c	2025-03-23 11:48:48.773699690 +0100
+@@ -57,13 +57,13 @@
+ #if defined(X11_SCRAP)
+ /* * */
+ static Display *SDL_Display;
+-static Window SDL_Window;
++static Window XPilot_SDL_Window;
+ static void (*Lock_Display)(void);
+ static void (*Unlock_Display)(void);
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-static HWND SDL_Window;
++static HWND XPilot_SDL_Window;
+ 
+ #elif defined(QNX_SCRAP)
+ /* * */
+@@ -285,7 +285,7 @@
+       if ( info.subsystem == SDL_SYSWM_X11 )
+         {
+           SDL_Display = info.info.x11.display;
+-          SDL_Window = info.info.x11.window;
++          XPilot_SDL_Window = info.info.x11.window;
+           Lock_Display = info.info.x11.lock_func;
+           Unlock_Display = info.info.x11.unlock_func;
+ 
+@@ -302,7 +302,7 @@
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-      SDL_Window = info.window;
++      XPilot_SDL_Window = info.window;
+       retval = 0;
+ 
+ #elif defined(QNX_SCRAP)
+@@ -323,12 +323,12 @@
+ #if defined(X11_SCRAP)
+ /* * */
+   Lock_Display();
+-  retval = ( XGetSelectionOwner(SDL_Display, XA_PRIMARY) != SDL_Window );
++  retval = ( XGetSelectionOwner(SDL_Display, XA_PRIMARY) != XPilot_SDL_Window );
+   Unlock_Display();
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-  retval = ( GetClipboardOwner() != SDL_Window );
++  retval = ( GetClipboardOwner() != XPilot_SDL_Window );
+ 
+ #elif defined(QNX_SCRAP)
+ /* * */
+@@ -360,13 +360,13 @@
+         XA_CUT_BUFFER0, format, 8, PropModeReplace, (unsigned char *)dst, dstlen);
+       free(dst);
+       if ( lost_scrap() )
+-        XSetSelectionOwner(SDL_Display, XA_PRIMARY, SDL_Window, CurrentTime);
++        XSetSelectionOwner(SDL_Display, XA_PRIMARY, XPilot_SDL_Window, CurrentTime);
+       Unlock_Display();
+     }
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-  if ( OpenClipboard(SDL_Window) )
++  if ( OpenClipboard(XPilot_SDL_Window) )
+     {
+       HANDLE hMem;
+ 
+@@ -461,7 +461,7 @@
+     Lock_Display();
+     owner = XGetSelectionOwner(SDL_Display, XA_PRIMARY);
+     Unlock_Display();
+-    if ( (owner == None) || (owner == SDL_Window) )
++    if ( (owner == None) || (owner == XPilot_SDL_Window) )
+       {
+         owner = DefaultRootWindow(SDL_Display);
+         selection1 = XA_CUT_BUFFER0;
+@@ -471,7 +471,7 @@
+         int selection_response = 0;
+         SDL_Event event;
+ 
+-        owner = SDL_Window;
++        owner = XPilot_SDL_Window;
+         Lock_Display();
+         selection1 = XInternAtom(SDL_Display, "SDL_SELECTION", False);
+         XConvertSelection(SDL_Display, XA_PRIMARY, format,
+@@ -511,7 +511,7 @@
+ 
+ #elif defined(WIN_SCRAP)
+ /* * */
+-  if ( IsClipboardFormatAvailable(format) && OpenClipboard(SDL_Window) )
++  if ( IsClipboardFormatAvailable(format) && OpenClipboard(XPilot_SDL_Window) )
+     {
+       HANDLE hMem;
+       char *src;
diff --git a/pkgs/games/xpilot/default.nix b/pkgs/games/xpilot/default.nix
deleted file mode 100644
index 11ccbc8d5a74..000000000000
--- a/pkgs/games/xpilot/default.nix
+++ /dev/null
@@ -1,50 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  libX11,
-  libSM,
-  libXext,
-  SDL,
-  libGLU,
-  libGL,
-  expat,
-  SDL_ttf,
-  SDL_image,
-  zlib,
-  libXxf86misc,
-}:
-stdenv.mkDerivation rec {
-  pname = "xpilot-ng";
-  version = "4.7.3";
-  src = fetchurl {
-    url = "mirror://sourceforge/xpilot/xpilot_ng/${pname}-${version}/${pname}-${version}.tar.gz";
-    sha256 = "02a7pnp88kh88fzda5q8mzlckk6y9r5fw47j00h26wbsfly0k1zj";
-  };
-  buildInputs = [
-    libX11
-    libSM
-    libXext
-    SDL
-    SDL_ttf
-    SDL_image
-    libGLU
-    libGL
-    expat
-    zlib
-    libXxf86misc
-  ];
-
-  patches = [
-    ./xpilot-ng-gcc-14-fix.patch
-    ./xpilot-ng-sdl-window-fix.patch
-  ];
-
-  meta = with lib; {
-    description = "Multiplayer X11 space combat game";
-    homepage = "http://xpilot.sf.net/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/games/xpilot/xpilot-ng-gcc-14-fix.patch b/pkgs/games/xpilot/xpilot-ng-gcc-14-fix.patch
deleted file mode 100644
index e66ed96971fe..000000000000
--- a/pkgs/games/xpilot/xpilot-ng-gcc-14-fix.patch
+++ /dev/null
@@ -1,168 +0,0 @@
-diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/mapedit/proto.h xpilot-ng-4.7.3-fixed/src/mapedit/proto.h
---- xpilot-ng-4.7.3/src/mapedit/proto.h	2010-03-05 02:03:49.000000000 +0100
-+++ xpilot-ng-4.7.3-fixed/src/mapedit/proto.h	2024-12-31 14:25:55.790083767 +0100
-@@ -73,15 +73,15 @@
- int ResizeWidth(HandlerInfo_t info);
- int ResizeHeight(HandlerInfo_t info);
- int OpenPreferencesPopup(HandlerInfo_t info);
--int OpenMapInfoPopup(void);
--int OpenRobotsPopup(void);
--int OpenVisibilityPopup(void);
--int OpenCannonsPopup(void);
--int OpenRoundsPopup(void);
--int OpenInitItemsPopup(void);
--int OpenMaxItemsPopup(void);
--int OpenProbsPopup(void);
--int OpenScoringPopup(void);
-+int OpenMapInfoPopup(HandlerInfo_t info);
-+int OpenRobotsPopup(HandlerInfo_t info);
-+int OpenVisibilityPopup(HandlerInfo_t info);
-+int OpenCannonsPopup(HandlerInfo_t info);
-+int OpenRoundsPopup(HandlerInfo_t info);
-+int OpenInitItemsPopup(HandlerInfo_t info);
-+int OpenMaxItemsPopup(HandlerInfo_t info);
-+int OpenProbsPopup(HandlerInfo_t info);
-+int OpenScoringPopup(HandlerInfo_t info);
- int ValidateCoordHandler(HandlerInfo_t info);
- int ShowHoles(HandlerInfo_t info);
- char MapData(int x, int y);
-diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/mapedit/tools.c xpilot-ng-4.7.3-fixed/src/mapedit/tools.c
---- xpilot-ng-4.7.3/src/mapedit/tools.c	2010-03-05 02:03:49.000000000 +0100
-+++ xpilot-ng-4.7.3-fixed/src/mapedit/tools.c	2024-12-31 14:26:29.168082279 +0100
-@@ -747,7 +747,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenMapInfoPopup()
-+int OpenMapInfoPopup(HandlerInfo_t info)
- {
-     Window *temp;
- 
-@@ -790,7 +790,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenRobotsPopup()
-+int OpenRobotsPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, robots);
-     return 0;
-@@ -801,7 +801,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenVisibilityPopup()
-+int OpenVisibilityPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, visibility);
-     return 0;
-@@ -812,7 +812,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenCannonsPopup()
-+int OpenCannonsPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, cannons);
-     return 0;
-@@ -823,7 +823,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenRoundsPopup()
-+int OpenRoundsPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, rounds);
-     return 0;
-@@ -834,7 +834,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenInitItemsPopup()
-+int OpenInitItemsPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, inititems);
-     return 0;
-@@ -845,7 +845,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenMaxItemsPopup()
-+int OpenMaxItemsPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, maxitems);
-     return 0;
-@@ -856,7 +856,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenProbsPopup()
-+int OpenProbsPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, probs);
-     return 0;
-@@ -867,7 +867,7 @@
- /* Arguments :                                                             */
- /* Purpose :                                                               */
- /***************************************************************************/
--int OpenScoringPopup()
-+int OpenScoringPopup(HandlerInfo_t info)
- {
-     XMapWindow(display, scoring);
-     return 0;
-diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/server/suibotdef.c xpilot-ng-4.7.3-fixed/src/server/suibotdef.c
---- xpilot-ng-4.7.3/src/server/suibotdef.c	2010-03-05 02:03:49.000000000 +0100
-+++ xpilot-ng-4.7.3-fixed/src/server/suibotdef.c	2024-12-31 14:07:28.316133143 +0100
-@@ -338,12 +338,6 @@
- 
- /* } */
- 
--struct collans {
--    int line;
--    int point;
--    clvec_t moved;
--};
--
- static bool Wall_in_between_points(int cx1, int cy1, int cx2, int cy2);
- static bool Wall_in_between_points(int cx1, int cy1, int cx2, int cy2){ /* Wall between two given points?*/
-   
-@@ -405,7 +399,7 @@
-   /* ignore if there is enough time to deal with this object  later */
-   if((time_until_closest < 0) || (time_until_closest > maxtime))
-     /*option instead of fixed value: options.dodgetime))*/
--    return;
-+    return false;
- 
-   /* get the square of the distance */
-   sqdistance =
-diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/server/walls.c xpilot-ng-4.7.3-fixed/src/server/walls.c
---- xpilot-ng-4.7.3/src/server/walls.c	2010-03-05 02:03:49.000000000 +0100
-+++ xpilot-ng-4.7.3-fixed/src/server/walls.c	2024-12-31 14:09:46.086127001 +0100
-@@ -54,12 +54,6 @@
- #error "This code assumes that negative numbers round upwards."
- #endif
- 
--struct collans {
--    int line;
--    int point;
--    clvec_t moved;
--};
--
- struct tl2 {
-     int base;
-     int x;
-diff -r -U3 -x '.*.sw?' xpilot-ng-4.7.3/src/server/walls.h xpilot-ng-4.7.3-fixed/src/server/walls.h
---- xpilot-ng-4.7.3/src/server/walls.h	2010-03-05 02:03:49.000000000 +0100
-+++ xpilot-ng-4.7.3-fixed/src/server/walls.h	2024-12-31 14:04:50.198140193 +0100
-@@ -187,4 +187,11 @@
- 
- extern int num_polys, num_pstyles, num_estyles, num_bstyles;
- 
-+struct collans {
-+    int line;
-+    int point;
-+    clvec_t moved;
-+};
-+
-+extern void Move_point(const move_t *move, struct collans *answer);
- #endif
diff --git a/pkgs/games/xpilot/xpilot-ng-sdl-window-fix.patch b/pkgs/games/xpilot/xpilot-ng-sdl-window-fix.patch
deleted file mode 100644
index d1dfa7b16c2a..000000000000
--- a/pkgs/games/xpilot/xpilot-ng-sdl-window-fix.patch
+++ /dev/null
@@ -1,96 +0,0 @@
-XPilot-NG uses SDL_Window (now an SDL type name) as a variable name
-
---- a/src/client/sdl/scrap.c	2025-03-23 11:48:45.045699445 +0100
-+++ b.src/client/sdl/scrap.c	2025-03-23 11:48:48.773699690 +0100
-@@ -57,13 +57,13 @@
- #if defined(X11_SCRAP)
- /* * */
- static Display *SDL_Display;
--static Window SDL_Window;
-+static Window XPilot_SDL_Window;
- static void (*Lock_Display)(void);
- static void (*Unlock_Display)(void);
- 
- #elif defined(WIN_SCRAP)
- /* * */
--static HWND SDL_Window;
-+static HWND XPilot_SDL_Window;
- 
- #elif defined(QNX_SCRAP)
- /* * */
-@@ -285,7 +285,7 @@
-       if ( info.subsystem == SDL_SYSWM_X11 )
-         {
-           SDL_Display = info.info.x11.display;
--          SDL_Window = info.info.x11.window;
-+          XPilot_SDL_Window = info.info.x11.window;
-           Lock_Display = info.info.x11.lock_func;
-           Unlock_Display = info.info.x11.unlock_func;
- 
-@@ -302,7 +302,7 @@
- 
- #elif defined(WIN_SCRAP)
- /* * */
--      SDL_Window = info.window;
-+      XPilot_SDL_Window = info.window;
-       retval = 0;
- 
- #elif defined(QNX_SCRAP)
-@@ -323,12 +323,12 @@
- #if defined(X11_SCRAP)
- /* * */
-   Lock_Display();
--  retval = ( XGetSelectionOwner(SDL_Display, XA_PRIMARY) != SDL_Window );
-+  retval = ( XGetSelectionOwner(SDL_Display, XA_PRIMARY) != XPilot_SDL_Window );
-   Unlock_Display();
- 
- #elif defined(WIN_SCRAP)
- /* * */
--  retval = ( GetClipboardOwner() != SDL_Window );
-+  retval = ( GetClipboardOwner() != XPilot_SDL_Window );
- 
- #elif defined(QNX_SCRAP)
- /* * */
-@@ -360,13 +360,13 @@
-         XA_CUT_BUFFER0, format, 8, PropModeReplace, (unsigned char *)dst, dstlen);
-       free(dst);
-       if ( lost_scrap() )
--        XSetSelectionOwner(SDL_Display, XA_PRIMARY, SDL_Window, CurrentTime);
-+        XSetSelectionOwner(SDL_Display, XA_PRIMARY, XPilot_SDL_Window, CurrentTime);
-       Unlock_Display();
-     }
- 
- #elif defined(WIN_SCRAP)
- /* * */
--  if ( OpenClipboard(SDL_Window) )
-+  if ( OpenClipboard(XPilot_SDL_Window) )
-     {
-       HANDLE hMem;
- 
-@@ -461,7 +461,7 @@
-     Lock_Display();
-     owner = XGetSelectionOwner(SDL_Display, XA_PRIMARY);
-     Unlock_Display();
--    if ( (owner == None) || (owner == SDL_Window) )
-+    if ( (owner == None) || (owner == XPilot_SDL_Window) )
-       {
-         owner = DefaultRootWindow(SDL_Display);
-         selection1 = XA_CUT_BUFFER0;
-@@ -471,7 +471,7 @@
-         int selection_response = 0;
-         SDL_Event event;
- 
--        owner = SDL_Window;
-+        owner = XPilot_SDL_Window;
-         Lock_Display();
-         selection1 = XInternAtom(SDL_Display, "SDL_SELECTION", False);
-         XConvertSelection(SDL_Display, XA_PRIMARY, format,
-@@ -511,7 +511,7 @@
- 
- #elif defined(WIN_SCRAP)
- /* * */
--  if ( IsClipboardFormatAvailable(format) && OpenClipboard(SDL_Window) )
-+  if ( IsClipboardFormatAvailable(format) && OpenClipboard(XPilot_SDL_Window) )
-     {
-       HANDLE hMem;
-       char *src;
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 9a1c7a5c4ce0..d62dc543d9eb 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13737,7 +13737,6 @@ with pkgs;
   xonotic-glx-unwrapped = xonotic-glx.xonotic-unwrapped;
   xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
 
-  xpilot-ng = callPackage ../games/xpilot { };
   bloodspilot-server = callPackage ../games/xpilot/bloodspilot-server.nix { };
   bloodspilot-client = callPackage ../games/xpilot/bloodspilot-client.nix { };
 
