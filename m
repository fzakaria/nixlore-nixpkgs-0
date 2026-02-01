From: "leiserfg" <leiserfg@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] glslviewer: 3.2.4 -> 3.5.1
Date: Sun, 01 Feb 2026 21:49:50 +0000
Message-ID: <486048.patch.6e35baca32a4@nixpkgs.nixlore.dev>
In-Reply-To: <486048@nixpkgs.nixlore.dev>
References: <486048@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/486048/commits/6e35baca32a4d0daf62eb1d72da60cebf82ed7ca
X-GitHub-Login: leiserfg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/gl/glslviewer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/gl/glslviewer/package.nix b/pkgs/by-name/gl/glslviewer/package.nix
index 6180075d63b9..8f323914fee7 100644
--- a/pkgs/by-name/gl/glslviewer/package.nix
+++ b/pkgs/by-name/gl/glslviewer/package.nix
@@ -14,16 +14,17 @@
   libGLU,
   ffmpeg_7,
   ncurses,
+  python3,
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "glslviewer";
-  version = "3.2.4";
+  version = "3.5.1";
   src = fetchFromGitHub {
     owner = "patriciogonzalezvivo";
     repo = "glslViewer";
     fetchSubmodules = true;
     tag = finalAttrs.version;
-    hash = "sha256-Ve3wmX5+kABCu8IRe4ySrwsBJm47g1zvMqDbqrpQl88=";
+    hash = "sha256-gQF3hkudQXxI3t1e0Iaa4dYbVc3I7lBekt5jmJLJFpI=";
   };
   nativeBuildInputs = [
     cmake
@@ -40,9 +41,8 @@ stdenv.mkDerivation (finalAttrs: {
     libGLU
     ncurses
     ffmpeg_7
+    python3
   ];
-
-  cmakeFlags = [ "-DCMAKE_POLICY_VERSION_MINIMUM=3.20" ];
   meta = {
     description = "Live GLSL coding renderer";
     homepage = "https://patriciogonzalezvivo.com/2015/glslViewer/";
