From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] android-translation-layer: add bintools to PATH
Date: Mon, 01 Sep 2025 11:23:15 +0000
Message-ID: <439150.patch.5248b1367bf6@nixpkgs.nixlore.dev>
In-Reply-To: <439150@nixpkgs.nixlore.dev>
References: <439150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/439150/commits/5248b1367bf6b08651dc75c7e375bc2fe5592ebb
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/android-translation-layer/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/an/android-translation-layer/package.nix b/pkgs/by-name/an/android-translation-layer/package.nix
index 0116658b90d2..81be75c2c607 100644
--- a/pkgs/by-name/an/android-translation-layer/package.nix
+++ b/pkgs/by-name/an/android-translation-layer/package.nix
@@ -25,6 +25,7 @@
   makeWrapper,
   replaceVars,
   nixosTests,
+  bintools,
 }:
 
 stdenv.mkDerivation {
@@ -86,7 +87,8 @@ stdenv.mkDerivation {
 
   postFixup = ''
     wrapProgram $out/bin/android-translation-layer \
-      --prefix LD_LIBRARY_PATH : ${art-standalone}/lib/art
+      --prefix LD_LIBRARY_PATH : ${art-standalone}/lib/art \
+      --prefix PATH : ${lib.makeBinPath [ bintools ]}
   '';
 
   passthru.tests = {
