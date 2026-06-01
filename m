From: "Luflosi" <luflosi@luflosi.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mp3fs: use fuse3
Date: Mon, 01 Jun 2026 16:07:42 +0000
Message-ID: <526764.patch.ea812c1006ae@nixpkgs.nixlore.dev>
In-Reply-To: <526764@nixpkgs.nixlore.dev>
References: <526764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526764/commits/ea812c1006ae44a709b38d9247918ed272bacdd8
X-GitHub-Login: Luflosi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fuse (2.x) is being deprecated, so replace it with fuse3 (3.x).
See https://github.com/NixOS/nixpkgs/issues/526161.
---
 pkgs/by-name/mp/mp3fs/package.nix | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/mp/mp3fs/package.nix b/pkgs/by-name/mp/mp3fs/package.nix
index d5815c1c0fe5..82bffadb83ed 100644
--- a/pkgs/by-name/mp/mp3fs/package.nix
+++ b/pkgs/by-name/mp/mp3fs/package.nix
@@ -2,8 +2,9 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch2,
   flac,
-  fuse,
+  fuse3,
   lame,
   libid3tag,
   libvorbis,
@@ -24,6 +25,15 @@ stdenv.mkDerivation (finalAttrs: {
     hash = "sha256-lueF8fEV+0LQOxf2MhK9dPWkfsTF4nP3PijqjJvDPzo=";
   };
 
+  patches = [
+    (fetchpatch2 {
+      name = "Enable fuse3 support.patch";
+      # https://github.com/khenriks/mp3fs/pull/81
+      url = "https://github.com/khenriks/mp3fs/commit/6e1326de4a19b236eef88b89599755adf394526f.patch?full_index=1";
+      hash = "sha256-V2HZy0jiXAHGAjre+QtCdGev7maWJ8hW3F2e/87CEKA=";
+    })
+  ];
+
   nativeBuildInputs = [
     autoreconfHook
     pkg-config
@@ -32,7 +42,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     flac
-    fuse
+    fuse3
     lame
     libid3tag
     libvorbis
