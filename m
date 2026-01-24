From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 23/24] xlockmore: migrate to finalAttrs
Date: Sat, 24 Jan 2026 17:16:03 +0000
Message-ID: <483404.patch.4bef421d2543@nixpkgs.nixlore.dev>
In-Reply-To: <483404@nixpkgs.nixlore.dev>
References: <483404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483404/commits/4bef421d25437094895a2b3d70a768c37396f8db
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xl/xlockmore/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/xl/xlockmore/package.nix b/pkgs/by-name/xl/xlockmore/package.nix
index ffb98a696a60..d7a22cfb025d 100644
--- a/pkgs/by-name/xl/xlockmore/package.nix
+++ b/pkgs/by-name/xl/xlockmore/package.nix
@@ -11,12 +11,12 @@
   autoreconfHook,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "xlockmore";
   version = "5.86";
 
   src = fetchurl {
-    url = "http://sillycycle.com/xlock/xlockmore-${version}.tar.xz";
+    url = "http://sillycycle.com/xlock/xlockmore-${finalAttrs.version}.tar.xz";
     sha256 = "sha256-fvsR499tYAlTj9Ld8SpGpAbvh4iT5+USmZllCU3S9Fw=";
     curlOpts = "--user-agent 'Mozilla/5.0'";
   };
@@ -42,7 +42,7 @@ stdenv.mkDerivation rec {
 
   postPatch =
     let
-      makePath = p: lib.concatMapStringsSep " " (x: x + "/" + p) buildInputs;
+      makePath = p: lib.concatMapStringsSep " " (x: x + "/" + p) finalAttrs.buildInputs;
       inputs = "${makePath "lib"} ${makePath "include"}";
     in
     ''
@@ -60,4 +60,4 @@ stdenv.mkDerivation rec {
     platforms = lib.platforms.linux;
     mainProgram = "xlock";
   };
-}
+})
