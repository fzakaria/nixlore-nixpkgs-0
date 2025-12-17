From: "mrtnvgr" <martynovegorOF@yandex.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] dragonfly-reverb: disable vst2 target by default
Date: Wed, 17 Dec 2025 16:25:53 +0000
Message-ID: <471715.patch.a00b7254e5ec@nixpkgs.nixlore.dev>
In-Reply-To: <471715@nixpkgs.nixlore.dev>
References: <471715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/471715/commits/a00b7254e5ecbb11cb94b7d4b26794c27e3c21f6
X-GitHub-Login: mrtnvgr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nixpkgs does not have a license to distribute VST2 plugins :(
---
 pkgs/by-name/dr/dragonfly-reverb/package.nix | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/pkgs/by-name/dr/dragonfly-reverb/package.nix b/pkgs/by-name/dr/dragonfly-reverb/package.nix
index 75c001408e26..56b0cbd43762 100644
--- a/pkgs/by-name/dr/dragonfly-reverb/package.nix
+++ b/pkgs/by-name/dr/dragonfly-reverb/package.nix
@@ -9,9 +9,9 @@
 
   buildStandalone ? true,
   buildVST3 ? true,
-  buildVST2 ? true,
   buildLV2 ? true,
   buildCLAP ? true,
+  buildVST2 ? false, # can't distribute
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -31,9 +31,9 @@ stdenv.mkDerivation (finalAttrs: {
       targets = lib.concatStringsSep " " [
         (lib.optionalString buildStandalone "jack")
         (lib.optionalString buildVST3 "vst3")
-        (lib.optionalString buildVST2 "vst2")
         (lib.optionalString buildLV2 "lv2_sep")
         (lib.optionalString buildCLAP "clap")
+        (lib.optionalString buildVST2 "vst2")
       ];
     in
     ''
@@ -75,10 +75,6 @@ stdenv.mkDerivation (finalAttrs: {
           cp -r $bin.vst3 $out/lib/vst3
         ''}
 
-        ${lib.optionalString buildVST2 ''
-          install -Dm755 $bin-vst.so -t $out/lib/vst
-        ''}
-
         ${lib.optionalString buildLV2 ''
           cp -r $bin.lv2 $out/lib/lv2
         ''}
@@ -86,6 +82,10 @@ stdenv.mkDerivation (finalAttrs: {
         ${lib.optionalString buildCLAP ''
           cp -r $bin.clap $out/lib/clap
         ''}
+
+        ${lib.optionalString buildVST2 ''
+          install -Dm755 $bin-vst.so -t $out/lib/vst
+        ''}
       done
     popd
 
