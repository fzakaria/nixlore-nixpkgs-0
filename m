From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] source-sans: use installFonts
Date: Fri, 05 Jun 2026 09:40:47 +0000
Message-ID: <528317.patch.54f9f79ae691@nixpkgs.nixlore.dev>
In-Reply-To: <528317@nixpkgs.nixlore.dev>
References: <528317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528317/commits/54f9f79ae6911e35fa473e7780667f62cedac868
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Link: https://github.com/NixOS/nixpkgs/issues/495640

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/so/source-sans/package.nix | 19 ++++++++++---------
 1 file changed, 10 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/so/source-sans/package.nix b/pkgs/by-name/so/source-sans/package.nix
index 22e3539ff6a2..c56fb7928490 100644
--- a/pkgs/by-name/so/source-sans/package.nix
+++ b/pkgs/by-name/so/source-sans/package.nix
@@ -2,26 +2,27 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
   pname = "source-sans";
   version = "3.052";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchzip {
     url = "https://github.com/adobe-fonts/source-sans/archive/${version}R.zip";
     hash = "sha256-yzbYy/ZS1GGlgJW+ARVWF4tjFqmMq7x+YqSQnojtQBs=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm444 OTF/*.otf -t $out/share/fonts/opentype
-    install -Dm444 TTF/*.ttf -t $out/share/fonts/truetype
-    install -Dm444 VF/*.otf -t $out/share/fonts/variable
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://adobe-fonts.github.io/source-sans/";
