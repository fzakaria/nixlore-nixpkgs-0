From: "aleksana" <me@aleksana.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] nvi: cleanup
Date: Sun, 16 Nov 2025 12:20:27 +0000
Message-ID: <462214.patch.4cf198b6ab0e@nixpkgs.nixlore.dev>
In-Reply-To: <462214@nixpkgs.nixlore.dev>
References: <462214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462214/commits/4cf198b6ab0eea42869e38c4a0b3b426dce92333
X-GitHub-Login: Aleksanaa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nv/nvi/package.nix | 21 ++++++++++++++++-----
 1 file changed, 16 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/nv/nvi/package.nix b/pkgs/by-name/nv/nvi/package.nix
index 645990b7669c..c855c6e0cc17 100644
--- a/pkgs/by-name/nv/nvi/package.nix
+++ b/pkgs/by-name/nv/nvi/package.nix
@@ -2,7 +2,6 @@
   lib,
   stdenv,
   fetchurl,
-  fetchpatch,
   ncurses,
   db,
 }:
@@ -13,7 +12,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://deb.debian.org/debian/pool/main/n/nvi/nvi_${version}.orig.tar.gz";
-    sha256 = "13cp9iz017bk6ryi05jn7drbv7a5dyr201zqd3r4r8srj644ihwb";
+    hash = "sha256-i8NIiJFZo0zyaPgHILJvRZ29cjtWFhB9NnOdAH5Ml40=";
   };
 
   patches =
@@ -28,16 +27,28 @@ stdenv.mkDerivation rec {
   preConfigure = ''
     cd build.unix
   '';
+
   configureScript = "../dist/configure";
+
   configureFlags = [
     "vi_cv_path_preserve=/tmp"
     "--enable-widechar"
   ];
 
-  meta = with lib; {
+  meta = {
     description = "Berkeley Vi Editor";
-    license = licenses.free;
-    platforms = platforms.unix;
+    longDescription = ''
+      nvi ("new vi") is a re-implementation of the
+      classic Berkeley text editor vi, written by
+      Keith Bostic at UC Berkeley for 4BSD. Created
+      to replace Unix-derived code in BSD, it provides
+      a clean, unencumbered version of the original
+      editor and is the default vi on all major BSD
+      systems as well as MINIX.
+    '';
+    license = lib.licenses.bsd3;
+    platforms = lib.platforms.unix;
+    mainProgram = "vi";
     broken = stdenv.hostPlatform.isDarwin; # never built on Hydra https://hydra.nixos.org/job/nixpkgs/trunk/nvi.x86_64-darwin
   };
 }
