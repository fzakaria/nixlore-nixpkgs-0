From: "pancaek" <20342389+pancaek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] komikazoom: use installFonts hook
Date: Mon, 02 Mar 2026 01:47:59 +0000
Message-ID: <495675.patch.f49b46953990@nixpkgs.nixlore.dev>
In-Reply-To: <495675@nixpkgs.nixlore.dev>
References: <495675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/495675/commits/f49b4695399038497ce730a3b5fb9e818a807885
X-GitHub-Login: pancaek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ko/komikazoom/package.nix | 7 ++-----
 1 file changed, 2 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/ko/komikazoom/package.nix b/pkgs/by-name/ko/komikazoom/package.nix
index 5bc73917c794..64d5767dfe36 100644
--- a/pkgs/by-name/ko/komikazoom/package.nix
+++ b/pkgs/by-name/ko/komikazoom/package.nix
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
     homepage = "https://pedroreina.net/apostrophiclab/0046-Komikazoom/komikazoom.html";
