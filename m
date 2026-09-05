From: "preprocessor" <5649544+preprocessor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libre-bodoni: use installFonts
Date: Sat, 05 Sep 2026 23:20:28 +0000
Message-ID: <560352.patch.21b02f72ff52@nixpkgs.nixlore.dev>
In-Reply-To: <560352@nixpkgs.nixlore.dev>
References: <560352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/560352/commits/21b02f72ff52be7285a1bd379ac4f190770b8ffd
X-GitHub-Login: preprocessor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-bodoni/package.nix | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libre-bodoni/package.nix b/pkgs/by-name/li/libre-bodoni/package.nix
index dfe7cc5c3491..8ddc5f43726b 100644
--- a/pkgs/by-name/li/libre-bodoni/package.nix
+++ b/pkgs/by-name/li/libre-bodoni/package.nix
@@ -1,6 +1,7 @@
 {
   lib,
   stdenvNoCC,
+  installFonts,
   fetchFromGitHub,
 }:
 
@@ -15,11 +16,14 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-yfqVeT/JiAT+fsqkXUxqlz4sEEFwEJUdvFTAzuqejtk=";
   };
 
+  nativeBuildInputs = [ installFonts ];
+
+  preInstall = ''cd "$src/fonts/v2000 - initial glyphs migration/"'';
+
   installPhase = ''
     runHook preInstall
 
-    install -m444 -Dt $out/share/fonts/opentype */v2000\ -\ initial\ glyphs\ migration/OTF/*.otf
-    install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt
+    install -m444 -Dt $out/share/doc/${pname}-${version} $src/README.md $src/FONTLOG.txt
 
     runHook postInstall
   '';
