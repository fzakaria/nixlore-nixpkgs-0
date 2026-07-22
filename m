From: =?utf-8?q?=E5=A4=9C=E5=9D=82=E9=9B=85?= <23130178+ShadowRZ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] rounded-mgenplus: use mirror URL, modernize
Date: Wed, 22 Jul 2026 02:29:04 +0000
Message-ID: <544411.patch.735d3749655a@nixpkgs.nixlore.dev>
In-Reply-To: <544411@nixpkgs.nixlore.dev>
References: <544411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544411/commits/735d3749655a071f6c2fede0f421062eae0b76b9
X-GitHub-Login: ShadowRZ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ro/rounded-mgenplus/package.nix | 21 ++++++++++----------
 1 file changed, 10 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ro/rounded-mgenplus/package.nix b/pkgs/by-name/ro/rounded-mgenplus/package.nix
index 0d3d6f55119f..d8e909f61bf2 100644
--- a/pkgs/by-name/ro/rounded-mgenplus/package.nix
+++ b/pkgs/by-name/ro/rounded-mgenplus/package.nix
@@ -2,29 +2,28 @@
   lib,
   stdenvNoCC,
   fetchurl,
+  installFonts,
   p7zip,
 }:
 
-stdenvNoCC.mkDerivation rec {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "rounded-mgenplus";
   version = "20150602";
 
   src = fetchurl {
-    url = "https://osdn.jp/downloads/users/8/8598/${pname}-${version}.7z";
+    url = "mirror://osdn/users/8/8598/${finalAttrs.pname}-${finalAttrs.version}.7z";
     hash = "sha256-7OpnZJc9k5NiOPHAbtJGMQvsMg9j81DCvbfo0f7uJcw=";
   };
 
   sourceRoot = ".";
 
-  nativeBuildInputs = [ p7zip ];
+  __srtucturedAttrs = true;
+  strictDeps = true;
 
-  installPhase = ''
-    runHook preInstall
-
-    install -m 444 -D -t $out/share/fonts/${pname} ${pname}-*.ttf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [
+    installFonts
+    p7zip
+  ];
 
   meta = {
     description = "Japanese font based on Rounded M+ and Noto Sans Japanese";
@@ -33,4 +32,4 @@ stdenvNoCC.mkDerivation rec {
     platforms = lib.platforms.all;
     maintainers = with lib.maintainers; [ mnacamura ];
   };
-}
+})
