From: "Austin Horstman" <khaneliman12@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] unnethack: use Lua 5.5
Date: Wed, 14 Oct 2026 13:19:10 +0000
Message-ID: <574006.patch.ab96c85e2d62@nixpkgs.nixlore.dev>
In-Reply-To: <574006@nixpkgs.nixlore.dev>
References: <574006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574006/commits/ab96c85e2d6271aebba788dcff13c9f7b265b1e6
X-GitHub-Login: khaneliman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

UnNetHack 6.0.15 and later include upstream commit 082d79a20d9c
("Add support for Lua 5.5.0"), which passes the seed argument that
lua_newstate takes in Lua 5.5, so the game builds and runs against it.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 pkgs/by-name/un/unnethack/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index d944d68f59b5..c53a4a0fbea0 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -6,7 +6,7 @@
   ncurses,
   flex,
   bison,
-  lua5_4,
+  lua5_5,
 }:
 
 stdenv.mkDerivation {
@@ -29,7 +29,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     ncurses
-    lua5_4
+    lua5_5
   ];
 
   nativeBuildInputs = [
