From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/56] fluxer-api: fix wrapper creation
Date: Wed, 14 Oct 2026 17:10:43 +0000
Message-ID: <574069.patch.6c84b2accbd8@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/6c84b2accbd8b38f5ebc3758fcb72092d0656dd3
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/api.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
index 59f4b2d0bbeb..c331756226bb 100644
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -63,11 +63,15 @@ stdenv.mkDerivation (finalAttrs: {
       --prod \
       $out/lib
 
-    mkdir -p $out/lib/public
-    cp -r fluxer_api/dist/* $out/lib/public/
+    mkdir -p $out/lib/fluxer-api
+    cp -r fluxer_api/dist/* $out/lib/fluxer-api/
 
     makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api \
-      --add-flags "$out/lib/dist/AppEntrypoint.js" \
+      --add-flags "$out/lib/fluxer-api/AppEntrypoint.js" \
+      --set "NODE_PATH" $out/lib/node_modules
+
+    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api-worker \
+      --add-flags "$out/lib/fluxer-api/WorkerEntrypoint.js" \
       --set "NODE_PATH" $out/lib/node_modules
 
     runHook postInstall
