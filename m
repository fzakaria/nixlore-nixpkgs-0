From: "Felix Stupp" <felix.stupp@banananet.work>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] trilium-desktop: declare as unfree because of CKEditor premium features
Date: Wed, 02 Sep 2026 18:50:55 +0000
Message-ID: <559240.patch.5af74c065a72@nixpkgs.nixlore.dev>
In-Reply-To: <559240@nixpkgs.nixlore.dev>
References: <559240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559240/commits/5af74c065a72860336795a28e875e034d4669b90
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

Therefore this commit declares the trilium-desktop package as (also)
unfree to avoid future versions of the trilium-desktop derivation to
be cached by Hydra & to inform users about this change.

Not-cherry-picked-because: already obsolete on master due to Trilium
update to free version, see original PR
https://github.com/NixOS/nixpkgs/pull/553729.
---
 pkgs/by-name/tr/trilium-desktop/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/tr/trilium-desktop/package.nix b/pkgs/by-name/tr/trilium-desktop/package.nix
index f2dc554703e3..2a9a2ad717b2 100644
--- a/pkgs/by-name/tr/trilium-desktop/package.nix
+++ b/pkgs/by-name/tr/trilium-desktop/package.nix
@@ -43,7 +43,10 @@ let
   meta = {
     description = "Hierarchical note taking application with focus on building large personal knowledge bases";
     homepage = "https://triliumnotes.org/";
-    license = lib.licenses.agpl3Plus;
+    license = with lib.licenses; [
+      agpl3Plus # trilium code
+      unfree # ckeditor5-premium-features dependency, which is part of the prebuilt binary
+    ];
     sourceProvenance = with lib.sourceTypes; [ binaryNativeCode ];
     maintainers = with lib.maintainers; [
       eliandoran
