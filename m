From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/56] fluxer-api: do not makeWrapper, write a script directly instead
Date: Wed, 14 Oct 2026 17:10:57 +0000
Message-ID: <574069.patch.84f6e4e4f3a9@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/84f6e4e4f3a994d6aedb40fa407a625e1f271051
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/web-apps/fluxer/api.nix | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/pkgs/servers/web-apps/fluxer/api.nix b/pkgs/servers/web-apps/fluxer/api.nix
index ce28367e9792..e03b27507687 100644
--- a/pkgs/servers/web-apps/fluxer/api.nix
+++ b/pkgs/servers/web-apps/fluxer/api.nix
@@ -71,13 +71,15 @@ stdenv.mkDerivation (finalAttrs: {
     mkdir -p $out/lib/fluxer-api
     cp -r fluxer_api/dist/* $out/lib/fluxer-api/
 
-    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api \
-      --add-flags "$out/lib/fluxer-api/AppEntrypoint.js" \
-      --set "NODE_PATH" $out/lib/node_modules
-
-    makeWrapper ${lib.getExe nodejs} $out/bin/fluxer-api-worker \
-      --add-flags "$out/lib/fluxer-api/WorkerEntrypoint.js" \
-      --set "NODE_PATH" $out/lib/node_modules
+    cat >$out/bin/fluxer-api <<EOF
+    NODE_PATH="$out/lib/node_modules"
+    ${lib.getExe nodejs} "$out/lib/fluxer-api/AppEntrypoint.js"
+    EOF
+
+    cat >$out/bin/fluxer-api-worker <<EOF
+    NODE_PATH="$out/lib/node_modules"
+    ${lib.getExe nodejs} "$out/lib/fluxer-api/WorkerEntrypoint.js"
+    EOF
 
     runHook postInstall
   '';
