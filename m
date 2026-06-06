From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prociono: use installFonts, modernize
Date: Sat, 06 Jun 2026 21:50:33 +0000
Message-ID: <528955.patch.5c265c0e93eb@nixpkgs.nixlore.dev>
In-Reply-To: <528955@nixpkgs.nixlore.dev>
References: <528955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/528955/commits/5c265c0e93ebd00e1c6989be1b1cf001a137f6f6
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 pkgs/by-name/pr/prociono/package.nix | 20 +++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/pr/prociono/package.nix b/pkgs/by-name/pr/prociono/package.nix
index 598d479909cb..9f8986a7ebc3 100644
--- a/pkgs/by-name/pr/prociono/package.nix
+++ b/pkgs/by-name/pr/prociono/package.nix
@@ -1,13 +1,22 @@
 {
   lib,
-  fetchFromGitHub,
   stdenvNoCC,
+  fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
   pname = "prociono";
   version = "2011-05-25";
 
+  outputs = [
+    "out"
+    "webfont"
+  ];
+
+  strictDeps = true;
+  __structuredAttrs = true;
+
   src = fetchFromGitHub {
     owner = "theleagueof";
     repo = "prociono";
@@ -15,14 +24,7 @@ stdenvNoCC.mkDerivation {
     hash = "sha256-gC5E0Z0O2cnthoBEu+UOQLsr3/a/3/JPIx3WCPsXXtk=";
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
     description = "Roman serif with blackletter elements";
