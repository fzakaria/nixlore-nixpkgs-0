From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] commit-mono: use installFonts hook
Date: Mon, 23 Mar 2026 18:51:46 +0000
Message-ID: <502765.patch.e823b289fb80@nixpkgs.nixlore.dev>
In-Reply-To: <502765@nixpkgs.nixlore.dev>
References: <502765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/502765/commits/e823b289fb8098b4bed9b703e28e714858fb7bac
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/commit-mono/package.nix | 8 ++------
 1 file changed, 2 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/co/commit-mono/package.nix b/pkgs/by-name/co/commit-mono/package.nix
index 46b957fdc797..c9855a095e4c 100644
--- a/pkgs/by-name/co/commit-mono/package.nix
+++ b/pkgs/by-name/co/commit-mono/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "commit-mono";
@@ -19,12 +20,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   dontFixup = true;
   doCheck = false;
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm644 CommitMono-${finalAttrs.version}/*.otf -t $out/share/fonts/opentype
-    install -Dm644 CommitMono-${finalAttrs.version}/ttfautohint/*.ttf -t $out/share/fonts/truetype
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     description = "Anonymous and neutral programming typeface focused on creating a better reading experience";
