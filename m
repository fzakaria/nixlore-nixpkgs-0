From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/6] fira-code: use installFonts
Date: Thu, 05 Mar 2026 04:35:39 +0000
Message-ID: <496780.patch.de800ded1dac@nixpkgs.nixlore.dev>
In-Reply-To: <496780@nixpkgs.nixlore.dev>
References: <496780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496780/commits/de800ded1dac39ee845dff643368be1702c0cfcc
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fi/fira-code/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/fi/fira-code/package.nix b/pkgs/by-name/fi/fira-code/package.nix
index f1f42f07d3ff..dd072ea72bc6 100644
--- a/pkgs/by-name/fi/fira-code/package.nix
+++ b/pkgs/by-name/fi/fira-code/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
   useVariableFont ? true,
 }:
 
@@ -16,15 +17,9 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   };
 
   # only extract the variable font because everything else is a duplicate
-  installPhase = ''
-    runHook preInstall
+  preInstall = "cd ${lib.optionalString useVariableFont "variable_"}ttf";
 
-    install -Dm644 -t $out/share/fonts/truetype ${
-      if useVariableFont then "variable_ttf/*-VF.ttf" else "ttf/*.ttf"
-    }
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://github.com/tonsky/FiraCode";
