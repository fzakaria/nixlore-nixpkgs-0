From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] open-dyslexic: use installFonts
Date: Tue, 08 Sep 2026 20:47:38 +0000
Message-ID: <561413.patch.719b182d55d0@nixpkgs.nixlore.dev>
In-Reply-To: <561413@nixpkgs.nixlore.dev>
References: <561413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561413/commits/719b182d55d03b3c13f0984f25dec7f6bc81c977
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/open-dyslexic/package.nix | 25 ++++++++++-------------
 1 file changed, 11 insertions(+), 14 deletions(-)

diff --git a/pkgs/by-name/op/open-dyslexic/package.nix b/pkgs/by-name/op/open-dyslexic/package.nix
index bd23345f8379..0da7294be568 100644
--- a/pkgs/by-name/op/open-dyslexic/package.nix
+++ b/pkgs/by-name/op/open-dyslexic/package.nix
@@ -2,29 +2,26 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
-let
-  version = "0.91.12";
-in
-stdenvNoCC.mkDerivation {
+stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "open-dyslexic";
-  inherit version;
+  version = "0.91.12";
+
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
   src = fetchFromGitHub {
     owner = "antijingoist";
     repo = "opendyslexic";
-    rev = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-a8hh8NGt5djj9EC7ChO3SnnjuYMOryzbHWTK4gC/vIw=";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 compiled/*.otf -t $out/share/fonts/opentype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://opendyslexic.org/";
@@ -33,4 +30,4 @@ stdenvNoCC.mkDerivation {
     platforms = lib.platforms.all;
     maintainers = [ lib.maintainers.rycee ];
   };
-}
+})
