From: "Letgamer" <alexstephan005@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] karlyriceditor: bump ffmpeg_4 -> ffmpeg_7-headless
Date: Wed, 19 Aug 2026 20:34:39 +0000
Message-ID: <554462.patch.61ff863b730a@nixpkgs.nixlore.dev>
In-Reply-To: <554462@nixpkgs.nixlore.dev>
References: <554462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554462/commits/61ff863b730af28538b8d8b2f4de7a4a2218e10c
X-GitHub-Login: Letgamer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ka/karlyriceditor/package.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ka/karlyriceditor/package.nix b/pkgs/by-name/ka/karlyriceditor/package.nix
index 10d39c569fe1..e73f0b1f5584 100644
--- a/pkgs/by-name/ka/karlyriceditor/package.nix
+++ b/pkgs/by-name/ka/karlyriceditor/package.nix
@@ -4,7 +4,7 @@
   fetchFromGitHub,
   fetchpatch,
   qt6,
-  ffmpeg_4,
+  ffmpeg_7-headless,
   pkg-config,
 }:
 
@@ -19,6 +19,9 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-eW5sO1gjuwIighnlylJQd9QC+07s1MZX/oPyaHIi/Qs=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   patches = [
     # fix build with Qt 6.10, remove after next release
     # https://github.com/gyunaev/karlyriceditor/pull/38
@@ -35,7 +38,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   buildInputs = [
-    ffmpeg_4
+    ffmpeg_7-headless
     qt6.qtmultimedia
   ];
 
