From: "Sigmanificient" <edhyjox@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] alkalami: use installFonts
Date: Thu, 21 May 2026 22:51:39 +0000
Message-ID: <522826.patch.76a21af26670@nixpkgs.nixlore.dev>
In-Reply-To: <522826@nixpkgs.nixlore.dev>
References: <522826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/522826/commits/76a21af26670ec8d82c0bef471e8d3642ee2812b
X-GitHub-Login: Sigmanificient
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/al/alkalami/package.nix | 15 +++++++++------
 1 file changed, 9 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/al/alkalami/package.nix b/pkgs/by-name/al/alkalami/package.nix
index 723094569184..06a3e6dab994 100644
--- a/pkgs/by-name/al/alkalami/package.nix
+++ b/pkgs/by-name/al/alkalami/package.nix
@@ -2,6 +2,7 @@
   lib,
   stdenvNoCC,
   fetchzip,
+  installFonts,
 }:
 
 stdenvNoCC.mkDerivation rec {
@@ -13,14 +14,16 @@ stdenvNoCC.mkDerivation rec {
     hash = "sha256-ra664VbUKc8XpULCWhLMVnc1mW4pqZvbvwuBvRQRhcY=";
   };
 
-  installPhase = ''
-    runHook preInstall
+  outputs = [
+    "out"
+    "webfont"
+  ];
 
-    mkdir -p $out/share/{doc/${pname},fonts/truetype}
-    mv *.ttf $out/share/fonts/truetype/
-    mv *.txt documentation $out/share/doc/${pname}/
+  nativeBuildInputs = [ installFonts ];
 
-    runHook postInstall
+  postInstall = ''
+    mkdir -p $out/share/doc/alkalami
+    mv *.txt documentation $out/share/doc/alkalami
   '';
 
   meta = {
