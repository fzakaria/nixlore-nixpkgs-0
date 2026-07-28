From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] quartz-wm: switch to upstream build fix
Date: Tue, 28 Jul 2026 00:32:52 +0000
Message-ID: <546500.patch.f0d1f25a84f7@nixpkgs.nixlore.dev>
In-Reply-To: <546500@nixpkgs.nixlore.dev>
References: <546500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546500/commits/f0d1f25a84f76c140c75a23af7babcd998dddb03
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../fix-picture-typedef-conflict.patch        | 66 -------------------
 pkgs/by-name/qu/quartz-wm/package.nix         |  8 ++-
 2 files changed, 7 insertions(+), 67 deletions(-)
 delete mode 100644 pkgs/by-name/qu/quartz-wm/fix-picture-typedef-conflict.patch

diff --git a/pkgs/by-name/qu/quartz-wm/fix-picture-typedef-conflict.patch b/pkgs/by-name/qu/quartz-wm/fix-picture-typedef-conflict.patch
deleted file mode 100644
index 0c1d1ee6cc0e..000000000000
--- a/pkgs/by-name/qu/quartz-wm/fix-picture-typedef-conflict.patch
+++ /dev/null
@@ -1,66 +0,0 @@
-diff --git a/lib/dock-support.h b/lib/dock-support.h
-index af18b9d..82cac38 100644
---- a/lib/dock-support.h
-+++ b/lib/dock-support.h
-@@ -26,7 +26,6 @@
- #define __DOCK_SUPPORT_H__
- 
- #include <Xplugin.h>
--#include <ApplicationServices/ApplicationServices.h>
- #include <objc/objc.h>
- 
- #ifdef XPLUGIN_DOCK_SUPPORT
-diff --git a/src/x-screen.m b/src/x-screen.m
-index 3d86edb..63fb094 100644
---- a/src/x-screen.m
-+++ b/src/x-screen.m
-@@ -443,7 +443,7 @@ window_level_less (const void *a, const void *b)
- {
-     x_window *w;
-     x_list *sl;
--    CGError err;
-+    xp_error err;
-     xp_bool isVisible;
- 
-     for(sl = _stacking_list; sl; sl = sl->next) {
-diff --git a/src/x-window.m b/src/x-window.m
-index 241541c..059ebd2 100644
---- a/src/x-window.m
-+++ b/src/x-window.m
-@@ -2127,7 +2127,7 @@ ENABLE_EVENTS (_id, X_CLIENT_WINDOW_EVENTS)
- - (void) do_collapse
- {
-     xp_native_window_id wid;
--    OSStatus err;
-+    xp_error err;
-     char *title_c;
- 
-     DB ("_minimized: %s _animating: %s", _minimized ? "YES" : "NO", _animating ? "YES" : "NO");
-@@ -2145,7 +2145,7 @@ ENABLE_EVENTS (_id, X_CLIENT_WINDOW_EVENTS)
-     err = qwm_dock_minimize_item_with_title_async (wid, title_c);
-     free(title_c);
- 
--    if (err == noErr)
-+    if (err == XP_Success)
-     {
-         _animating = YES;
-         _minimized = YES;
-@@ -2172,7 +2172,7 @@ ENABLE_EVENTS (_id, X_CLIENT_WINDOW_EVENTS)
- 
- - (void) do_uncollapse_and_tell_dock:(BOOL)tell_dock with_animation:(BOOL)anim
- {
--    OSStatus err = noErr;
-+    xp_error err = XP_Success;
-     long data = 1;
- 
-     DB ("tell_dock: %s with_animation: %s _animating: %s", tell_dock ? "YES" : "NO", anim ? "YES" : "NO", _animating ? "YES" : "NO");
-@@ -2205,7 +2205,7 @@ ENABLE_EVENTS (_id, X_CLIENT_WINDOW_EVENTS)
-             err = qwm_dock_remove_item (_minimized_osx_id);
-     }
- 
--    if (err == noErr) {
-+    if (err == XP_Success) {
-         _animating = YES;
-         _minimized_osx_id = XP_NULL_NATIVE_WINDOW_ID;
-         [self set_wm_state:NormalState];
-
diff --git a/pkgs/by-name/qu/quartz-wm/package.nix b/pkgs/by-name/qu/quartz-wm/package.nix
index d9bc9b1fd90c..a404e37bc8e9 100644
--- a/pkgs/by-name/qu/quartz-wm/package.nix
+++ b/pkgs/by-name/qu/quartz-wm/package.nix
@@ -2,6 +2,7 @@
   lib,
   clangStdenv,
   fetchgit,
+  fetchpatch,
   autoreconfHook,
   pixman,
   pkg-config,
@@ -23,7 +24,12 @@ clangStdenv.mkDerivation (finalAttrs: {
     hash = "sha256-1+KZNeR4Gq2uWBHTN53PTITHuly1Z4buR+grzdVNwhs=";
   };
 
-  patches = [ ./fix-picture-typedef-conflict.patch ];
+  patches = [
+    (fetchpatch {
+      url = "https://gitlab.freedesktop.org/xorg/app/quartz-wm/-/commit/2f7b5957ffb05dfbf9182f1f2a1ad13069802946.patch";
+      hash = "sha256-z6jd4Q6deMnawIF6wsztJmHWfK5ZGCyyW09cZzLOx00=";
+    })
+  ];
 
   configureFlags = [ "--enable-xplugin-dock-support" ];
   nativeBuildInputs = [
