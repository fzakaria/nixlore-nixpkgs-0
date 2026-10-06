From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/13] gnuplot: use lua5_5
Date: Tue, 06 Oct 2026 00:30:03 +0000
Message-ID: <570680.patch.76560365d0aa@nixpkgs.nixlore.dev>
In-Reply-To: <570680@nixpkgs.nixlore.dev>
References: <570680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570680/commits/76560365d0aa5987d531380c7f4c3d88ffc29865
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Opus 5.5
---
 pkgs/by-name/gn/gnuplot/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/gn/gnuplot/package.nix b/pkgs/by-name/gn/gnuplot/package.nix
index 5722934e0cb2..585872ed92dd 100644
--- a/pkgs/by-name/gn/gnuplot/package.nix
+++ b/pkgs/by-name/gn/gnuplot/package.nix
@@ -14,7 +14,7 @@
   withTeXLive ? false,
   texliveSmall,
   withLua ? false,
-  lua,
+  lua5_5,
   withCaca ? false,
   libcaca,
   libx11,
@@ -62,7 +62,7 @@ stdenv.mkDerivation (finalAttrs: {
     zlib
   ]
   ++ lib.optional withTeXLive texliveSmall
-  ++ lib.optional withLua lua
+  ++ lib.optional withLua lua5_5
   ++ lib.optional withCaca libcaca
   ++ lib.optionals withX [
     libx11
