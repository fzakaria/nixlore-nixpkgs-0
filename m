From: "Kevin Cox" <kevincox@kevincox.ca>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] performous: Pin to ffmpeg 7
Date: Sun, 28 Dec 2025 03:46:37 +0000
Message-ID: <474715.patch.a8e5d7727131@nixpkgs.nixlore.dev>
In-Reply-To: <474715@nixpkgs.nixlore.dev>
References: <474715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474715/commits/a8e5d77271315b37840104dc86a54e106f75dc55
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fixes the build.

Performous was patched with ffmpeg 8 support (https://github.com/performous/performous/pull/1087) however this patch has not been released and doesn't apply cleanly. It seemed best to revert to ffmpeg 7 for now until a fully supported version is released.

(cherry picked from commit 9c4df57016a4fd7f0fc9ff8e3bf3f806b5a78529)
---
 pkgs/by-name/pe/performous/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pe/performous/package.nix b/pkgs/by-name/pe/performous/package.nix
index ef77e756f91b..9256a64c627a 100644
--- a/pkgs/by-name/pe/performous/package.nix
+++ b/pkgs/by-name/pe/performous/package.nix
@@ -7,7 +7,7 @@
   aubio,
   boost,
   cmake,
-  ffmpeg,
+  ffmpeg_7,
   fmt,
   gettext,
   glew,
@@ -84,7 +84,7 @@ stdenv.mkDerivation rec {
     SDL2
     aubio
     boost
-    ffmpeg
+    ffmpeg_7
     fmt
     glew
     glibmm
