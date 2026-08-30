From: "tuxcoder" <tuxcoder+git@o-g.at>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] draupnir: fix error that `branch.txt` not found
Date: Sun, 30 Aug 2026 09:36:25 +0000
Message-ID: <557949.patch.5acd59487609@nixpkgs.nixlore.dev>
In-Reply-To: <557949@nixpkgs.nixlore.dev>
References: <557949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557949/commits/5acd59487609949b93b669b5186519f54dd882ef
X-GitHub-Login: TuxCoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On startup draupnir tries to read a branchfile if not found it will show
an error in the logs.
This patch provides the branch.txt also to the runtime.
---
 pkgs/by-name/dr/draupnir/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/dr/draupnir/package.nix b/pkgs/by-name/dr/draupnir/package.nix
index b30b0a8bba1a..83480976e37f 100644
--- a/pkgs/by-name/dr/draupnir/package.nix
+++ b/pkgs/by-name/dr/draupnir/package.nix
@@ -78,7 +78,7 @@ buildNpmPackage (finalAttrs: {
     mkdir -p $out/lib/node_modules/draupnir
     mkdir $out/bin
     # Install outputs
-    mv ./node_modules ./packages ./apps/draupnir/dist ./apps/draupnir/version.txt ./apps/draupnir/package.json $out/lib/node_modules/draupnir
+    mv ./node_modules ./packages ./apps/draupnir/dist ./apps/draupnir/branch.txt ./apps/draupnir/version.txt ./apps/draupnir/package.json $out/lib/node_modules/draupnir
     # Fix dangling symlink pointing to relative path ../apps/draupnir
     rm $out/lib/node_modules/draupnir/node_modules/draupnir
 
