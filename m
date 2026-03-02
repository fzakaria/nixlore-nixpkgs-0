From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/8] paratype-pt-{sans,serif,mono}: use installFonts hook
Date: Mon, 02 Mar 2026 01:47:53 +0000
Message-ID: <495675.patch.1675da7003ba@nixpkgs.nixlore.dev>
In-Reply-To: <495675@nixpkgs.nixlore.dev>
References: <495675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495675/commits/1675da7003baff3dd107d166a13b47a23a9161c6
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pa/paratype-pt-mono/package.nix  | 9 ++-------
 pkgs/by-name/pa/paratype-pt-sans/package.nix  | 9 ++-------
 pkgs/by-name/pa/paratype-pt-serif/package.nix | 9 ++-------
 3 files changed, 6 insertions(+), 21 deletions(-)

diff --git a/pkgs/by-name/pa/paratype-pt-mono/package.nix b/pkgs/by-name/pa/paratype-pt-mono/package.nix
index a0573a129183..9ac174af376b 100644
--- a/pkgs/by-name/pa/paratype-pt-mono/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-mono/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -16,13 +17,7 @@ stdenvNoCC.mkDerivation {
     rootDir = "ofl/ptmono";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.paratype.ru/catalog/font/pt/pt-mono";
diff --git a/pkgs/by-name/pa/paratype-pt-sans/package.nix b/pkgs/by-name/pa/paratype-pt-sans/package.nix
index 000ac93e602b..f9743d5a107e 100644
--- a/pkgs/by-name/pa/paratype-pt-sans/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-sans/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -16,13 +17,7 @@ stdenvNoCC.mkDerivation {
     rootDir = "ofl/ptsans";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.paratype.ru/catalog/font/pt/pt-sans";
diff --git a/pkgs/by-name/pa/paratype-pt-serif/package.nix b/pkgs/by-name/pa/paratype-pt-serif/package.nix
index f84c4f0df42b..122d4cb21b57 100644
--- a/pkgs/by-name/pa/paratype-pt-serif/package.nix
+++ b/pkgs/by-name/pa/paratype-pt-serif/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchFromGitHub,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -16,13 +17,7 @@ stdenvNoCC.mkDerivation {
     rootDir = "ofl/ptserif";
   };
 
-  installPhase = ''
-    runHook preInstall
-
-    install -Dm644 *.ttf -t $out/share/fonts/truetype
-
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://www.paratype.ru/catalog/font/pt/pt-serif";
