From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/52] analog: use finalAttrs, update fetchFromGitHub args, fix LANGDIR path
Date: Sat, 21 Feb 2026 14:28:09 +0000
Message-ID: <492790.patch.858d5017cfb6@nixpkgs.nixlore.dev>
In-Reply-To: <492790@nixpkgs.nixlore.dev>
References: <492790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492790/commits/858d5017cfb618bc29c73c95b706bbf2057a7fbf
X-GitHub-Login: player131007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Switch to finalAttrs form, replace rev/sha256 with tag/hash, and hardcode
LANGDIR to "analog" instead of using ${pname} for consistency.
---
 pkgs/by-name/an/analog/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/analog/package.nix b/pkgs/by-name/an/analog/package.nix
index 6bfb07561a27..38da846cc176 100644
--- a/pkgs/by-name/an/analog/package.nix
+++ b/pkgs/by-name/an/analog/package.nix
@@ -8,15 +8,15 @@
   libpng,
 }:
 
-stdenv.mkDerivation rec {
+stdenv.mkDerivation (finalAttrs: {
   pname = "analog";
   version = "6.0.18";
 
   src = fetchFromGitHub {
     owner = "c-amie";
     repo = "analog-ce";
-    tag = version;
-    sha256 = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
+    tag = finalAttrs.version;
+    hash = "sha256-NCturEibnpl6+paUZezksHzP33WtAzfIolvBLeEHXjY=";
   };
 
   buildInputs = [
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   postPatch = ''
     sed -i src/anlghead.h \
       -e "s|#define DEFAULTCONFIGFILE .*|#define DEFAULTCONFIGFILE \"$out/etc/analog.cfg\"|g" \
-      -e "s|#define LANGDIR .*|#define LANGDIR \"$out/share/${pname}/lang/\"|g"
+      -e "s|#define LANGDIR .*|#define LANGDIR \"$out/share/analog/lang/\"|g"
     substituteInPlace src/Makefile \
       --replace-fail "gcc" "${stdenv.cc.targetPrefix}cc" \
       --replace-fail "LIBS = -lm" "LIBS = -lm -lpng -lgd -ljpeg -lz -lbz2" \
@@ -54,4 +54,4 @@ stdenv.mkDerivation rec {
     mainProgram = "analog";
   };
 
-}
+})
