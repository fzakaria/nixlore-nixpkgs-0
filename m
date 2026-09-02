From: "lucasew" <lucas59356@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-server: fix aarch64-linux build
Date: Wed, 02 Sep 2026 17:28:02 +0000
Message-ID: <559217.patch.7a2148e93141@nixpkgs.nixlore.dev>
In-Reply-To: <559217@nixpkgs.nixlore.dev>
References: <559217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559217/commits/7a2148e931419f75f67620349d377ddf32462cda
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.105.0 added rm of the unused musl better-sqlite3 prebuild so
autoPatchelfHook would not try to patch it. The path was hardcoded
to linuxmusl-x64.node. The arm64 tarball ships linuxmusl-arm64.node
instead, so the build died in installPhase.

Remove any linuxmusl-*.node prebuild.

Resolves #559163

Assisted-by: Grok Build (xAI Grok 4.6)
---
 pkgs/by-name/tr/trilium-server/package.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index e25982d43b7d..0485ece28e54 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -46,7 +46,8 @@ stdenv.mkDerivation {
 
     cp -r ./* "$out/share/trilium-server/"
 
-    rm $out/share/trilium-server/node_modules/better-sqlite3/prebuilds/linuxmusl-x64.node
+    # Unused musl prebuilds confuse autoPatchelfHook (glibc-only).
+    rm -f "$out/share/trilium-server/node_modules/better-sqlite3/prebuilds"/linuxmusl-*.node
 
     makeWrapper "$out/share/trilium-server/node/bin/node" "$out/bin/trilium-server" \
       --chdir "$out/share/trilium-server" \
