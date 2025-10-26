From: "h7x4" <h7x4@nani.wtf>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] typst: lib.foldl' -> lib.concatMap
Date: Sun, 26 Oct 2025 11:13:10 +0000
Message-ID: <455792.patch.c6a1ed400e17@nixpkgs.nixlore.dev>
In-Reply-To: <455792@nixpkgs.nixlore.dev>
References: <455792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455792/commits/c6a1ed400e178351120836b74eb9c5594e36414f
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/with-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ty/typst/with-packages.nix b/pkgs/by-name/ty/typst/with-packages.nix
index f2eac5743969..78b44f666f9b 100644
--- a/pkgs/by-name/ty/typst/with-packages.nix
+++ b/pkgs/by-name/ty/typst/with-packages.nix
@@ -13,7 +13,7 @@ lib.makeOverridable (
     inherit (typst) meta;
     name = "${typst.name}-env";
 
-    paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (f typstPkgs);
+    paths = (f typstPkgs) ++ (lib.concatMap (pkg: pkg.propagatedBuildInputs) (f typstPkgs));
 
     pathsToLink = [ "/lib/typst-packages" ];
 
