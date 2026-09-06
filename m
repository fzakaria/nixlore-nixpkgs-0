From: "George Sandeep" <illustrio7077@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cascadia-code: use installFonts, add webfont output
Date: Sun, 06 Sep 2026 08:26:15 +0000
Message-ID: <560463.patch.404290c92a9d@nixpkgs.nixlore.dev>
In-Reply-To: <560463@nixpkgs.nixlore.dev>
References: <560463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560463/commits/404290c92a9d6d54d0badb7634239f539632cff7
X-GitHub-Login: caveman210
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- Migrate package to the installFonts setup hook
- Preserve useVariableFont toggle using rootDir and excludeFonts
- Expose .woff2 files via a dedicated webfont output
- Fixed errors issued by treefmt (lint CI tests)

Assisted-by: Gemini (Gemini 2.5 Flash)
---
 pkgs/by-name/ca/cascadia-code/package.nix | 24 ++++++++---------------
 1 file changed, 8 insertions(+), 16 deletions(-)

diff --git a/pkgs/by-name/ca/cascadia-code/package.nix b/pkgs/by-name/ca/cascadia-code/package.nix
index d90c981f65d5..761c104e6e3c 100644
--- a/pkgs/by-name/ca/cascadia-code/package.nix
+++ b/pkgs/by-name/ca/cascadia-code/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
   useVariableFont ? false,
 }:
 
@@ -15,23 +16,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-bCQzGCvjSQ1TXFVC3w9VPXNtjM4h7lRvljVjX/w1TJ4=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    ${
-      if useVariableFont then
-        ''
-          install -Dm644 ttf/*.ttf -t $out/share/fonts/truetype
-        ''
-      else
-        ''
-          install -Dm644 otf/static/*.otf -t $out/share/fonts/opentype
-          install -Dm644 ttf/static/*.ttf -t $out/share/fonts/truetype
-        ''
-    }
-
-    runHook postInstall
-  '';
+  outputs = [
+    "out"
+    "webfont"
+  ];
+  rootDir = if useVariableFont then "ttf" else ".";
+  excludeFonts = if useVariableFont then [ "static/*" ] else [ "ttf/*.ttf" ];
 
   meta = {
     description = "Monospaced font that includes programming ligatures and is designed to enhance the modern look and feel of the Windows Terminal";
