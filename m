From: "Zaechus" <zaechus@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] devilutionx: 1.5.4 -> 1.5.5
Date: Thu, 30 Oct 2025 20:17:01 +0000
Message-ID: <457083.patch.c83e7752ddc6@nixpkgs.nixlore.dev>
In-Reply-To: <457083@nixpkgs.nixlore.dev>
References: <457083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457083/commits/c83e7752ddc66d26587fbe98dc72190c7020b354
X-GitHub-Login: Zaechus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/de/devilutionx/package.nix | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/de/devilutionx/package.nix b/pkgs/by-name/de/devilutionx/package.nix
index a3f8d21ba257..cf9ff5ebb9a3 100644
--- a/pkgs/by-name/de/devilutionx/package.nix
+++ b/pkgs/by-name/de/devilutionx/package.nix
@@ -12,7 +12,9 @@
   SDL2_image,
   SDL_audiolib,
   simpleini,
+  flac,
   fmt,
+  libogg,
   libpng,
   libtiff,
   libwebp,
@@ -45,20 +47,20 @@ let
     owner = "diasurgical";
     repo = "libzt";
     fetchSubmodules = true;
-    rev = "d6c6a069a5041a3e89594c447ced3f15d77618b8";
-    sha256 = "sha256-ttRJLfaGHzhS4jd8db7BNPWROCti3ZxuRouqsL/M5ew=";
+    rev = "1a9d83b8c4c2bdcd7ea6d8ab1dd2771b16eb4e13";
+    sha256 = "sha256-/A77ZM4s+br1hYa0OBdjXcWXUXYG+GiEYcW8VB+UJHo=";
   };
 in
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "devilutionx";
-  version = "1.5.4";
+  version = "1.5.5";
 
   src = fetchFromGitHub {
     owner = "diasurgical";
     repo = "devilutionX";
     tag = finalAttrs.version;
-    hash = "sha256-F23MTe7vMOgIBH6qm7X1+8gIMmN9E+d/GZnFsQZt2cM=";
+    hash = "sha256-XfHpKERYZ+VCeWx95568FEEZ4UZg3Z4abA8mG4kHjy0=";
   };
 
   patches = [ ./add-nix-share-path-to-mpq-search.patch ];
@@ -83,7 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     bzip2
+    flac
     fmt
+    libogg
     libpng
     libtiff
     libwebp
