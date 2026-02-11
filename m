From: "easrng" <me@easrng.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cdktf-cli: fix: use nodejs_20
Date: Wed, 11 Feb 2026 01:28:49 +0000
Message-ID: <489273.patch.a8175d63c3fa@nixpkgs.nixlore.dev>
In-Reply-To: <489273@nixpkgs.nixlore.dev>
References: <489273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489273/commits/a8175d63c3fa831803356a0e2e418da853e65d3a
X-GitHub-Login: easrng
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cdktf-cli is unmaintained and one of its dependencies only supports node 20 on aarch64-linux. this change should make it build successfully again.
---
 pkgs/by-name/cd/cdktf-cli/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/cd/cdktf-cli/package.nix b/pkgs/by-name/cd/cdktf-cli/package.nix
index 7d338e863da8..d02bbbde2b38 100644
--- a/pkgs/by-name/cd/cdktf-cli/package.nix
+++ b/pkgs/by-name/cd/cdktf-cli/package.nix
@@ -8,7 +8,7 @@
   fixup-yarn-lock,
   go,
   makeWrapper,
-  nodejs,
+  nodejs_20,
   nix-update-script,
   patchelf,
   removeReferencesTo,
@@ -63,10 +63,10 @@ stdenv.mkDerivation (finalAttrs: {
     fixup-yarn-lock
     go
     makeWrapper
-    nodejs
+    nodejs_20
     patchelf
     removeReferencesTo
-    yarn
+    (yarn.override { nodejs = nodejs_20; })
   ];
 
   postPatch = ''
@@ -129,7 +129,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p "$out/lib/node_modules/cdktf-cli"
     cp -rL node_modules packages/cdktf-cli/bundle packages/cdktf-cli/package.json "$out/lib/node_modules/cdktf-cli/"
 
-    makeWrapper "${lib.getExe nodejs}" "$out/bin/cdktf" \
+    makeWrapper "${lib.getExe nodejs_20}" "$out/bin/cdktf" \
       --add-flags "$out/lib/node_modules/cdktf-cli/bundle/bin/cdktf.js"
 
     runHook postInstall
