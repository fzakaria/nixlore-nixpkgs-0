From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bloodspilot-server: move to by-name, modernize
Date: Thu, 09 Oct 2025 11:23:08 +0000
Message-ID: <450247.patch.9924426fd0fa@nixpkgs.nixlore.dev>
In-Reply-To: <450247@nixpkgs.nixlore.dev>
References: <450247@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450247/commits/9924426fd0fa60bd0b9053f71d895a918f1e17f3
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bloodspilot-server-strcpy-fix.patch       | 40 ++++++++++++
 .../by-name/bl/bloodspilot-server/package.nix | 34 ++++++++++
 .../bl/bloodspilot-server/server-gcc5.patch   | 65 +++++++++++++++++++
 .../bloodspilot-server-strcpy-fix.patch       | 40 ------------
 pkgs/games/xpilot/bloodspilot-server.nix      | 34 ----------
 pkgs/games/xpilot/server-gcc5.patch           | 65 -------------------
 pkgs/top-level/all-packages.nix               |  2 -
 7 files changed, 139 insertions(+), 141 deletions(-)
 create mode 100644 pkgs/by-name/bl/bloodspilot-server/bloodspilot-server-strcpy-fix.patch
 create mode 100644 pkgs/by-name/bl/bloodspilot-server/package.nix
 create mode 100644 pkgs/by-name/bl/bloodspilot-server/server-gcc5.patch
 delete mode 100644 pkgs/games/xpilot/bloodspilot-server-strcpy-fix.patch
 delete mode 100644 pkgs/games/xpilot/bloodspilot-server.nix
 delete mode 100644 pkgs/games/xpilot/server-gcc5.patch

