From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ioquake3: fix riscv cross-compilation
Date: Mon, 24 Aug 2026 13:32:00 +0000
Message-ID: <556068.patch.b99582ee3d34@nixpkgs.nixlore.dev>
In-Reply-To: <556068@nixpkgs.nixlore.dev>
References: <556068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/556068/commits/b99582ee3d348a9db0f371750e6c27a5911f3a15
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5252590203eca927b74d473481b94db0a8efeb97)
---
 pkgs/by-name/io/ioquake3/package.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/io/ioquake3/package.nix b/pkgs/by-name/io/ioquake3/package.nix
index d10726ced535..8b416ee1782a 100644
--- a/pkgs/by-name/io/ioquake3/package.nix
+++ b/pkgs/by-name/io/ioquake3/package.nix
@@ -17,7 +17,6 @@
   libjpeg,
   makeDesktopItem,
   freetype,
-  mumble,
   unstableGitUpdater,
   bc,
   buildPackages,
@@ -49,16 +48,15 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     SDL2
-    libGL
-    openal
     curl
-    speex
-    opusfile
+    freetype
+    libGL
+    libjpeg
     libogg
     libvorbis
-    libjpeg
-    freetype
-    mumble
+    openal
+    opusfile
+    speex
   ];
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
