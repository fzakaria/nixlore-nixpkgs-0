From: "7c6f434c" <7c6f434c@mail.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xpilot-ng: a small fix for gcc15
Date: Sat, 03 Jan 2026 15:30:48 +0000
Message-ID: <476629.patch.ac4a28adc549@nixpkgs.nixlore.dev>
In-Reply-To: <476629@nixpkgs.nixlore.dev>
References: <476629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476629/commits/ac4a28adc549cce0572b9bf3d02d964ccfa31125
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xp/xpilot-ng/package.nix               |  1 +
 .../by-name/xp/xpilot-ng/xpilot-ng-gcc-15-fix.patch | 13 +++++++++++++
 2 files changed, 14 insertions(+)
 create mode 100644 pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-15-fix.patch

diff --git a/pkgs/by-name/xp/xpilot-ng/package.nix b/pkgs/by-name/xp/xpilot-ng/package.nix
index b5e54059c896..2e28be64ee9a 100644
--- a/pkgs/by-name/xp/xpilot-ng/package.nix
+++ b/pkgs/by-name/xp/xpilot-ng/package.nix
@@ -38,6 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   patches = [
     ./xpilot-ng-gcc-14-fix.patch
     ./xpilot-ng-sdl-window-fix.patch
+    ./xpilot-ng-gcc-15-fix.patch
   ];
 
   meta = {
diff --git a/pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-15-fix.patch b/pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-15-fix.patch
new file mode 100644
index 000000000000..6b502be65e48
--- /dev/null
+++ b/pkgs/by-name/xp/xpilot-ng/xpilot-ng-gcc-15-fix.patch
@@ -0,0 +1,13 @@
+Only in xpilot-ng-4.7.3/src/server: .suibotdef.c.swp
+diff -r -U3 xpilot-ng-4.7.3.orig/src/server/suibotdef.c xpilot-ng-4.7.3/src/server/suibotdef.c
+--- xpilot-ng-4.7.3.orig/src/server/suibotdef.c	2026-01-03 16:26:37.070168944 +0100
++++ xpilot-ng-4.7.3/src/server/suibotdef.c	2026-01-03 16:27:31.970201518 +0100
+@@ -372,7 +372,7 @@
+ } object_proximity_t;
+ 
+ 
+-static bool Get_object_proximity();
++static bool Get_object_proximity(player_t *pl, object_t *shot, double sqmaxdist,int maxtime, object_proximity_t *object_proximity);
+ static bool Get_object_proximity(player_t *pl, object_t *shot, double sqmaxdist,int maxtime, object_proximity_t *object_proximity){
+    /* get square of closest distance between player and object
+     * compare with sqmaxdist and maxtime and return sqdistance and time
