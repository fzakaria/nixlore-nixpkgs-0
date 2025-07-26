From: "PhiliPdB" <phlpdbrn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libraw: cleanup and modernize
Date: Sat, 26 Jul 2025 12:05:39 +0000
Message-ID: <428584.patch.6ca1c4ae536f@nixpkgs.nixlore.dev>
In-Reply-To: <428584@nixpkgs.nixlore.dev>
References: <428584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428584/commits/6ca1c4ae536fa8554c375f05ce45af250d7f37cc
X-GitHub-Login: PhiliPdB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Use `finalAttrs`
- `rev` -> `tag`
- Remove `with lib;`
- Cleanup imports
---
 pkgs/by-name/li/libraw/package.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/li/libraw/package.nix b/pkgs/by-name/li/libraw/package.nix
index f47a7c5b0119..157096563529 100644
--- a/pkgs/by-name/li/libraw/package.nix
+++ b/pkgs/by-name/li/libraw/package.nix
@@ -7,20 +7,19 @@
   pkg-config,
 
   # for passthru.tests
-  freeimage,
   hdrmerge,
   imagemagick,
   python3,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "libraw";
   version = "0.21.4";
 
   src = fetchFromGitHub {
     owner = "LibRaw";
     repo = "LibRaw";
-    rev = version;
+    tag = finalAttrs.version;
     hash = "sha256-JAGIM7A9RbK22F8KczRcb+29t4fDDXzoCA3a4s/z6Q8=";
   };
 
@@ -45,17 +44,17 @@ stdenv.mkDerivation rec {
   '';
 
   passthru.tests = {
-    inherit imagemagick hdrmerge; # freeimage
+    inherit imagemagick hdrmerge;
     inherit (python3.pkgs) rawkit;
   };
 
-  meta = with lib; {
+  meta = {
     description = "Library for reading RAW files obtained from digital photo cameras (CRW/CR2, NEF, RAF, DNG, and others)";
     homepage = "https://www.libraw.org/";
-    license = with licenses; [
+    license = with lib.licenses; [
       cddl
       lgpl2Plus
     ];
-    platforms = platforms.unix;
+    platforms = lib.platforms.unix;
   };
-}
+})
