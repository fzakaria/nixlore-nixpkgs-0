From: "magicquark" <198001825+magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] wrangler: reduce output size
Date: Tue, 07 Jul 2026 20:19:34 +0000
Message-ID: <539370.patch.37a8d13cdae4@nixpkgs.nixlore.dev>
In-Reply-To: <539370@nixpkgs.nixlore.dev>
References: <539370@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539370/commits/37a8d13cdae46c845f4d367f1a571c29300458e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The output size of `wrangler` is excessive as the entire `node_modules`
directory is copied into the output, alongside fixtures etc.

Instead use `pnpm deploy` to limit the dependencies (direct and
transitive) installed into `node_modules` to only those required for
`wrangler` at production time deployment.

Comparsion with nixpkgs version: 26.11.20260705.d407951:

- Before, du -hs /nix/store/20y9rbh92ix4zx0dxqirask23dv3r2xd-wrangler-4.93.0
  2.2G

- After, du -hs /nix/store/hspwm4nlr0y6zksylql1s3i3ngvsc272-wrangler-4.93.0
  357M

(cherry picked from commit 7370ea8c3c4d7df7c9c679acc8aaf44805146f17)
---
 pkgs/by-name/wr/wrangler/package.nix | 19 ++++---------------
 1 file changed, 4 insertions(+), 15 deletions(-)

diff --git a/pkgs/by-name/wr/wrangler/package.nix b/pkgs/by-name/wr/wrangler/package.nix
index 484794806ed1..fb5b2fb2195b 100644
--- a/pkgs/by-name/wr/wrangler/package.nix
+++ b/pkgs/by-name/wr/wrangler/package.nix
@@ -93,26 +93,15 @@ stdenv.mkDerivation (finalAttrs: {
       done
     '';
 
-  # I'm sure this is suboptimal but it seems to work. Points:
-  # - when build is run in the original repo, no specific executable seems to be generated; you run the resulting build with pnpm run start
-  # - this means we need to add a dedicated script - perhaps it is possible to create this from the workers-sdk dir, but I don't know how to do this
-  # - the build process builds a version of miniflare which is used by wrangler; for this reason, the miniflare package is copied also
-  # - pnpm stores all content in the top-level node_modules directory, but it is linked to from a node_modules directory inside wrangler
-  # - as they are linked via symlinks, the relative location of them on the filesystem should be maintained
-  # - Update: Now we're copying everything over due to broken symlink errors
   installPhase = ''
     runHook preInstall
     mkdir -p $out/{bin,lib}
-    mv packages/~vitest-pool-workers packages/vitest-pool-workers
-    cp -r {fixtures,packages,node_modules} $out/lib
-    cp -r tools $out/lib/tools
-    rm -rf node_modules/typescript node_modules/eslint node_modules/prettier node_modules/bin node_modules/.bin node_modules/**/bin node_modules/**/.bin
-    rm -rf $out/lib/**/bin $out/lib/**/.bin
-    NODE_PATH_ARRAY=( "$out/lib/node_modules" "$out/lib/packages/wrangler/node_modules" )
+    pnpm config set --location=project injectWorkspacePackages true
+    pnpm --filter=wrangler --prod deploy $out/lib
     makeWrapper ${lib.getExe nodejs} $out/bin/wrangler \
       --inherit-argv0 \
-      --prefix-each NODE_PATH : "$${NODE_PATH_ARRAY[@]}" \
-      --add-flags $out/lib/packages/wrangler/bin/wrangler.js \
+      --set "NODE_PATH" $out/lib/node_modules \
+      --add-flags $out/lib/bin/wrangler.js \
       --set-default SSL_CERT_FILE "${cacert}/etc/ssl/certs/ca-bundle.crt" # https://github.com/cloudflare/workers-sdk/issues/3264
     runHook postInstall
   '';
