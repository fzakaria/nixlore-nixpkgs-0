From: "rafaelrc7" <contact@rafaelrc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] gforth: Modernise derivation
Date: Wed, 08 Oct 2025 07:00:19 +0000
Message-ID: <449792.patch.e9a123ce314a@nixpkgs.nixlore.dev>
In-Reply-To: <449792@nixpkgs.nixlore.dev>
References: <449792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/449792/commits/e9a123ce314ae63498c7837e89c3b28ad1b47c82
X-GitHub-Login: rafaelrc7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Replace `rec` with `(finalAttrs: { ... })`
- Replace deprecated `gpl3` with proper `gpl3Plus`
- Add `mainProgram` and proper `homepage` meta attributes
---
 pkgs/by-name/gf/gforth/boot-forth.nix |  2 +-
 pkgs/by-name/gf/gforth/package.nix    | 14 ++++++++------
 2 files changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/gf/gforth/boot-forth.nix b/pkgs/by-name/gf/gforth/boot-forth.nix
index 977e7ab5988c..13c0cd5955e2 100644
--- a/pkgs/by-name/gf/gforth/boot-forth.nix
+++ b/pkgs/by-name/gf/gforth/boot-forth.nix
@@ -23,7 +23,7 @@ stdenv.mkDerivation {
   meta = {
     description = "Forth implementation of the GNU project (outdated version used to bootstrap)";
     homepage = "https://www.gnu.org/software/gforth/";
-    license = lib.licenses.gpl3;
+    license = lib.licenses.gpl3Plus;
     platforms = lib.platforms.all;
   };
 }
diff --git a/pkgs/by-name/gf/gforth/package.nix b/pkgs/by-name/gf/gforth/package.nix
index 4386164e23b2..7ba62baa80f0 100644
--- a/pkgs/by-name/gf/gforth/package.nix
+++ b/pkgs/by-name/gf/gforth/package.nix
@@ -14,15 +14,14 @@ let
   bootForth = callPackage ./boot-forth.nix { };
   lispDir = "${placeholder "out"}/share/emacs/site-lisp";
 in
-stdenv.mkDerivation rec {
-
+stdenv.mkDerivation (finalAttrs: {
   pname = "gforth";
   version = "0.7.9_20251001";
 
   src = fetchFromGitHub {
     owner = "forthy42";
     repo = "gforth";
-    rev = version;
+    rev = finalAttrs.version;
     hash = "sha256-u9snXcFa/YYvITgMBY8FRYyyLFhHCP6hWA5ljwdKGLk=";
   };
 
@@ -35,6 +34,7 @@ stdenv.mkDerivation rec {
     bootForth
     swig
   ];
+
   buildInputs = [
     libffi
   ];
@@ -54,9 +54,11 @@ stdenv.mkDerivation rec {
 
   meta = {
     description = "Forth implementation of the GNU project";
-    homepage = "https://github.com/forthy42/gforth";
-    license = lib.licenses.gpl3;
+    homepage = "https://www.gnu.org/software/gforth";
+    downloadPage = "https://github.com/forthy42/gforth";
+    license = lib.licenses.gpl3Plus;
     broken = stdenv.hostPlatform.isDarwin && stdenv.hostPlatform.isAarch64; # segfault when running ./gforthmi
     platforms = lib.platforms.all;
+    mainProgram = "gforth";
   };
-}
+})
