From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] komikandy: use installFonts hook
Date: Mon, 02 Mar 2026 01:47:56 +0000
Message-ID: <495675.patch.ccc911be8340@nixpkgs.nixlore.dev>
In-Reply-To: <495675@nixpkgs.nixlore.dev>
References: <495675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495675/commits/ccc911be834079ed7c3cc203469c5dfb77480a00
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikandy/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ko/komikandy/package.nix b/pkgs/by-name/ko/komikandy/package.nix
index fa3ee8d69c34..65891d45df6e 100644
--- a/pkgs/by-name/ko/komikandy/package.nix
+++ b/pkgs/by-name/ko/komikandy/package.nix
@@ -2,6 +2,7 @@
   stdenvNoCC,
   lib,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation {
@@ -14,11 +15,7 @@ stdenvNoCC.mkDerivation {
     stripRoot = false;
   };
 
-  installPhase = ''
-    runHook preInstall
-    install -Dm444 *.ttf -t $out/share/fonts/ttf
-    runHook postInstall
-  '';
+  nativeBuildInputs = [ installFonts ];
 
   meta = {
     homepage = "https://pedroreina.net/apostrophiclab/0122-Komikandy/komikandy.html";
