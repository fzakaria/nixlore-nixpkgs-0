From: "Dennis Stengele" <dennis@stengele.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] bookorbit: Add read-aloud-worker binary
Date: Wed, 28 Oct 2026 12:28:43 +0000
Message-ID: <580033.patch.db1f074cf56b@nixpkgs.nixlore.dev>
In-Reply-To: <580033@nixpkgs.nixlore.dev>
References: <580033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580033/commits/db1f074cf56be6d61dc342181cdafcd3f33cfb6f
X-GitHub-Login: dstengele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bo/bookorbit/package.nix | 50 +++++++++++++++++++++++----
 1 file changed, 43 insertions(+), 7 deletions(-)

diff --git a/pkgs/by-name/bo/bookorbit/package.nix b/pkgs/by-name/bo/bookorbit/package.nix
index d038c678845d..ee2c8e5996b5 100644
--- a/pkgs/by-name/bo/bookorbit/package.nix
+++ b/pkgs/by-name/bo/bookorbit/package.nix
@@ -88,6 +88,11 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm --filter client run build-only
     pnpm --filter server run build
 
+    pnpm --filter @bookorbit/types build
+
+    export ONNXRUNTIME_NODE_INSTALL="skip"
+    pnpm --filter @bookorbit/read-aloud-worker build
+
     runHook postBuild
   '';
 
@@ -95,27 +100,58 @@ stdenv.mkDerivation (finalAttrs: {
     runHook preInstall
 
     mkdir -p $out/lib
+
     pnpm --filter server \
          --config.inject-workspace-packages=true \
          --prod \
-         deploy $out/lib
+         deploy $out/lib/bookorbit
 
-    cp -r client/dist $out/lib/public
-    cp -r server/src/db/migrations $out/lib/migrations
-    cp -r koreader-plugin $out/lib/koreader-plugin
+    cp -r client/dist $out/lib/bookorbit/public
+    cp -r server/src/db/migrations $out/lib/bookorbit/migrations
+    cp -r koreader-plugin $out/lib/bookorbit/koreader-plugin
 
     makeWrapper ${nodejs}/bin/node $out/bin/bookorbit \
-      --run "cd $out/lib" \
+      --run "cd $out/lib/bookorbit" \
       --set NODE_ENV production \
       --set APP_VERSION ${finalAttrs.version} \
-      --add-flags "$out/lib/dist/main.js"
+      --add-flags "$out/lib/bookorbit/dist/main.js"
 
     makeWrapper ${nodejs}/bin/node $out/bin/bookorbit-migrate \
       --set NODE_ENV production \
-      --add-flags "$out/lib/dist/scripts/migrate.js"
+      --add-flags "$out/lib/bookorbit/dist/scripts/migrate.js"
+
+
+    pnpm --filter @bookorbit/read-aloud-worker \
+         --config.inject-workspace-packages=true \
+         --prod \
+         deploy $out/lib/bookorbit-read-aloud-worker
+
+    makeWrapper ${nodejs}/bin/node $out/bin/bookorbit-read-aloud-worker \
+      --run "cd $out/lib/bookorbit-read-aloud-worker" \
+      --set NODE_ENV production \
+      --add-flags "$out/lib/bookorbit-read-aloud-worker/dist/main.js"
 
     runHook postInstall
   '';
+  postInstall = ''
+    rm -rf "$out/lib/bookorbit-read-aloud-worker/node_modules/onnxruntime-node/bin/napi-v6/win32"
+    rm -rf ${
+      lib.concatStringsSep " " (
+        (lib.optional (
+          !stdenv.hostPlatform.isx86_64
+        ) "$out/lib/bookorbit-read-aloud-worker/node_modules/onnxruntime-node/bin/napi-v6/*/x64")
+        ++ (lib.optional (
+          !stdenv.hostPlatform.isAarch64
+        ) "$out/lib/bookorbit-read-aloud-worker/node_modules/onnxruntime-node/bin/napi-v6/*/arm64")
+        ++ (lib.optional (
+          !stdenv.hostPlatform.isDarwin
+        ) "$out/lib/bookorbit-read-aloud-worker/node_modules/onnxruntime-node/bin/napi-v6/darwin")
+        ++ (lib.optional (
+          !stdenv.hostPlatform.isLinux
+        ) "$out/lib/bookorbit-read-aloud-worker/node_modules/onnxruntime-node/bin/napi-v6/linux")
+      )
+    }
+  '';
 
   passthru = {
     tests = {
