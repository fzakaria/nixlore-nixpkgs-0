From: "Xinyang Li" <lixinyang411@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] rsshub: fix __dirname not defined
Date: Wed, 19 Nov 2025 19:20:22 +0000
Message-ID: <463265.patch.a353f7dc38c6@nixpkgs.nixlore.dev>
In-Reply-To: <463265@nixpkgs.nixlore.dev>
References: <463265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/463265/commits/a353f7dc38c68d1585e6e4fa5d2151343cfccbdf
X-GitHub-Login: xinyangli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rs/rsshub/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/rs/rsshub/package.nix b/pkgs/by-name/rs/rsshub/package.nix
index e47927a02a74..1abd7333af99 100644
--- a/pkgs/by-name/rs/rsshub/package.nix
+++ b/pkgs/by-name/rs/rsshub/package.nix
@@ -48,8 +48,9 @@ stdenv.mkDerivation (finalAttrs: {
 
   installPhase = ''
     runHook preInstall
-    mkdir -p $out/bin $out/lib/rsshub
-    cp -r lib node_modules assets api package.json tsconfig.json $out/lib/rsshub
+    mkdir -p $out/bin $out/lib/rsshub/lib
+    cp -r dist node_modules $out/lib/rsshub
+    cp -r lib/assets $out/lib/rsshub/lib
     runHook postInstall
   '';
 
@@ -59,8 +60,7 @@ stdenv.mkDerivation (finalAttrs: {
       --set "NODE_ENV" "production" \
       --set "NO_LOGFILES" "true" \
       --set "TSX_TSCONFIG_PATH" "$out/lib/rsshub/tsconfig.json" \
-      --append-flags "$out/lib/rsshub/node_modules/tsx/dist/cli.mjs" \
-      --append-flags "$out/lib/rsshub/lib/index.ts"
+      --append-flags "$out/lib/rsshub/dist/index.js"
   '';
 
   meta = {
