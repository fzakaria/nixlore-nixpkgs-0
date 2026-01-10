From: "quantenzitrone" <general@dev.quantenzitrone.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] treewide: rename all references to xorg.xsetroot to xsetroot
Date: Sat, 10 Jan 2026 21:51:55 +0000
Message-ID: <478832.patch.3aad08a268a9@nixpkgs.nixlore.dev>
In-Reply-To: <478832@nixpkgs.nixlore.dev>
References: <478832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478832/commits/3aad08a268a9e2e38b1fd4c74c8591672c6b937e
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this shouldn't create any rebuilds
---
 pkgs/by-name/ti/tigervnc/package.nix     | 3 ++-
 pkgs/by-name/xq/xquartz/package.nix      | 3 ++-
 pkgs/by-name/xs/xscreenruler/package.nix | 3 ++-
 3 files changed, 6 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ti/tigervnc/package.nix b/pkgs/by-name/ti/tigervnc/package.nix
index fd05ac08a191..cdfe498d53f7 100644
--- a/pkgs/by-name/ti/tigervnc/package.nix
+++ b/pkgs/by-name/ti/tigervnc/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  xsetroot,
   xorgproto,
   xkbcomp,
   xauth,
@@ -113,7 +114,7 @@ stdenv.mkDerivation (finalAttrs: {
           lib.makeBinPath [
             xterm
             xorg.twm
-            xorg.xsetroot
+            xsetroot
             xauth
           ]
         }
diff --git a/pkgs/by-name/xq/xquartz/package.nix b/pkgs/by-name/xq/xquartz/package.nix
index 657df19d9511..c5ec239bcaef 100644
--- a/pkgs/by-name/xq/xquartz/package.nix
+++ b/pkgs/by-name/xq/xquartz/package.nix
@@ -6,6 +6,7 @@
   gnused,
   writeScript,
   xorg,
+  xsetroot,
   xrefresh,
   xrdb,
   xrandr,
@@ -195,7 +196,7 @@ let
     xrdb
     xrefresh
     xorg.xset
-    xorg.xsetroot
+    xsetroot
     xorg.xvinfo
     xorg.xwd
     xorg.xwininfo
diff --git a/pkgs/by-name/xs/xscreenruler/package.nix b/pkgs/by-name/xs/xscreenruler/package.nix
index ea3d54c88be5..271ab4bfc15a 100644
--- a/pkgs/by-name/xs/xscreenruler/package.nix
+++ b/pkgs/by-name/xs/xscreenruler/package.nix
@@ -3,6 +3,7 @@
   stdenv,
   fetchFromGitHub,
   xorg,
+  xsetroot,
   makeWrapper,
 }:
 
@@ -30,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   postFixup = ''
     wrapProgram $out/bin/xscreenruler \
-      --prefix PATH : ${lib.makeBinPath [ xorg.xsetroot ]}
+      --prefix PATH : ${lib.makeBinPath [ xsetroot ]}
   '';
 
   meta = {
