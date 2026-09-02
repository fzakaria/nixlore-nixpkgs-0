From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trilium-server: declare as unfree because of CKEditor premium features
Date: Wed, 02 Sep 2026 18:50:56 +0000
Message-ID: <559240.patch.d65ccc94a904@nixpkgs.nixlore.dev>
In-Reply-To: <559240@nixpkgs.nixlore.dev>
References: <559240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559240/commits/d65ccc94a9041ea40a5ec73ca8ebc79a5c3e5746
X-GitHub-Login: Zocker1999NET
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since commit
https://github.com/TriliumNext/Trilium/commit/3b579a3b7be68dc5e965dfa651f81497ac345731,
the prebuilt binary release of Trilium includes the proprietary
dependency `ckeditor5-premium-features`.
This makes the release as downloaded from GitHub proprietary
& possibly even illegal to distribute because of the combination of
built AGPL source code with a non-AGPL-compatible dependency.

Therefore this commit declares the trilium-server package as (also)
unfree to avoid future versions of the trilium-server derivation to
be cached by Hydra & to inform users about this change.

Not-cherry-picked-because: already obsolete on master due to Trilium
update to free version, see original PR
https://github.com/NixOS/nixpkgs/pull/553729.
---
 pkgs/by-name/tr/trilium-server/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-server/package.nix b/pkgs/by-name/tr/trilium-server/package.nix
index 88cd03372c20..be70a9b6b6c4 100644
--- a/pkgs/by-name/tr/trilium-server/package.nix
+++ b/pkgs/by-name/tr/trilium-server/package.nix
@@ -56,7 +56,10 @@ stdenv.mkDerivation {
   meta = {
     description = "Hierarchical note taking application with focus on building large personal knowledge bases";
     homepage = "https://github.com/TriliumNext/Notes";
-    license = lib.licenses.agpl3Plus;
+    license = with lib.licenses; [
+      agpl3Plus # trilium code
+      unfree # ckeditor5-premium-features dependency, which is part of the prebuilt binary
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     platforms = [
       "x86_64-linux"
