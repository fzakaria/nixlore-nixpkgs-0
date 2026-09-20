From: "Eric Rodrigues Pires" <eric@eric.dev.br>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] bleur: fix src and homepage
Date: Sun, 20 Sep 2026 23:19:03 +0000
Message-ID: <565372.patch.dc1ab7619e27@nixpkgs.nixlore.dev>
In-Reply-To: <565372@nixpkgs.nixlore.dev>
References: <565372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565372/commits/dc1ab7619e27d02d15b7216d675180686886fd4e
X-GitHub-Login: EpicEric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bl/bleur/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/bl/bleur/package.nix b/pkgs/by-name/bl/bleur/package.nix
index 17d5345493a0..0192b7765e7a 100644
--- a/pkgs/by-name/bl/bleur/package.nix
+++ b/pkgs/by-name/bl/bleur/package.nix
@@ -3,16 +3,17 @@
   pkg-config,
   openssl,
   rustPlatform,
-  fetchgit,
+  fetchFromCodeberg,
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "bleur";
   version = "0.0.7";
   __structuredAttrs = true;
 
-  src = fetchgit {
-    url = "https://git.oss.uzinfocom.uz/bleur/bleur.git";
-    rev = "v${finalAttrs.version}";
+  src = fetchFromCodeberg {
+    owner = "bleur";
+    repo = "bleur";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-bFpOvnC2MILr3b+KdVOAvDGmEZM8LDlwGd04csk2l18=";
   };
 
@@ -26,7 +27,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     description = "Template manager & buddy for bleur templates by Orzklv";
     platforms = with lib.platforms; linux ++ darwin;
     mainProgram = "bleur";
-    homepage = "https://bleur.uz/";
+    homepage = "https://codeberg.org/bleur/bleur";
     license = with lib.licenses; [
       mit
       asl20
