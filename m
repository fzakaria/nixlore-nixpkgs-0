From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] jellyfin-ffmpeg: 7.1.4-3 -> 8.1.2-4
Date: Tue, 08 Sep 2026 03:05:11 +0000
Message-ID: <561130.patch.53fb14b0fc50@nixpkgs.nixlore.dev>
In-Reply-To: <561130@nixpkgs.nixlore.dev>
References: <561130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561130/commits/53fb14b0fc5050c5cbf9a0e9d5aa0c50947b8900
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jellyfin/jellyfin-ffmpeg/compare/v7.1.4-3...v8.1.2-4

Changelog: https://github.com/jellyfin/jellyfin-ffmpeg/releases/tag/v8.1.2-4
---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 9 ++++-----
 1 file changed, 4 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 6cda05f72f73..d398f46b750a 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,20 +1,20 @@
 {
-  ffmpeg_7-full,
+  ffmpeg_8-full,
   fetchFromGitHub,
   lib,
 }:
 
 let
-  version = "7.1.4-3";
+  version = "8.1.2-4";
 in
 
-(ffmpeg_7-full.override {
+(ffmpeg_8-full.override {
   inherit version; # Important! This sets the ABI.
   source = fetchFromGitHub {
     owner = "jellyfin";
     repo = "jellyfin-ffmpeg";
     tag = "v${version}";
-    hash = "sha256-3aPiR4BJrR/5UFKRbrK8IbyW6HN9wC6oTSYKH4Ak4EU=";
+    hash = "sha256-+xUjwhVX/HyS/+Gmv8iQfUwHax7xjX3SSOjs34IDHHs=";
   };
   buildFfplay = false; # requires SDL2 which gets disabled
   buildFfprobe = true; # required by various programs like Immich
@@ -26,7 +26,6 @@ in
 
     configureFlags = old.configureFlags ++ [
       "--extra-version=Jellyfin"
-      "--disable-ptx-compression" # https://github.com/jellyfin/jellyfin/issues/7944#issuecomment-1156880067
     ];
 
     postPatch = ''
