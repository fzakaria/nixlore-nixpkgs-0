From: "Dionysis Grigoropoulos" <dgrig@erethon.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meh: Fix build for giflib 6
Date: Wed, 02 Sep 2026 22:35:28 +0000
Message-ID: <559309.patch.01039a4fd9aa@nixpkgs.nixlore.dev>
In-Reply-To: <559309@nixpkgs.nixlore.dev>
References: <559309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559309/commits/01039a4fd9aa93ab4e0e9780e14a884f1a1672a4
X-GitHub-Login: Erethon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meh/gif.patch   | 18 ++++++++++++++++++
 pkgs/by-name/me/meh/package.nix |  2 ++
 2 files changed, 20 insertions(+)
 create mode 100644 pkgs/by-name/me/meh/gif.patch

diff --git a/pkgs/by-name/me/meh/gif.patch b/pkgs/by-name/me/meh/gif.patch
new file mode 100644
index 000000000000..93cf1e8e75bb
--- /dev/null
+++ b/pkgs/by-name/me/meh/gif.patch
@@ -0,0 +1,18 @@
+diff --git a/src/gif.c b/src/gif.c
+index 9d492c2..a1455a5 100644
+--- a/src/gif.c
++++ b/src/gif.c
+@@ -96,11 +96,11 @@ error:
+ 
+ void gif_close(struct image *img){
+ 	struct gif_t *g = (struct gif_t *)img;
+-#if defined(GIFLIB_MAJOR) && defined(GIFLIB_MINOR) && (GIFLIB_MAJOR == 5 && GIFLIB_MINOR >= 1)
++#if defined(GIFLIB_MAJOR) && defined(GIFLIB_MINOR) && ((GIFLIB_MAJOR == 5 && GIFLIB_MINOR >= 1) || GIFLIB_MAJOR == 6)
+ 	int ret;
+ #endif
+ 
+-#if defined(GIFLIB_MAJOR) && defined(GIFLIB_MINOR) && (GIFLIB_MAJOR == 5 && GIFLIB_MINOR >= 1)
++#if defined(GIFLIB_MAJOR) && defined(GIFLIB_MINOR) && ((GIFLIB_MAJOR == 5 && GIFLIB_MINOR >= 1) || GIFLIB_MAJOR == 6)
+ 	DGifCloseFile(g->gif,&ret);
+ 	if(ret != GIF_OK) {
+ #if defined(GIFLIB_MAJOR) && GIFLIB_MAJOR >= 5
diff --git a/pkgs/by-name/me/meh/package.nix b/pkgs/by-name/me/meh/package.nix
index ac5a7024224d..4e0f6b5d1c8d 100644
--- a/pkgs/by-name/me/meh/package.nix
+++ b/pkgs/by-name/me/meh/package.nix
@@ -35,6 +35,8 @@ stdenv.mkDerivation {
     giflib
   ];
 
+  patches = [ ./gif.patch ];
+
   meta = {
     description = "Minimal image viewer using raw XLib";
     homepage = "https://www.johnhawthorn.com/meh/";
