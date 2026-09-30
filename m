From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] openjdk: convert some conditionals
Date: Wed, 30 Sep 2026 17:19:07 +0000
Message-ID: <568738.patch.c28b0c9c849f@nixpkgs.nixlore.dev>
In-Reply-To: <568738@nixpkgs.nixlore.dev>
References: <568738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/568738/commits/c28b0c9c849f8d2f71d8ec19ad8b7c70d8b0980d
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses the new conditional functions defined earlier, and helps the
code be more understandable. Note the annoying issue with `between`
being inclusive at low end and exclusive at high.
---
 pkgs/development/compilers/openjdk/generic.nix | 14 ++++++--------
 1 file changed, 6 insertions(+), 8 deletions(-)

diff --git a/pkgs/development/compilers/openjdk/generic.nix b/pkgs/development/compilers/openjdk/generic.nix
index 81792f0da541..84c857500dc6 100644
--- a/pkgs/development/compilers/openjdk/generic.nix
+++ b/pkgs/development/compilers/openjdk/generic.nix
@@ -233,7 +233,7 @@ stdenv.mkDerivation (finalAttrs: {
     libxrandr
     fontconfig
   ]
-  ++ lib.optionals (atLeast11 && !atLeast21) [
+  ++ lib.optionals (between "11" "21") [
     harfbuzz
   ]
   ++ lib.optionals atLeast11 [
@@ -298,7 +298,7 @@ stdenv.mkDerivation (finalAttrs: {
         "--with-milestone=fcs"
       ]
   )
-  ++ lib.optionals (!atLeast21 && atLeast11) [
+  ++ lib.optionals (between "11" "21") [
     "--with-freetype=system"
     "--with-harfbuzz=system"
   ]
@@ -307,7 +307,7 @@ stdenv.mkDerivation (finalAttrs: {
     "--with-libpng=system"
     "--with-lcms=system"
   ]
-  ++ lib.optionals (featureVersion == "11") [
+  ++ lib.optionals (is "11") [
     "--disable-warnings-as-errors"
   ]
   # OpenJDK 11 cannot be built by recent versions of Clang, as far as I can tell (see
@@ -322,9 +322,7 @@ stdenv.mkDerivation (finalAttrs: {
   # This probably shouldn’t apply to OpenJDK 21; see
   # b7e68243306833845cbf92e2ea1e0cf782481a51 which removed it for
   # versions 15 through 20.
-  ++ lib.optional (
-    (featureVersion == "11" || featureVersion == "21") && stdenv.hostPlatform.isx86_64
-  ) "--with-jvm-features=zgc"
+  ++ lib.optional ((is "11" || is "21") && stdenv.hostPlatform.isx86_64) "--with-jvm-features=zgc"
   ++ lib.optional headless (if atLeast11 then "--enable-headless-only" else "--disable-headful")
   ++ lib.optional (!headless && enableJavaFX) "--with-import-modules=${openjfx_jdk}";
 
@@ -355,7 +353,7 @@ stdenv.mkDerivation (finalAttrs: {
           # `cc1plus: error: '-Wformat-security' ignored without '-Wformat' [-Werror=format-security]`
           # when building jtreg
           [ "-Wformat" ]
-          ++ lib.optionals (stdenv.cc.isGNU && featureVersion == "11") [
+          ++ lib.optionals (stdenv.cc.isGNU && is "11") [
             # Fix build with gcc15
             "-std=gnu17"
           ]
@@ -380,7 +378,7 @@ stdenv.mkDerivation (finalAttrs: {
             "-Wno-error=int-conversion"
             "-Wno-error=incompatible-pointer-types"
           ]
-          ++ lib.optionals (stdenv.cc.isGNU && featureVersion == "8") [
+          ++ lib.optionals (stdenv.cc.isGNU && is "8") [
             # Fix build with gcc15
             "-std=gnu17"
           ]
