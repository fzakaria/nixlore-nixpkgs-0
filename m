From: "Uneeb Sajjad" <usajjad5@utexas.edu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jellyfin-ffmpeg: backport display matrix preservation fix
Date: Thu, 03 Dec 2026 14:02:06 +0000
Message-ID: <597067.patch.4da152eb9244@nixpkgs.nixlore.dev>
In-Reply-To: <597067@nixpkgs.nixlore.dev>
References: <597067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/597067/commits/4da152eb9244d71f909ce7e62f7c4fc692f27a2d
X-GitHub-Login: vlasp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/je/jellyfin-ffmpeg/package.nix | 10 ++++++++++
 1 file changed, 10 insertions(+)

diff --git a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
index 68868dbdedaa..fd09a7288ff4 100644
--- a/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
+++ b/pkgs/by-name/je/jellyfin-ffmpeg/package.nix
@@ -1,6 +1,7 @@
 {
   ffmpeg_8-full,
   fetchFromGitHub,
+  fetchurl,
   lib,
 }:
 
@@ -30,6 +31,15 @@ in
   (old: {
     pname = "jellyfin-ffmpeg";
 
+    patches = (old.patches or [ ]) ++ [
+      # Backport jellyfin/jellyfin-ffmpeg#806 (merged, not yet released): keep the display matrix
+      # (rotation) through the filter graph with -noautorotate. Remove on the next version bump.
+      (fetchurl {
+        url = "https://github.com/jellyfin/jellyfin-ffmpeg/raw/64bf9db0fcc51454f129eb6f8d817ad43f476695/debian/patches/0107-backport-fixes-to-preserve-display-matrix-in-filter-graph.patch";
+        hash = "sha256-NbCjHoLk2r39+Gg/z3xQoqrsKaCpe8Wpc60kuDIR/1g=";
+      })
+    ];
+
     configureFlags = old.configureFlags ++ [
       "--extra-version=Jellyfin"
     ];
