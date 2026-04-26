From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libre-baskerville: use installFonts
Date: Sun, 26 Apr 2026 04:31:16 +0000
Message-ID: <513584.patch.2da528753ce2@nixpkgs.nixlore.dev>
In-Reply-To: <513584@nixpkgs.nixlore.dev>
References: <513584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513584/commits/2da528753ce28680de7d9b16ac46b1730154b2e1
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libre-baskerville/package.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/li/libre-baskerville/package.nix b/pkgs/by-name/li/libre-baskerville/package.nix
index c4ac0287c394..cbb81e4722ad 100644
--- a/pkgs/by-name/li/libre-baskerville/package.nix
+++ b/pkgs/by-name/li/libre-baskerville/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -15,13 +16,10 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-1EXi1hxFpc7pFsLbEj1xs9LqjeIf3XBol/8HdKNROUU=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  nativeBuildInputs = [ installFonts ];
 
-    install -m444 -Dt $out/share/fonts/truetype *.ttf
+  postInstall = ''
     install -m444 -Dt $out/share/doc/${pname}-${version} README.md FONTLOG.txt
-
-    runHook postInstall
   '';
 
   meta = {
