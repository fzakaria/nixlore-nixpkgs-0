From: "Stefan Haan" <stefan@kikeriki.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fluux-messenger: 0.18.2 -> 0.18.3
Date: Tue, 17 Nov 2026 08:58:46 +0000
Message-ID: <589408.patch.64a594578e12@nixpkgs.nixlore.dev>
In-Reply-To: <589408@nixpkgs.nixlore.dev>
References: <589408@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589408/commits/64a594578e120c23fbcd0774c694139f8093f685
X-GitHub-Login: haansn08
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Adam C. Stephens <adam@valkor.net>
---
 pkgs/by-name/fl/fluux-messenger/package.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/fl/fluux-messenger/package.nix b/pkgs/by-name/fl/fluux-messenger/package.nix
index 2837668caed0..bbb2d1e3fbd3 100644
--- a/pkgs/by-name/fl/fluux-messenger/package.nix
+++ b/pkgs/by-name/fl/fluux-messenger/package.nix
@@ -21,7 +21,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fluux-messenger";
-  version = "0.18.2";
+  version = "0.18.3";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
@@ -29,13 +29,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "processone";
     repo = "fluux-messenger";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-AFtf5GIrecR/MKDMq6Mh858TJXow9pNDgqnlQriI1T8=";
+    hash = "sha256-+CkcqoZ6COI0OFsuWtbOpSUeC76ct76UgK0umffyCG0=";
   };
 
   npmDeps = fetchNpmDeps {
     name = "${finalAttrs.pname}-${finalAttrs.version}-npm-deps";
     inherit (finalAttrs) src;
-    hash = "sha256-OFJqWMLYPQfkp3pcENkJCwVEM8cv1uZgODOuNB3eFdc=";
+    hash = "sha256-Vzc4EnJFtqh+fDLh4DHtXbt7syIViUHOLnTeIZKOIgs=";
   };
 
   cargoRoot = "apps/fluux/src-tauri";
@@ -49,13 +49,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
   ''
   + lib.optionalString stdenv.hostPlatform.isDarwin ''
     substituteInPlace ${finalAttrs.cargoRoot}/tauri.macos.conf.json \
-      --replace-fail 'node scripts/tauri-macos-share.mjs' 'node apps/fluux/scripts/tauri-macos-share.mjs'
+      --replace-fail 'node scripts/tauri-macos-share.mjs' 'node apps/fluux/scripts/tauri-macos-share.mjs' \
+      --replace-fail 'node scripts/tauri-macos-widgets.mjs' 'node apps/fluux/scripts/tauri-macos-widgets.mjs'
     substituteInPlace apps/fluux/scripts/tauri-macos-share.mjs \
       --replace-fail "run('/usr/bin/xcrun', ['swiftc'," "run('swiftc', [" \
       --replace-fail "run('/usr/bin/xcrun', ['lipo'," "run('lipo', ["
   '';
 
-  cargoHash = "sha256-7xLyxDMHfU3yBENE+lDTS9TMu3YeXE6B/+TKBYqGeLA=";
+  cargoHash = "sha256-bkNAKJ6a0gMP+Ds02SqnNzG8RHAtzFnoxEcmoFsI6AY=";
 
   nativeBuildInputs = [
     cargo-tauri.hook
