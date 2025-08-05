From: "Stephen Huan" <stephen.huan@cgdct.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kanji-stroke-order-font: 4.004 -> 4.005
Date: Tue, 05 Aug 2025 14:53:22 +0000
Message-ID: <431191.patch.adf7675c8a65@nixpkgs.nixlore.dev>
In-Reply-To: <431191@nixpkgs.nixlore.dev>
References: <431191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431191/commits/adf7675c8a6572b42d729ef6e9fb82cb808b7135
X-GitHub-Login: stephen-huan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ka/kanji-stroke-order-font/package.nix     | 18 ++++++++----------
 1 file changed, 8 insertions(+), 10 deletions(-)

diff --git a/pkgs/by-name/ka/kanji-stroke-order-font/package.nix b/pkgs/by-name/ka/kanji-stroke-order-font/package.nix
index 8c731353c2b0..842fc3ebb944 100644
--- a/pkgs/by-name/ka/kanji-stroke-order-font/package.nix
+++ b/pkgs/by-name/ka/kanji-stroke-order-font/package.nix
@@ -6,17 +6,15 @@
 
 let
   font = "kanji-stroke-order";
-  version = "4.004";
 in
 stdenv.mkDerivation {
   pname = "${font}-font";
-  inherit version;
+  version = "4.005";
 
   src = fetchzip {
     # https://github.com/NixOS/nixpkgs/issues/60157
-    url = "https://drive.google.com/uc?export=download&id=1snpD-IQmT6fGGQjEePHdDzE2aiwuKrz4#${font}.zip";
-    hash = "sha256-wQpurDS6APnpNMbMHofwW/UKeBF8FXeiCVx4wAOeRoE=";
-    stripRoot = false;
+    url = "https://drive.google.com/uc?export=download&id=1DKZEYA3PJ8ulLnjYDP5bxzJ3SWi59ghr#${font}.zip";
+    hash = "sha256-6mw72eoRIGzG2IoVnPo1G0i2Z2Ot8Q/WjaJ8tNDQbMk=";
   };
 
   installPhase = ''
@@ -29,15 +27,15 @@ stdenv.mkDerivation {
     runHook postInstall
   '';
 
-  meta = with lib; {
+  meta = {
     description = "Font containing stroke order diagrams for over 6500 kanji, 180 kana and other characters";
-    homepage = "https://www.nihilist.org.uk/";
+    homepage = "https://www.kanji.uk/";
 
-    license = [ licenses.bsd3 ];
-    maintainers = with maintainers; [
+    license = [ lib.licenses.bsd3 ];
+    maintainers = with lib.maintainers; [
       ptrhlm
       stephen-huan
     ];
-    platforms = platforms.all;
+    platforms = lib.platforms.all;
   };
 }