diff --git a/pkgs/by-name/bl/bloodspilot-server/bloodspilot-server-strcpy-fix.patch b/pkgs/by-name/bl/bloodspilot-server/bloodspilot-server-strcpy-fix.patch
new file mode 100644
index 000000000000..58b060808159
--- /dev/null
+++ b/pkgs/by-name/bl/bloodspilot-server/bloodspilot-server-strcpy-fix.patch
@@ -0,0 +1,40 @@
+Fortify catches a possible strcpy overcopy, throw more space at it
+
+--- a/src/server/contact.c	2010-05-24 14:51:41.000000000 +0200
++++ b/src/server/contact.c	2025-03-23 12:15:36.426805646 +0100
+@@ -58,11 +58,11 @@
+ 
+ struct queued_player {
+ 	struct queued_player *next;
+-	char real_name[MAX_CHARS];
+-	char nick_name[MAX_CHARS];
+-	char disp_name[MAX_CHARS];
+-	char host_name[MAX_CHARS];
+-	char host_addr[24];
++	char real_name[MAX_CHARS + 32];
++	char nick_name[MAX_CHARS + 32];
++	char disp_name[MAX_CHARS + 32];
++	char host_name[MAX_CHARS + 32];
++	char host_addr[1056];
+ 	int32_t port;
+ 	team_t *team;
+ 	uint32_t version;
+@@ -271,12 +271,12 @@
+ 	uint32_t my_magic;
+ 	uint16_t port;
+ 	char ch;
+-	char real_name[MAX_CHARS];
+-	char disp_name[MAX_CHARS];
+-	char nick_name[MAX_CHARS];
+-	char host_name[MAX_CHARS];
+-	char host_addr[24];
+-	char str[MSG_LEN];
++	char real_name[MAX_CHARS + 32 ];
++	char disp_name[MAX_CHARS + 32 ];
++	char nick_name[MAX_CHARS + 32 ];
++	char host_name[MAX_CHARS + 32 ];
++	char host_addr[1056];
++	char str[MSG_LEN + 32];
+ 
+ 	/*
+ 	 * Someone connected to us, now try and decipher the message :)
diff --git a/pkgs/by-name/bl/bloodspilot-server/package.nix b/pkgs/by-name/bl/bloodspilot-server/package.nix
new file mode 100644
index 000000000000..bae259847895
--- /dev/null
+++ b/pkgs/by-name/bl/bloodspilot-server/package.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  stdenv,
+  fetchurl,
+  expat,
+}:
+
+stdenv.mkDerivation (finalAttrs: {
+  pname = "bloodspilot-xpilot-fxi-server";
+  version = "1.4.6";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/project/bloodspilot/server/server%20v${finalAttrs.version}/xpilot-${finalAttrs.version}fxi.tar.gz";
+    hash = "sha256-UYZGHrSkoQwJ4siaob2XGD8YoKHRPKCSfwa7CPW18DQ=";
+  };
+
+  buildInputs = [
+    expat
+  ];
+
+  patches = [
+    ./server-gcc5.patch
+    ./bloodspilot-server-strcpy-fix.patch
+  ];
+
+  meta = {
+    description = "Multiplayer X11 space combat game (server part)";
+    mainProgram = "xpilots";
+    homepage = "http://bloodspilot.sf.net/";
+    license = lib.licenses.gpl2Plus;
+    maintainers = with lib.maintainers; [ raskin ];
+    platforms = lib.platforms.linux;
+  };
+})
diff --git a/pkgs/by-name/bl/bloodspilot-server/server-gcc5.patch b/pkgs/by-name/bl/bloodspilot-server/server-gcc5.patch
new file mode 100644
index 000000000000..5618399bfecd
--- /dev/null
+++ b/pkgs/by-name/bl/bloodspilot-server/server-gcc5.patch
@@ -0,0 +1,65 @@
+--- xpilot-1.4.6fxi/src/common/net.c	2016-02-09 00:20:43.531714342 +0000
++++ xpilot-1.4.6fxi/src/common/net.c	2016-02-09 00:21:15.301331053 +0000
+@@ -608,9 +608,9 @@
+ }
+ 
+ #if STDVA
+-inline int32_t Packet_scanf(sockbuf_t *sbuf, const char *fmt, ...)
++extern int32_t Packet_scanf(sockbuf_t *sbuf, const char *fmt, ...)
+ #else
+-inline int32_t Packet_scanf(va_alist)
++extern int32_t Packet_scanf(va_alist)
+ va_dcl
+ #endif
+ {
+--- xpilot-1.4.6fxi/src/server/collision.c	2016-02-09 00:22:29.581784405 +0000
++++ xpilot-1.4.6fxi/src/server/collision.c	2016-02-09 00:22:38.152952500 +0000
+@@ -71,7 +71,7 @@
+  * p: first object, q: second object
+  */
+ 
+-inline int32_t Collision_occured(int32_t p1x, int32_t p1y, int32_t p2x, int32_t p2y,
++extern int32_t Collision_occured(int32_t p1x, int32_t p1y, int32_t p2x, int32_t p2y,
+ 		int32_t q1x, int32_t q1y, int32_t q2x, int32_t q2y, int32_t r)
+ {
+ 	int32_t fac1, fac2;	/* contraction between the distance between the x and y coordinates of objects */
+--- xpilot-1.4.6fxi/src/server/player.c	2016-02-09 00:25:29.546313808 +0000
++++ xpilot-1.4.6fxi/src/server/player.c	2016-02-09 00:25:40.464527932 +0000
+@@ -1411,12 +1411,12 @@
+ 	return NULL;
+ }
+ 
+-inline bool Player_idle_timed_out(player_t *pl)
++extern bool Player_idle_timed_out(player_t *pl)
+ {
+ 	return (frame_loops - pl->frame_last_busy > MAX_PLAYER_IDLE_TICKS && (NumPlayers > 1)) ? true : false;
+ }
+ 
+-inline bool Player_is_recovered(player_t *pl)
++extern bool Player_is_recovered(player_t *pl)
+ {
+ 	return (pl->recovery_count <= 0.0) ? true : false;
+ }
+--- xpilot-1.4.6fxi/src/server/score.c	2016-02-09 00:21:45.659923025 +0000
++++ xpilot-1.4.6fxi/src/server/score.c	2016-02-09 00:22:07.224345939 +0000
+@@ -24,17 +24,17 @@
+ char msg[MSG_LEN];
+ 
+ 
+-inline double Get_Score(player_t *pl)
++extern double Get_Score(player_t *pl)
+ {
+     return pl->score;
+ }
+ 
+-inline void Score_set(player_t * pl, double score)
++extern void Score_set(player_t * pl, double score)
+ {
+     pl->score = score;
+ }
+ 
+-inline void Score_add(player_t * pl, double score)
++extern void Score_add(player_t * pl, double score)
+ {
+     pl->score += score;
+ }
diff --git a/pkgs/games/xpilot/bloodspilot-server-strcpy-fix.patch b/pkgs/games/xpilot/bloodspilot-server-strcpy-fix.patch
deleted file mode 100644
index 58b060808159..000000000000
--- a/pkgs/games/xpilot/bloodspilot-server-strcpy-fix.patch
+++ /dev/null
@@ -1,40 +0,0 @@
-Fortify catches a possible strcpy overcopy, throw more space at it
-
---- a/src/server/contact.c	2010-05-24 14:51:41.000000000 +0200
-+++ b/src/server/contact.c	2025-03-23 12:15:36.426805646 +0100
-@@ -58,11 +58,11 @@
- 
- struct queued_player {
- 	struct queued_player *next;
--	char real_name[MAX_CHARS];
--	char nick_name[MAX_CHARS];
--	char disp_name[MAX_CHARS];
--	char host_name[MAX_CHARS];
--	char host_addr[24];
-+	char real_name[MAX_CHARS + 32];
-+	char nick_name[MAX_CHARS + 32];
-+	char disp_name[MAX_CHARS + 32];
-+	char host_name[MAX_CHARS + 32];
-+	char host_addr[1056];
- 	int32_t port;
- 	team_t *team;
- 	uint32_t version;
-@@ -271,12 +271,12 @@
- 	uint32_t my_magic;
- 	uint16_t port;
- 	char ch;
--	char real_name[MAX_CHARS];
--	char disp_name[MAX_CHARS];
--	char nick_name[MAX_CHARS];
--	char host_name[MAX_CHARS];
--	char host_addr[24];
--	char str[MSG_LEN];
-+	char real_name[MAX_CHARS + 32 ];
-+	char disp_name[MAX_CHARS + 32 ];
-+	char nick_name[MAX_CHARS + 32 ];
-+	char host_name[MAX_CHARS + 32 ];
-+	char host_addr[1056];
-+	char str[MSG_LEN + 32];
- 
- 	/*
- 	 * Someone connected to us, now try and decipher the message :)
diff --git a/pkgs/games/xpilot/bloodspilot-server.nix b/pkgs/games/xpilot/bloodspilot-server.nix
deleted file mode 100644
index a54b111a8117..000000000000
--- a/pkgs/games/xpilot/bloodspilot-server.nix
+++ /dev/null
@@ -1,34 +0,0 @@
-{
-  lib,
-  stdenv,
-  fetchurl,
-  expat,
-}:
-
-stdenv.mkDerivation rec {
-  pname = "bloodspilot-xpilot-fxi-server";
-  version = "1.4.6";
-
-  src = fetchurl {
-    url = "mirror://sourceforge/project/bloodspilot/server/server%20v${version}/xpilot-${version}fxi.tar.gz";
-    sha256 = "0d7hnpshifq6gy9a0g6il6h1hgqqjyys36n8w84hr8d4nhg4d1ji";
-  };
-
-  buildInputs = [
-    expat
-  ];
-
-  patches = [
-    ./server-gcc5.patch
-    ./bloodspilot-server-strcpy-fix.patch
-  ];
-
-  meta = with lib; {
-    description = "Multiplayer X11 space combat game (server part)";
-    mainProgram = "xpilots";
-    homepage = "http://bloodspilot.sf.net/";
-    license = licenses.gpl2Plus;
-    maintainers = [ maintainers.raskin ];
-    platforms = platforms.linux;
-  };
-}
diff --git a/pkgs/games/xpilot/server-gcc5.patch b/pkgs/games/xpilot/server-gcc5.patch
deleted file mode 100644
index 5618399bfecd..000000000000
--- a/pkgs/games/xpilot/server-gcc5.patch
+++ /dev/null
@@ -1,65 +0,0 @@
---- xpilot-1.4.6fxi/src/common/net.c	2016-02-09 00:20:43.531714342 +0000
-+++ xpilot-1.4.6fxi/src/common/net.c	2016-02-09 00:21:15.301331053 +0000
-@@ -608,9 +608,9 @@
- }
- 
- #if STDVA
--inline int32_t Packet_scanf(sockbuf_t *sbuf, const char *fmt, ...)
-+extern int32_t Packet_scanf(sockbuf_t *sbuf, const char *fmt, ...)
- #else
--inline int32_t Packet_scanf(va_alist)
-+extern int32_t Packet_scanf(va_alist)
- va_dcl
- #endif
- {
---- xpilot-1.4.6fxi/src/server/collision.c	2016-02-09 00:22:29.581784405 +0000
-+++ xpilot-1.4.6fxi/src/server/collision.c	2016-02-09 00:22:38.152952500 +0000
-@@ -71,7 +71,7 @@
-  * p: first object, q: second object
-  */
- 
--inline int32_t Collision_occured(int32_t p1x, int32_t p1y, int32_t p2x, int32_t p2y,
-+extern int32_t Collision_occured(int32_t p1x, int32_t p1y, int32_t p2x, int32_t p2y,
- 		int32_t q1x, int32_t q1y, int32_t q2x, int32_t q2y, int32_t r)
- {
- 	int32_t fac1, fac2;	/* contraction between the distance between the x and y coordinates of objects */
---- xpilot-1.4.6fxi/src/server/player.c	2016-02-09 00:25:29.546313808 +0000
-+++ xpilot-1.4.6fxi/src/server/player.c	2016-02-09 00:25:40.464527932 +0000
-@@ -1411,12 +1411,12 @@
- 	return NULL;
- }
- 
--inline bool Player_idle_timed_out(player_t *pl)
-+extern bool Player_idle_timed_out(player_t *pl)
- {
- 	return (frame_loops - pl->frame_last_busy > MAX_PLAYER_IDLE_TICKS && (NumPlayers > 1)) ? true : false;
- }
- 
--inline bool Player_is_recovered(player_t *pl)
-+extern bool Player_is_recovered(player_t *pl)
- {
- 	return (pl->recovery_count <= 0.0) ? true : false;
- }
---- xpilot-1.4.6fxi/src/server/score.c	2016-02-09 00:21:45.659923025 +0000
-+++ xpilot-1.4.6fxi/src/server/score.c	2016-02-09 00:22:07.224345939 +0000
-@@ -24,17 +24,17 @@
- char msg[MSG_LEN];
- 
- 
--inline double Get_Score(player_t *pl)
-+extern double Get_Score(player_t *pl)
- {
-     return pl->score;
- }
- 
--inline void Score_set(player_t * pl, double score)
-+extern void Score_set(player_t * pl, double score)
- {
-     pl->score = score;
- }
- 
--inline void Score_add(player_t * pl, double score)
-+extern void Score_add(player_t * pl, double score)
- {
-     pl->score += score;
- }
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a2941ea8f42c..f322c7193c7f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -13737,8 +13737,6 @@ with pkgs;
   xonotic-glx-unwrapped = xonotic-glx.xonotic-unwrapped;
   xonotic-dedicated-unwrapped = xonotic-dedicated.xonotic-unwrapped;
 
-  bloodspilot-server = callPackage ../games/xpilot/bloodspilot-server.nix { };
-
   inherit
     (callPackage ../games/quake2/yquake2 {
     })
