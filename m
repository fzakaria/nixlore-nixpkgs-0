From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cddiscid: update upstream repo
Date: Thu, 24 Sep 2026 19:51:54 +0000
Message-ID: <566613.patch.2b614eecc2b0@nixpkgs.nixlore.dev>
In-Reply-To: <566613@nixpkgs.nixlore.dev>
References: <566613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566613/commits/2b614eecc2b05678d0985e66cb1ef94848eb32b9
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cd/cddiscid/package.nix | 12 +++++++-----
 1 file changed, 7 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/cd/cddiscid/package.nix b/pkgs/by-name/cd/cddiscid/package.nix
index e866796f09d5..0b98927866ef 100644
--- a/pkgs/by-name/cd/cddiscid/package.nix
+++ b/pkgs/by-name/cd/cddiscid/package.nix
@@ -1,5 +1,5 @@
 {
-  fetchurl,
+  fetchFromGitHub,
   lib,
   stdenv,
 }:
@@ -8,9 +8,11 @@ stdenv.mkDerivation (finalAttrs: {
   pname = "cd-discid";
   version = "1.4";
 
-  src = fetchurl {
-    url = "http://linukz.org/download/cd-discid-${finalAttrs.version}.tar.gz";
-    sha256 = "0qrcvn7227qaayjcd5rm7z0k5q89qfy5qkdgwr5pd7ih0va8rmpz";
+  src = fetchFromGitHub {
+    owner = "taem";
+    repo = "cd-discid";
+    tag = finalAttrs.version;
+    hash = "sha256-HHpqMRJr4PkmKgqGTyr8JSErcnQ2jwBqyCr4MvDoP68=";
   };
 
   installFlags = [
@@ -19,7 +21,7 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   meta = {
-    homepage = "http://linukz.org/cd-discid.shtml";
+    homepage = "https://github.com/taem/cd-discid";
     license = lib.licenses.gpl2Plus;
     platforms = lib.platforms.unix;
     description = "Command-line utility to get CDDB discid information from a CD-ROM disc";
