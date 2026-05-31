From: "Aliaksandr" <grubian2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] treewide: drop redundant installPhase from font packages
Date: Sun, 31 May 2026 21:35:14 +0000
Message-ID: <526518.patch.5e712d942d1f@nixpkgs.nixlore.dev>
In-Reply-To: <526518@nixpkgs.nixlore.dev>
References: <526518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526518/commits/5e712d942d1f3dd74c45ebe55e8f014f47f02f22
X-GitHub-Login: qweered
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages only set installPhase to the empty
`runHook preInstall`/`runHook postInstall` boilerplate to suppress stdenv's
default `make install`. installFonts now provides that as the default, so the
override (and the stale comments describing it) can be removed.

Assisted-by: claude-code with claude-opus-4-8[1m]-high
---
 pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix | 6 ------
 pkgs/by-name/at/atkinson-hyperlegible-next/package.nix | 6 ------
 pkgs/by-name/be/beon/package.nix                       | 5 -----
 pkgs/by-name/eb/eb-garamond/package.nix                | 7 -------
 pkgs/by-name/gu/gubbi-font/package.nix                 | 5 -----
 pkgs/by-name/lk/lklug-sinhala/package.nix              | 5 -----
 pkgs/by-name/lo/lora/package.nix                       | 7 -------
 pkgs/by-name/os/oswald/package.nix                     | 5 -----
 pkgs/by-name/wq/wqy_zenhei/package.nix                 | 5 -----
 pkgs/by-name/xi/xits-math/package.nix                  | 7 -------
 10 files changed, 58 deletions(-)

diff --git a/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
index 6ff13cca2427..1ebc031e7b1c 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible-mono/package.nix
@@ -25,12 +25,6 @@ stdenvNoCC.mkDerivation {
 
   dontBuild = true;
 
-  # default installPhase invokes python, but we still want the font hook to run
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     description = "New (2024) monospace sibling family to Atkinson Hyperlegible Next";
     homepage = "https://www.brailleinstitute.org/freefont/";
diff --git a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
index f1fd44c17506..9cf3561f79f8 100644
--- a/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
+++ b/pkgs/by-name/at/atkinson-hyperlegible-next/package.nix
@@ -25,12 +25,6 @@ stdenvNoCC.mkDerivation {
 
   nativeBuildInputs = [ installFonts ];
 
-  # default installPhase invokes python, but we still want the font hook to run
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     description = "New (2024) second version of the Atkinson Hyperlegible fonts";
     homepage = "https://www.brailleinstitute.org/freefont/";
diff --git a/pkgs/by-name/be/beon/package.nix b/pkgs/by-name/be/beon/package.nix
index e3715c8c89b0..9484b57a921b 100644
--- a/pkgs/by-name/be/beon/package.nix
+++ b/pkgs/by-name/be/beon/package.nix
@@ -31,11 +31,6 @@ stdenvNoCC.mkDerivation {
     installFonts
   ];
 
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   preInstall = "rm -r docs/proof";
   postInstall = ''
     mkfontdir $out/share/fonts
diff --git a/pkgs/by-name/eb/eb-garamond/package.nix b/pkgs/by-name/eb/eb-garamond/package.nix
index 9bd15582bb78..f5a1ee10032f 100644
--- a/pkgs/by-name/eb/eb-garamond/package.nix
+++ b/pkgs/by-name/eb/eb-garamond/package.nix
@@ -39,13 +39,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     runHook postBuild
   '';
 
-  # installFonts adds a hook to `postInstall` that installs fonts
-  # into the correct directories
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "http://www.georgduffner.at/ebgaramond/";
     description = "Digitization of the Garamond shown on the Egenolff-Berner specimen";
diff --git a/pkgs/by-name/gu/gubbi-font/package.nix b/pkgs/by-name/gu/gubbi-font/package.nix
index 0841242b1b7f..4dcd8e54160c 100644
--- a/pkgs/by-name/gu/gubbi-font/package.nix
+++ b/pkgs/by-name/gu/gubbi-font/package.nix
@@ -26,11 +26,6 @@ stdenv.mkDerivation (finalAttrs: {
 
   preBuild = "patchShebangs generate.pe";
 
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     inherit (finalAttrs.src.meta) homepage;
     description = "Kannada font";
diff --git a/pkgs/by-name/lk/lklug-sinhala/package.nix b/pkgs/by-name/lk/lklug-sinhala/package.nix
index e290d0dca176..4fbb25a8ba66 100644
--- a/pkgs/by-name/lk/lklug-sinhala/package.nix
+++ b/pkgs/by-name/lk/lklug-sinhala/package.nix
@@ -16,11 +16,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installFonts ];
 
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     description = "Unicode Sinhala font by Lanka Linux User Group";
     homepage = "http://www.lug.lk/fonts/lklug";
diff --git a/pkgs/by-name/lo/lora/package.nix b/pkgs/by-name/lo/lora/package.nix
index 8947b828a6b2..759c8a4f71b5 100644
--- a/pkgs/by-name/lo/lora/package.nix
+++ b/pkgs/by-name/lo/lora/package.nix
@@ -29,13 +29,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   nativeBuildInputs = [ installFonts ];
 
-  # installFonts adds a hook to `postInstall` that installs fonts
-  # into the correct directories
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     description = "Lora Font: well-balanced contemporary serif with roots in calligraphy";
     homepage = "https://github.com/cyrealtype/lora";
diff --git a/pkgs/by-name/os/oswald/package.nix b/pkgs/by-name/os/oswald/package.nix
index a59bc0978cb4..8544607b469b 100644
--- a/pkgs/by-name/os/oswald/package.nix
+++ b/pkgs/by-name/os/oswald/package.nix
@@ -25,11 +25,6 @@ stdenvNoCC.mkDerivation {
 
   preInstall = "rm -r legacy/";
 
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     description = "Reworking of the classic gothic typeface style";
     longDescription = ''
diff --git a/pkgs/by-name/wq/wqy_zenhei/package.nix b/pkgs/by-name/wq/wqy_zenhei/package.nix
index 32fdc285e8c5..fa194eca81d4 100644
--- a/pkgs/by-name/wq/wqy_zenhei/package.nix
+++ b/pkgs/by-name/wq/wqy_zenhei/package.nix
@@ -18,11 +18,6 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
   dontBuild = true;
 
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     description = "Chinese Unicode font with full CJK coverage";
     homepage = "http://wenq.org";
diff --git a/pkgs/by-name/xi/xits-math/package.nix b/pkgs/by-name/xi/xits-math/package.nix
index 6573b4d6c624..c4d7c15a9abb 100644
--- a/pkgs/by-name/xi/xits-math/package.nix
+++ b/pkgs/by-name/xi/xits-math/package.nix
@@ -29,13 +29,6 @@ stdenv.mkDerivation (finalAttrs: {
     rm *.otf
   '';
 
-  # installFonts adds a hook to `postInstall` that installs fonts
-  # into the correct directories
-  installPhase = ''
-    runHook preInstall
-    runHook postInstall
-  '';
-
   meta = {
     homepage = "https://github.com/alif-type/xits";
     description = "OpenType implementation of STIX fonts with math support";
