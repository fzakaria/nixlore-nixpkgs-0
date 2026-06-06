From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chunk: use installFonts
Date: Sat, 06 Jun 2026 22:07:04 +0000
Message-ID: <528959.patch.050676452031@nixpkgs.nixlore.dev>
In-Reply-To: <528959@nixpkgs.nixlore.dev>
References: <528959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528959/commits/050676452031fc5c99a9fcf680194fd436776ceb
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/ch/chunk/package.nix | 18 ++++++++++--------
 1 file changed, 10 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/ch/chunk/package.nix b/pkgs/by-name/ch/chunk/package.nix
index 829593338f23..3036a9213167 100644
--- a/pkgs/by-name/ch/chunk/package.nix
+++ b/pkgs/by-name/ch/chunk/package.nix
@@ -2,12 +2,21 @@
   lib,
   fetchFromGitHub,
   stdenvNoCC,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "chunk";
   version = "2021-03-03";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  __structuredAttrs = true;
+  strictDeps = true;
+
   src = fetchFromGitHub {
     owner = "theleagueof";
     repo = "chunk";
@@ -15,14 +24,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-NMkRvrUgy9yzOT3a1rN6Ch/p8Cr902CwL4G0w7jVm1E=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -D -m444 -t $out/share/fonts/truetype $src/*.ttf
-    install -D -m444 -t $out/share/fonts/opentype $src/*.otf
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Ultra-bold, ultra-awesome slab serif typeface";
