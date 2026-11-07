From: "FliegendeWurst" <arne.keller@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] trilium-server: use nixpkgs' node
Date: Sat, 07 Nov 2026 10:53:46 +0000
Message-ID: <584379.patch.bce4814c33ae@nixpkgs.nixlore.dev>
In-Reply-To: <584379@nixpkgs.nixlore.dev>
References: <584379@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584379/commits/bce4814c33aefce04fae66466be7e1e0c82e4721
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/trilium-server/package.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index c3101d80c15c..a2b1d4c4bb42 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -4,6 +4,7 @@
   autoPatchelfHook,
   fetchurl,
   makeBinaryWrapper,
+  nodejs_24,
 }:
 
 let
@@ -45,11 +46,12 @@ stdenv.mkDerivation {
     mkdir -p "$out/share/trilium-server"
 
     cp -r ./* "$out/share/trilium-server/"
+    rm -r $out/share/trilium-server/node/bin
 
     # Unused musl prebuilds confuse autoPatchelfHook (glibc-only).
     rm -f "$out/share/trilium-server/node_modules/better-sqlite3/prebuilds"/linuxmusl-*.node
 
-    makeWrapper "$out/share/trilium-server/node/bin/node" "$out/bin/trilium-server" \
+    makeWrapper ${lib.getExe nodejs_24} "$out/bin/trilium-server" \
       --chdir "$out/share/trilium-server" \
       --add-flags "main.mjs"
 
