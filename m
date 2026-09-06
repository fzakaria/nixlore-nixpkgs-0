From: "onelocked" <180497738+onelocked@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] andika: use installFonts
Date: Sun, 06 Sep 2026 22:03:14 +0000
Message-ID: <560702.patch.8d49fd649988@nixpkgs.nixlore.dev>
In-Reply-To: <560702@nixpkgs.nixlore.dev>
References: <560702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560702/commits/8d49fd649988d4b1f5eec3cf6a8fab972df15178
X-GitHub-Login: onelocked
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/andika/package.nix | 9 ++++++++-
 1 file changed, 8 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/andika/package.nix b/pkgs/by-name/an/andika/package.nix
index b71bafa3408d..4abb65f8ac45 100644
--- a/pkgs/by-name/an/andika/package.nix
+++ b/pkgs/by-name/an/andika/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation (finalAttrs: {
@@ -13,10 +14,16 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     hash = "sha256-46kbzFxNEpSuqyUwpScnxxgZi1dJlwK+AUkdULcinok=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
   installPhase = ''
     runHook preInstall
 
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
     install -Dm644 OFL.txt OFL-FAQ.txt README.txt FONTLOG.txt -t $out/share/doc/andika-${finalAttrs.version}
 
     runHook postInstall
