From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] treewide: rename all references to xorg.x11perf to x11perf
Date: Sat, 10 Jan 2026 21:51:25 +0000
Message-ID: <478832.patch.a765354dcbc5@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/a765354dcbc5eebce48d18928990d1205bb45973
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/un/unixbench/package.nix | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix   | 3 ++-
 2 files changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/un/unixbench/package.nix b/pkgs/by-name/un/unixbench/package.nix
index e625fc800cea..dc745fedfda4 100644
--- a/pkgs/by-name/un/unixbench/package.nix
+++ b/pkgs/by-name/un/unixbench/package.nix
@@ -7,6 +7,7 @@
   installShellFiles,
   perl,
   xorg,
+  x11perf,
   libGLX,
   coreutils,
   unixtools,
@@ -66,7 +67,7 @@ stdenv.mkDerivation rec {
     gawk
   ]
   ++ lib.optionals withX11perf [
-    xorg.x11perf
+    x11perf
   ];
 
   makeFlags = [
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index a81c24bfca10..14bda90424e4 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  x11perf,
   smproxy,
   setxkbmap,
   sessreg,
@@ -137,7 +138,7 @@ let
     setxkbmap
     smproxy
     xorg.twm
-    xorg.x11perf
+    x11perf
     xorg.xauth
     xorg.xbacklight
     xorg.xclock
