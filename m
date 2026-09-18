From: =?utf-8?q?Gutyina_Gerg=C5=91?= <gutyina.gergo.2@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vue-language-server: nodejs -> nodejs-slim
Date: Fri, 18 Sep 2026 18:34:55 +0000
Message-ID: <564682.patch.04845602bab2@nixpkgs.nixlore.dev>
In-Reply-To: <564682@nixpkgs.nixlore.dev>
References: <564682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564682/commits/04845602bab265418b8d6107b8b05cfb5a43ca7e
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vu/vue-language-server/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/vu/vue-language-server/package.nix b/pkgs/by-name/vu/vue-language-server/package.nix
index 7206916877fe..8bfb8002222e 100644
--- a/pkgs/by-name/vu/vue-language-server/package.nix
+++ b/pkgs/by-name/vu/vue-language-server/package.nix
@@ -5,7 +5,7 @@
   fetchPnpmDeps,
   pnpmConfigHook,
   pnpm_11,
-  nodejs,
+  nodejs-slim,
   nix-update-script,
   makeBinaryWrapper,
 }:
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
   };
 
   nativeBuildInputs = [
-    nodejs
+    nodejs-slim
     pnpmConfigHook
     pnpm
     makeBinaryWrapper
@@ -69,7 +69,7 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/{bin,lib/language-tools}
     cp -r {node_modules,packages,extensions} $out/lib/language-tools/
 
-    makeWrapper ${lib.getExe nodejs} $out/bin/vue-language-server \
+    makeWrapper ${lib.getExe nodejs-slim} $out/bin/vue-language-server \
       --inherit-argv0 \
       --add-flags $out/lib/language-tools/packages/language-server/bin/vue-language-server.js
 
