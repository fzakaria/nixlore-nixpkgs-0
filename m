From: "Xiangyan Sun" <wishstudio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] electricsheep: fix build with boost 1.89
Date: Fri, 17 Apr 2026 10:30:05 +0000
Message-ID: <510846.patch.35047196974f@nixpkgs.nixlore.dev>
In-Reply-To: <510846@nixpkgs.nixlore.dev>
References: <510846@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510846/commits/35047196974f201ffdfa4ffeb8baa22b3cf2f071
X-GitHub-Login: wishstudio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/el/electricsheep/package.nix | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/el/electricsheep/package.nix b/pkgs/by-name/el/electricsheep/package.nix
index 82419173a056..82ae25f2c25e 100644
--- a/pkgs/by-name/el/electricsheep/package.nix
+++ b/pkgs/by-name/el/electricsheep/package.nix
@@ -2,9 +2,10 @@
   lib,
   stdenv,
   fetchFromGitHub,
+  fetchpatch,
   autoreconfHook,
   wxwidgets_3_2,
-  ffmpeg,
+  ffmpeg_7,
   lua5_1,
   curl,
   libpng,
@@ -34,6 +35,11 @@ stdenv.mkDerivation {
   patches = [
     # <https://github.com/scottdraves/electricsheep/pull/126>
     ./boost-1.85.patch
+    (fetchpatch {
+      url = "https://gitweb.gentoo.org/repo/proj/guru.git/plain/app-misc/electricsheep/files/electricsheep-boost-system-r1.patch?id=b9f2c3c92d29ed57491a88e45dc8a99bbc73fc15";
+      hash = "sha256-wCRT0pSC9w+XXAbeCTukvPMu5mVeGdfwnkBieMmBIwA=";
+      extraPrefix = "";
+    })
   ];
 
   nativeBuildInputs = [
@@ -43,7 +49,7 @@ stdenv.mkDerivation {
 
   buildInputs = [
     wxwidgets_3_2
-    ffmpeg
+    ffmpeg_7
     lua5_1
     curl
     libpng
