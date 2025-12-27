From: =?utf-8?q?Magnus_Gro=C3=9F?= <magnus@mggross.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] arcan: 0.7.0.1 -> 0.7.1
Date: Sat, 27 Dec 2025 10:52:36 +0000
Message-ID: <474538.patch.a3eecdbc4a97@nixpkgs.nixlore.dev>
In-Reply-To: <474538@nixpkgs.nixlore.dev>
References: <474538@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/474538/commits/a3eecdbc4a97ab3b65d061aeef7d2322782ec87f
X-GitHub-Login: vimpostor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ar/arcan/package.nix | 12 ------------
 pkgs/by-name/ar/arcan/sources.nix |  8 +++++---
 2 files changed, 5 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/ar/arcan/package.nix b/pkgs/by-name/ar/arcan/package.nix
index 43dd94383e6d..0f723a613e20 100644
--- a/pkgs/by-name/ar/arcan/package.nix
+++ b/pkgs/by-name/ar/arcan/package.nix
@@ -4,7 +4,6 @@
   callPackage,
   cmake,
   espeak-ng,
-  fetchpatch2,
   ffmpeg,
   file,
   freetype,
@@ -164,17 +163,6 @@ stdenv.mkDerivation (finalAttrs: {
       popd
     '';
 
-  patches = [
-    # Upstream patch to support ffmpeg 8
-    (fetchpatch2 {
-      name = "0001-build-fix-build-with-latest-ffmpeg.patch";
-      url = "https://chiselapp.com/user/letoram/repository/arcan/vpatch?from=cc6f24de2134282a&to=25bbde5eec7033d3";
-      hash = "sha256-i8d/X/xmEGWpO9fG6BerW//JnosPwDolXvMFsuv39IM=";
-      stripLen = 1;
-      extraPrefix = "src/";
-    })
-  ];
-
   postPatch = ''
     substituteInPlace ./src/platform/posix/paths.c \
       --replace-fail "/usr/bin" "$out/bin" \
diff --git a/pkgs/by-name/ar/arcan/sources.nix b/pkgs/by-name/ar/arcan/sources.nix
index 8197cc1fb668..2296acf66870 100644
--- a/pkgs/by-name/ar/arcan/sources.nix
+++ b/pkgs/by-name/ar/arcan/sources.nix
@@ -1,5 +1,6 @@
 {
   fetchFromGitHub,
+  fetchFromGitea,
 }:
 
 {
@@ -7,13 +8,14 @@
     let
       self = {
         pname = "arcan";
-        version = "0.7.0.1";
+        version = "0.7.1";
 
-        src = fetchFromGitHub {
+        src = fetchFromGitea {
+          domain = "codeberg.org";
           owner = "letoram";
           repo = "arcan";
           tag = self.version;
-          hash = "sha256-AbIMZOyEvRQzlmNetImLnBBoSaFUsy4k1NNSO0mI8FI=";
+          hash = "sha256-rADO6xLkUa3iIOSOR96fr1mR7wAUJpsSPoVn+CTNyOo=";
         };
       };
     in
