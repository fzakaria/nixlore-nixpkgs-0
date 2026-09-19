From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sarabun-font: use installFonts, fix homepage
Date: Sat, 19 Sep 2026 12:45:06 +0000
Message-ID: <564908.patch.43444d390211@nixpkgs.nixlore.dev>
In-Reply-To: <564908@nixpkgs.nixlore.dev>
References: <564908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564908/commits/43444d390211412e9a77982a2322904cf126fb97
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sa/sarabun-font/package.nix | 12 +++++++++---
 1 file changed, 9 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sa/sarabun-font/package.nix b/pkgs/by-name/sa/sarabun-font/package.nix
index 34089c8f5cad..b50f5dc1d60b 100644
--- a/pkgs/by-name/sa/sarabun-font/package.nix
+++ b/pkgs/by-name/sa/sarabun-font/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -15,21 +16,26 @@ stdenvNoCC.mkDerivation {
     sha256 = "jcSQ72WK0GucZPgG7IQKrKzCOEbGgbQVl21RIKSF6A0=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
   outputs = [
     "out"
     "doc"
   ];
 
+  dontInstallWebfonts = true;
+
   installPhase = ''
     runHook preInstall
-    mkdir -p $doc/sarabun $out/share/fonts/truetype
+
+    mkdir -p $doc/sarabun
     cp -r $src/OFL.txt $src/docs/* $doc/sarabun
-    cp $src/fonts/*.ttf $out/share/fonts/truetype
+
     runHook postInstall
   '';
 
   meta = {
-    homepage = "https://cadsondemak.github.io/sarabun/";
+    homepage = "https://cadsondemak.github.io/Sarabun/";
     description = "Slightly-condensed looped Thai and sans serif Latin typeface for communications";
     longDescription = ''
       The most popular typeface from the 13 fonts from SIPA Thailand’s National
