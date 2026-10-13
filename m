From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] commandergenius: 3.5.2 -> 3.6.4
Date: Tue, 13 Oct 2026 01:27:59 +0000
Message-ID: <573441.patch.a446cf9e0a76@nixpkgs.nixlore.dev>
In-Reply-To: <573441@nixpkgs.nixlore.dev>
References: <573441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573441/commits/a446cf9e0a76533e5bf147f4d80fd167793fc66e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commandergenius/package.nix | 15 ++-------------
 1 file changed, 2 insertions(+), 13 deletions(-)

diff --git a/pkgs/by-name/co/commandergenius/package.nix b/pkgs/by-name/co/commandergenius/package.nix
index 70d515fdd09a..a3fb66e943f4 100644
--- a/pkgs/by-name/co/commandergenius/package.nix
+++ b/pkgs/by-name/co/commandergenius/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchFromGitLab,
-  fetchpatch,
   SDL2,
   SDL2_image,
   pkg-config,
@@ -20,13 +19,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "commandergenius";
-  version = "3.5.2";
+  version = "3.6.4";
 
   src = fetchFromGitLab {
     owner = "Dringgstein";
     repo = "Commander-Genius";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4WfHdgn8frcDVa3Va6vo/jZihf09vIs+bNdAxScgovE=";
+    hash = "sha256-pjSWAr3qYLWEwwu/ocXbB1smfPsJ7NAtbForPHenN9Q=";
   };
 
   buildInputs = [
@@ -57,16 +56,6 @@ stdenv.mkDerivation (finalAttrs: {
     pkg-config
   ];
 
-  patches = [
-    # Fixes a broken build due to a renamed inner struct of SDL_ttf.
-    # Should be removable as soon as upstream releases v. 3.5.3.
-    (fetchpatch {
-      name = "fix-sdl-ttf_font_rename.patch";
-      url = "https://github.com/gerstrong/Commander-Genius/commit/e8af0d16970d75e94392f57de0992dfddc509bc3.patch";
-      hash = "sha256-bcCzXzh9yDngwHMfQTrnvyDal4YBiBcMTtKTgt9BtDk=";
-    })
-  ];
-
   postPatch = ''
     NIX_CFLAGS_COMPILE="$NIX_CFLAGS_COMPILE $(sdl2-config --cflags)"
     sed -i 's,APPDIR games,APPDIR bin,' src/install.cmake
