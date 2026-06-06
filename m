From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lexend: use installFonts, modernize
Date: Sat, 06 Jun 2026 21:58:14 +0000
Message-ID: <528956.patch.9f507825e699@nixpkgs.nixlore.dev>
In-Reply-To: <528956@nixpkgs.nixlore.dev>
References: <528956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528956/commits/9f507825e699756437458519d12e4de2e594787f
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/le/lexend/package.nix | 18 ++++++------------
 1 file changed, 6 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/le/lexend/package.nix b/pkgs/by-name/le/lexend/package.nix
index b01c2662ac93..98466c17f6bb 100644
--- a/pkgs/by-name/le/lexend/package.nix
+++ b/pkgs/by-name/le/lexend/package.nix
@@ -2,30 +2,24 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "lexend";
   version = "0.pre+date=2022-09-22";
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "googlefonts";
     repo = "lexend";
     rev = "cd26b9c2538d758138c20c3d2f10362ed613854b";
-    sha256 = "ZKogntyJ/44GBZmFwbtw5Ujw5Gnvv0tVB59ciKqR4c8=";
+    hash = "sha256-ZKogntyJ/44GBZmFwbtw5Ujw5Gnvv0tVB59ciKqR4c8=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    cd fonts
-    for f in *; do
-      install -D -t $out/share/fonts/truetype/lexend/$f $f/ttf/*
-      install -D -t $out/share/fonts/variable/lexend/$f $f/variable/*
-    done
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.lexend.com";
