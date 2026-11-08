From: "Nikolay Korotkiy" <sikmir@disroot.org>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_3/3]_lagrange:_1.21.2_=E2=86=92_2.0.3?=
Date: Sun, 08 Nov 2026 12:16:33 +0000
Message-ID: <584925.patch.1a478b1e34f9@nixpkgs.nixlore.dev>
In-Reply-To: <584925@nixpkgs.nixlore.dev>
References: <584925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584925/commits/1a478b1e34f93cca7fc1a0b0b622adc251969dca
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/la/lagrange/package.nix | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/la/lagrange/package.nix b/pkgs/by-name/la/lagrange/package.nix
index 427372d64410..34fa2aab5f99 100644
--- a/pkgs/by-name/la/lagrange/package.nix
+++ b/pkgs/by-name/la/lagrange/package.nix
@@ -5,14 +5,17 @@
   nix-update-script,
   cmake,
   pkg-config,
+  apple-sdk_15,
+  freetype,
   fribidi,
   harfbuzz,
+  libjxl,
   libogg,
   libwebp,
   libx11,
   mpg123,
   opusfile,
-  SDL2,
+  sdl3,
   the-foundation,
   zip,
   enableTUI ? false,
@@ -22,13 +25,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "lagrange";
-  version = "1.21.2";
+  version = "2.0.3";
 
   src = fetchFromGitHub {
     owner = "skyjake";
     repo = "lagrange";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SxAZrbtEc6mKGwNvpEqVXCpvtezvCs+l1AGH88TpPIY=";
+    hash = "sha256-kfp0uLTwZlxeBTzKADFCXx8dPMnOQukP4eGjPEz3hUg=";
   };
 
   nativeBuildInputs = [
@@ -39,18 +42,23 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = [
     the-foundation
+    freetype
     fribidi
     harfbuzz
+    libjxl
     libogg
     libwebp
     libx11
     mpg123
     opusfile
-    SDL2
+    sdl3
   ]
   ++ lib.optionals enableTUI [
     ncurses
     sealcurses
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    apple-sdk_15
   ];
 
   cmakeFlags = [
@@ -61,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
   installPhase =
     lib.optionalString stdenv.hostPlatform.isDarwin ''
       mkdir -p $out/Applications
-      mv Lagrange.app $out/Applications
+      mv app/Lagrange.app $out/Applications
     ''
     + lib.optionalString (stdenv.hostPlatform.isDarwin && enableTUI) ''
       # https://github.com/skyjake/lagrange/issues/610
