From: "Alexey Orlenko" <alex@aqrln.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] prisma_7: use `pnpm pack` instead of `npm pack`
Date: Thu, 19 Feb 2026 14:31:56 +0000
Message-ID: <492116.patch.3b2f6ad700b8@nixpkgs.nixlore.dev>
In-Reply-To: <492116@nixpkgs.nixlore.dev>
References: <492116@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/492116/commits/3b2f6ad700b8830341bbf064667c6407ddc89738
X-GitHub-Login: diogotcorreia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d02a59f6f79b589e1fde91b4cd9313724c71dc6)
---
 pkgs/by-name/pr/prisma_7/package.nix | 13 +++++++++++--
 1 file changed, 11 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/pr/prisma_7/package.nix b/pkgs/by-name/pr/prisma_7/package.nix
index 113c33111ead..d35913a45b8f 100644
--- a/pkgs/by-name/pr/prisma_7/package.nix
+++ b/pkgs/by-name/pr/prisma_7/package.nix
@@ -73,13 +73,22 @@ stdenv.mkDerivation (finalAttrs: {
     pnpm install --offline --ignore-scripts --frozen-lockfile --prod
     cp -r node_modules $out/lib/prisma
 
+    # Resolve workspace references so pnpm pack works
+    for package in packages/*; do
+      jq --arg version $version '
+        def resolve_deps: with_entries(.value |= if . == "workspace:*" then $version else . end);
+        if has("dependencies") then .dependencies |= resolve_deps else . end
+        | if has("devDependencies") then .devDependencies |= resolve_deps else . end
+      ' $package/package.json | sponge $package/package.json
+    done
+
     # Only install cli and its workspace dependencies
     for package in cli $deps; do
-      filename=$(npm pack --json ./packages/$package | jq -r '.[].filename')
+      filename=$(cd packages/$package && pnpm pack | tail -1)
       mkdir -p $out/lib/prisma/packages/$package
       [ -d "packages/$package/node_modules" ] && \
         cp -r packages/$package/node_modules $out/lib/prisma/packages/$package
-      tar xf $filename --strip-components=1 -C $out/lib/prisma/packages/$package
+      tar xf "packages/$package/$filename" --strip-components=1 -C $out/lib/prisma/packages/$package
     done
 
     # Remove dangling symlinks to packages we didn't copy to $out
