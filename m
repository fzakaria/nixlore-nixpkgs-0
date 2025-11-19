From: =?utf-8?q?Dyego_Aur=C3=A9lio?= <dyegoaurelio@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] veloren: simplify assets path search
Date: Wed, 19 Nov 2025 15:12:34 +0000
Message-ID: <463209.patch.23cd38166f9f@nixpkgs.nixlore.dev>
In-Reply-To: <463209@nixpkgs.nixlore.dev>
References: <463209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463209/commits/23cd38166f9fb8dcebd3e380d4a18dd3df030dc9
X-GitHub-Login: dyegoaurelio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

using the same approach as the upstream flake ( https://github.com/veloren/veloren/blob/b0e42084b5c5ef2d64ea19cea701a3046a5df28f/flake.nix#L116 )
---
 pkgs/by-name/ve/veloren/fix-assets-path.patch | 20 -------------------
 pkgs/by-name/ve/veloren/package.nix           | 13 ++++++------
 2 files changed, 7 insertions(+), 26 deletions(-)
 delete mode 100644 pkgs/by-name/ve/veloren/fix-assets-path.patch

diff --git a/pkgs/by-name/ve/veloren/fix-assets-path.patch b/pkgs/by-name/ve/veloren/fix-assets-path.patch
deleted file mode 100644
index 7dfdcdc2eced..000000000000
--- a/pkgs/by-name/ve/veloren/fix-assets-path.patch
+++ /dev/null
@@ -1,20 +0,0 @@
-commit 0a258effd3492d7e4c11b4d175538c619699fbd6
-Author: rnhmjoj <rnhmjoj@inventati.org>
-Date:   Wed Oct 1 09:43:45 2025 +0200
-
-    Fix assets path on NixOS
-
-diff --git a/common/assets/src/lib.rs b/common/assets/src/lib.rs
-index 13102e8..898b23b 100644
---- a/common/assets/src/lib.rs
-+++ b/common/assets/src/lib.rs
-@@ -381,6 +381,9 @@ lazy_static! {
-             }
-         }
- 
-+        // 5. NixOS path
-+        paths.push("@out@/share/veloren/".into());
-+
-         tracing::trace!("Possible asset locations paths={:?}", paths);
- 
-         for mut path in paths.clone() {
diff --git a/pkgs/by-name/ve/veloren/package.nix b/pkgs/by-name/ve/veloren/package.nix
index 7baf603a915e..16bc246772a1 100644
--- a/pkgs/by-name/ve/veloren/package.nix
+++ b/pkgs/by-name/ve/veloren/package.nix
@@ -17,6 +17,7 @@
   wayland,
   stdenv,
   mold,
+  makeWrapper,
 }:
 
 let
@@ -38,10 +39,6 @@ rustPlatform.buildRustPackage {
   pname = "veloren";
   inherit version src;
 
-  cargoPatches = [
-    ./fix-assets-path.patch
-  ];
-
   cargoHash = "sha256-2gx7LqYe55pcGkmdn5OQgG3G9iSNjdn1t2Du4OOKoGE=";
 
   postPatch = ''
@@ -55,14 +52,13 @@ rustPlatform.buildRustPackage {
     # Use env var for null sound path
     sed -i 's:"../../../assets/voxygen/audio/null.ogg":env!("VOXYGEN_NULL_SOUND_PATH"):' \
       voxygen/src/audio/soundcache.rs
-    # Fix assets path
-    substituteAllInPlace common/assets/src/lib.rs
   '';
 
   nativeBuildInputs = [
     autoPatchelfHook
     pkg-config
     mold
+    makeWrapper
   ];
 
   buildInputs = [
@@ -122,6 +118,11 @@ rustPlatform.buildRustPackage {
     install -Dm644 assets/voxygen/net.veloren.veloren.metainfo.xml -t "$out/share/metainfo"
     # Assets directory
     mkdir -p "$out/share/veloren"; cp -ar assets "$out/share/veloren/"
+    # Wrap binaries to set assets path
+    for bin in $out/bin/*; do
+      wrapProgram "$bin" \
+        --set VELOREN_ASSETS "$out/share/veloren/assets"
+    done
   '';
 
   meta = {
