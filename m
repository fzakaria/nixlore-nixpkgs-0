From: "Gongqi Huang" <gongqih@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] typstPackages: Fix incorrect dependency propagation
Date: Sun, 30 Aug 2026 22:40:41 +0000
Message-ID: <558184.patch.153c53403e1c@nixpkgs.nixlore.dev>
In-Reply-To: <558184@nixpkgs.nixlore.dev>
References: <558184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558184/commits/153c53403e1c9b7ff6dcc10c7de55fac36e8bd2f
X-GitHub-Login: cherrypiejam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ty/typst/wrapper.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ty/typst/wrapper.nix b/pkgs/by-name/ty/typst/wrapper.nix
index e7966787195c..16fe2734a4ae 100644
--- a/pkgs/by-name/ty/typst/wrapper.nix
+++ b/pkgs/by-name/ty/typst/wrapper.nix
@@ -17,9 +17,7 @@ lib.makeOverridable (
     inherit (typst) meta;
     name = "${typst.name}-env";
 
-    paths = lib.foldl' (acc: p: acc ++ lib.singleton p ++ p.propagatedBuildInputs) [ ] (
-      packages typstPkgs
-    );
+    paths = lib.closePropagation (packages typstPkgs);
 
     pathsToLink = [ "/lib/typst-packages" ];
 
