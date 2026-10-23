From: "dish" <pyrox@pyrox.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] svelte-check: prune deps before install
Date: Fri, 23 Oct 2026 03:42:11 +0000
Message-ID: <577647.patch.75e59da7c449@nixpkgs.nixlore.dev>
In-Reply-To: <577647@nixpkgs.nixlore.dev>
References: <577647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577647/commits/75e59da7c449d4aaf71650db1ef84830a96888c5
X-GitHub-Login: pyrox0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Saves ~230mb on installation
---
 pkgs/by-name/sv/svelte-check/package.nix | 22 +++++++++++++---------
 1 file changed, 13 insertions(+), 9 deletions(-)

diff --git a/pkgs/by-name/sv/svelte-check/package.nix b/pkgs/by-name/sv/svelte-check/package.nix
index 848a88af2b6d..597781e222da 100644
--- a/pkgs/by-name/sv/svelte-check/package.nix
+++ b/pkgs/by-name/sv/svelte-check/package.nix
@@ -53,19 +53,23 @@ stdenv.mkDerivation (finalAttrs: {
   '';
 
   installPhase = ''
-    runHook preInstall
+        runHook preInstall
 
-    pnpm install --filter=svelte-check... --frozen-lockfile --offline --force --ignore-scripts
-    mkdir -p $out/lib/node_modules/svelte-check/
-    mkdir -p $out/bin
+    cp -rL packages/svelte-check/node_modules/svelte "$TMPDIR/svelte"
+        rm -rf node_modules packages/*/node_modules
+        pnpm install --filter=svelte-check... --prod --frozen-lockfile --offline --force --ignore-scripts
+        cp -r "$TMPDIR/svelte" packages/svelte-check/node_modules/svelte
 
-    mv {packages,node_modules} $out/lib/node_modules/svelte-check/
+        mkdir -p $out/lib/node_modules/svelte-check/
+        mkdir -p $out/bin
 
-    makeWrapper ${lib.getExe nodejs} $out/bin/svelte-check \
-      --add-flags "$out/lib/node_modules/svelte-check/packages/svelte-check/bin/svelte-check" \
-      --set NODE_PATH "$out/lib/node_modules/svelte-check/packages/svelte-check/node_modules/"
+        mv {packages,node_modules} $out/lib/node_modules/svelte-check/
 
-    runHook postInstall
+        makeWrapper ${lib.getExe nodejs} $out/bin/svelte-check \
+          --add-flags "$out/lib/node_modules/svelte-check/packages/svelte-check/bin/svelte-check" \
+          --set NODE_PATH "$out/lib/node_modules/svelte-check/packages/svelte-check/node_modules/"
+
+        runHook postInstall
   '';
 
   passthru.updateScript = nix-update-script {
