From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/16] gliden64, highscore-mupen64plus-{rsp-parallel,video-parallel}: correct platforms
Date: Thu, 03 Dec 2026 17:17:03 +0000
Message-ID: <597118.patch.f820d36937ab@nixpkgs.nixlore.dev>
In-Reply-To: <597118@nixpkgs.nixlore.dev>
References: <597118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597118/commits/f820d36937abc9c91016c4534efc7d32cf6e7939
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/gl/gliden64/package.nix                           | 2 +-
 pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix | 3 ++-
 .../hi/highscore-mupen64plus-video-parallel/package.nix        | 3 ++-
 3 files changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/gl/gliden64/package.nix b/pkgs/by-name/gl/gliden64/package.nix
index d6b3ae12494f..5169e6fa0d3e 100644
--- a/pkgs/by-name/gl/gliden64/package.nix
+++ b/pkgs/by-name/gl/gliden64/package.nix
@@ -50,6 +50,6 @@ stdenv.mkDerivation (finalAttrs: {
     homepage = "https://github.com/gonetz/GLideN64";
     license = lib.licenses.gpl2Only;
     maintainers = with lib.maintainers; [ chuangzhu ];
-    platforms = lib.platforms.unix;
+    platforms = lib.platforms.linux;
   };
 })
diff --git a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
index 873c96203838..141515aae54a 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus-rsp-parallel/package.nix
@@ -40,6 +40,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "ParaLLEl-RSP with mupen64plus-highscore patches";
     homepage = "https://github.com/highscore-emu/parallel-rsp";
     license = lib.licenses.mit;
-    inherit (libhighscore.meta) maintainers platforms;
+    inherit (libhighscore.meta) maintainers;
+    inherit (mupen64plus.meta) platforms;
   };
 })
diff --git a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
index 7c899830207a..26d1a3e338fb 100644
--- a/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
+++ b/pkgs/by-name/hi/highscore-mupen64plus-video-parallel/package.nix
@@ -48,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     description = "ParaLLEl-RDP with mupen64plus-highscore modifications";
     homepage = "https://github.com/highscore-emu/parallel-rdp";
     license = lib.licenses.mit;
-    inherit (libhighscore.meta) maintainers platforms;
+    inherit (libhighscore.meta) maintainers;
+    inherit (mupen64plus.meta) platforms;
   };
 })
