From: "Angel J" <78835633+Iamanaws@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] skia-aseprite: fix build on darwin
Date: Sat, 24 Jan 2026 03:50:19 +0000
Message-ID: <483261.patch.4afddcd153c1@nixpkgs.nixlore.dev>
In-Reply-To: <483261@nixpkgs.nixlore.dev>
References: <483261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483261/commits/4afddcd153c1dbddf52d06ddfe39c833dab6986d
X-GitHub-Login: brett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/skia-aseprite/package.nix | 11 +++++++++--
 1 file changed, 9 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/sk/skia-aseprite/package.nix b/pkgs/by-name/sk/skia-aseprite/package.nix
index cb56f0a9475b..3379f6fef5c5 100644
--- a/pkgs/by-name/sk/skia-aseprite/package.nix
+++ b/pkgs/by-name/sk/skia-aseprite/package.nix
@@ -2,6 +2,7 @@
   aseprite,
   clangStdenv,
   expat,
+  cctools,
   fetchFromGitHub,
   fetchgit,
   fontconfig,
@@ -38,6 +39,10 @@ clangStdenv.mkDerivation (finalAttrs: {
     gn
     ninja
     python3
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isDarwin [
+    # Skia's build invokes `libtool -static` on Darwin to create `.a` archives.
+    cctools.libtool
   ];
 
   # Using substituteInPlace because no clean upstream backport for GCC 15 exists for this version of Skia, newer versions fix this with large refactorings.
@@ -68,13 +73,15 @@ clangStdenv.mkDerivation (finalAttrs: {
     expat
     fontconfig
     harfbuzzFull
-    libglvnd
     libjpeg
     libpng
     libwebp
+    zlib
+  ]
+  ++ lib.optionals clangStdenv.hostPlatform.isLinux [
+    libglvnd
     libX11
     libgbm
-    zlib
   ];
 
   buildPhase = ''
