From: "Jarrad Hope" <jarrad@logos.co>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libjpeg-turbo: fix mingw-boolean.patch preprocessor balance
Date: Fri, 02 Jan 2026 16:12:44 +0000
Message-ID: <476269.patch.168454c5edd3@nixpkgs.nixlore.dev>
In-Reply-To: <476269@nixpkgs.nixlore.dev>
References: <476269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476269/commits/168454c5edd392b311c29d8284491b81c5e4c6cb
X-GitHub-Login: 0xc1c4da
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

mingw-boolean.patch was missing a closing #endif, which caused an
unbalanced preprocessor block and broke MinGW builds.

Fix the patch so it applies cleanly and the HAVE_BOOLEAN logic stays
balanced.
---
 pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch b/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch
index e3e6abfc95cb..c68ee5afcfb6 100644
--- a/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch
+++ b/pkgs/by-name/li/libjpeg_turbo/mingw-boolean.patch
@@ -2,7 +2,7 @@ Ported to updated libjpeg-turbo from
 https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-libjpeg-turbo/jpeg-typedefs.patch
 --- a/src/jmorecfg.h
 +++ b/src/jmorecfg.h
-@@ -200,6 +200,13 @@
+@@ -200,6 +200,14 @@
   */
  
  #ifndef HAVE_BOOLEAN
@@ -15,4 +15,5 @@ https://github.com/msys2/MINGW-packages/blob/master/mingw-w64-libjpeg-turbo/jpeg
 +#if !defined(HAVE_BOOLEAN) && !defined(__RPCNDR_H__)
  typedef int boolean;
  #endif
++#endif
  #ifndef FALSE                   /* in case these macros already exist */
