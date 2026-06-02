From: =?utf-8?q?=F0=9D=91=B7=F0=9D=92=89=F0=9D=92=8A=F0=9D=92=8D=F0=9D=92=90?= =?utf-8?q?=F0=9D=92=84=F0=9D=92=82=F0=9D=92=8D=F0=9D=92=9A=F0=9D=92=94?= =?utf-8?q?=F0=9D=92=95?= <regime_skylark.0y@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] system-syzygy: switch to makeBinaryWrapper
Date: Tue, 02 Jun 2026 18:19:37 +0000
Message-ID: <527244.patch.7c4c40fb1603@nixpkgs.nixlore.dev>
In-Reply-To: <527244@nixpkgs.nixlore.dev>
References: <527244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527244/commits/7c4c40fb1603b04cdbfb6ca9476b33bf8b97ac4e
X-GitHub-Login: philocalyst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sy/system-syzygy/package.nix | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sy/system-syzygy/package.nix b/pkgs/by-name/sy/system-syzygy/package.nix
index ad1705c8d5fc..7dd4cbb40267 100644
--- a/pkgs/by-name/sy/system-syzygy/package.nix
+++ b/pkgs/by-name/sy/system-syzygy/package.nix
@@ -4,11 +4,14 @@
   rustPlatform,
   fetchFromGitHub,
   SDL2,
-  makeWrapper,
+  makeBinaryWrapper,
   copyDesktopItems,
   makeDesktopItem,
 }:
 
+let
+  dataDirFlag = "--set SYZYGY_DATA_DIR $out/share/syzygy";
+in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "system-syzygy";
   version = "1.0.2";
@@ -29,7 +32,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
   '';
 
   nativeBuildInputs = [
-    makeWrapper
+    makeBinaryWrapper
     copyDesktopItems
   ];
   buildInputs = [ SDL2 ];
@@ -51,7 +54,6 @@ rustPlatform.buildRustPackage (finalAttrs: {
     hicolor="$out/share/icons/hicolor"
     mkdir -p $out/share/syzygy/
     cp -r ${finalAttrs.src}/data/* $out/share/syzygy/
-    wrapProgram $out/bin/syzygy --set SYZYGY_DATA_DIR $out/share/syzygy
 
     for res in 128x128 32x32 512x512; do
       install -Dm644 data/icon/$res.png \
@@ -60,6 +62,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
     install -Dm644 data/icon/512x512@2x.png \
       "$hicolor/512x512@2/apps/syzygy.png"
+  ''
+  + lib.optionalString stdenv.hostPlatform.isLinux ''
+    wrapProgram $out/bin/syzygy ${dataDirFlag}
   '';
 
   meta = {
