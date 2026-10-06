From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] unnethack: use lua5_5
Date: Tue, 06 Oct 2026 00:30:09 +0000
Message-ID: <570680.patch.c1240e6b2356@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/c1240e6b2356e2c819b2a8bf9d79ab11d829f079
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Backport the upstream fix for the new lua_newstate signature:
https://github.com/UnNetHack/UnNetHack/commit/082d79a20d9c00340ee353938462cafbd4e3356b

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/un/unnethack/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unnethack/package.nix b/pkgs/by-name/un/unnethack/package.nix
index 5e112d919a4e..05a5525989b1 100644
--- a/pkgs/by-name/un/unnethack/package.nix
+++ b/pkgs/by-name/un/unnethack/package.nix
@@ -2,11 +2,12 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   util-linux,
   ncurses,
   flex,
   bison,
-  lua5_4,
+  lua5_5,
 }:
 
 stdenv.mkDerivation {
@@ -25,11 +26,16 @@ stdenv.mkDerivation {
     # util-linux does not contains "col" binary on Darwin. Only needed for documentation build.
     # https://github.com/util-linux/util-linux/commit/8886d84e25a457702b45194d69a47313f76dc6bc
     ./disable-col-check.patch
+    # Add support for Lua 5.5
+    (fetchpatch {
+      url = "https://github.com/UnNetHack/UnNetHack/commit/082d79a20d9c00340ee353938462cafbd4e3356b.patch";
+      hash = "sha256-0RZc4sdsTMPj3KYN7zvBvkBvJx2rU82oU7dq6p3/114=";
+    })
   ];
 
   buildInputs = [
     ncurses
-    lua5_4
+    lua5_5
   ];
 
   nativeBuildInputs = [
