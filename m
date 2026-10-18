From: "Hythera" <87016780+Hythera@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 018/100] poppler: 26.06.0 -> 26.09.0
Date: Sun, 18 Oct 2026 05:20:06 +0000
Message-ID: <575490.patch.2744b7667b0f@nixpkgs.nixlore.dev>
In-Reply-To: <575490@nixpkgs.nixlore.dev>
References: <575490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575490/commits/2744b7667b0f318f9d2df58531d9e3fe576288ad
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

changelog: https://gitlab.freedesktop.org/poppler/poppler/-/raw/poppler-26.09.0/NEWS

diff: https://gitlab.freedesktop.org/poppler/poppler/-/compare/poppler-26.06.0...poppler-26.09.0
(cherry picked from commit 6e699d9302bdc7b59cc1159ced8e6366afe3a702)
---
 .../development/libraries/poppler/default.nix | 27 +++++++++----------
 1 file changed, 12 insertions(+), 15 deletions(-)

diff --git a/pkgs/development/libraries/poppler/default.nix b/pkgs/development/libraries/poppler/default.nix
index b04dcd0e1dd0..03873ae39191 100644
--- a/pkgs/development/libraries/poppler/default.nix
+++ b/pkgs/development/libraries/poppler/default.nix
@@ -3,7 +3,6 @@
   stdenv,
   fetchurl,
   fetchFromGitLab,
-  fetchpatch,
   cairo,
   clang-tools,
   cmake,
@@ -12,12 +11,14 @@
   fontconfig,
   freetype,
   glib,
+  harfbuzz,
   lcms,
   libiconv,
   libintl,
   libjpeg,
   libtiff,
   ninja,
+  noto-fonts-cjk-sans,
   openjpeg,
   pkg-config,
   python3,
@@ -58,13 +59,13 @@ let
     domain = "gitlab.freedesktop.org";
     owner = "poppler";
     repo = "test";
-    rev = "f0068e9c530017ad811d1f28b95f9b7f59264e37";
-    hash = "sha256-Xf8duSh0r1o09b5BKB7mBvzrMfXYlzTuTOuK2ZCeItc=";
+    rev = "48b6219b84fc0a708040cb279d51095cc4e1c603";
+    hash = "sha256-2eH4dZs2J0CeTWrXOYEHb0Xnpfa7tX8mi7AX2E9D41U=";
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "poppler-${suffix}";
-  version = "26.06.0";
+  version = "26.09.0";
 
   outputs = [
     "out"
@@ -73,19 +74,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   src = fetchurl {
     url = "https://poppler.freedesktop.org/poppler-${finalAttrs.version}.tar.xz";
-    hash = "sha256-TLTlo9yMte7HUciiPIuhn2H5be3AzQfSruawyOLPa6Q=";
+    hash = "sha256-gFnq22gFNAdo8TjEZbV/gWTJK0oHc8N+8DHqbA2Yey4=";
   };
 
-  patches = [
-    # Backports Darwin crash fix from upstream
-    # https://gitlab.freedesktop.org/poppler/poppler/-/work_items/1743
-    (fetchpatch {
-      name = "darwin-mutex-lock-crash.patch";
-      url = "https://gitlab.freedesktop.org/poppler/poppler/-/commit/08f4bca6a669f9fce75dbab743db559a86591738.patch";
-      hash = "sha256-+eWqVK/v3Ys9k2+z/dCoS2o82m039UER1StMUW4PIgM=";
-    })
-  ];
-
   nativeBuildInputs = [
     cmake
     ninja
@@ -105,6 +96,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     boost
+    harfbuzz
     libiconv
     libintl
   ]
@@ -137,6 +129,11 @@ stdenv.mkDerivation (finalAttrs: {
     gpgme
   ];
 
+  # Test `fontsubsetting-basic-test` needs a font that supports cjk.
+  nativeCheckInputs = [
+    noto-fonts-cjk-sans
+  ];
+
   cmakeFlags = [
     (mkFlag true "UNSTABLE_API_ABI_HEADERS") # previously "XPDF_HEADERS"
     (mkFlag (!minimal) "GLIB")
