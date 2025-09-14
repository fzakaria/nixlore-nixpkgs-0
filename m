From: "Emily" <vcs@emily.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/12] python313Packages.umap-learn: fix infinite recursion
Date: Sun, 14 Sep 2025 19:06:05 +0000
Message-ID: <442977.patch.b7de95ad1c88@nixpkgs.nixlore.dev>
In-Reply-To: <442977@nixpkgs.nixlore.dev>
References: <442977@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442977/commits/b7de95ad1c88cb9ad9200ce384518de0984e72f3
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/umap-learn/default.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index 5b462a1c3769..5c4743fdbae2 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -73,7 +73,10 @@ buildPythonPackage rec {
       tensorflow-probability
     ];
 
-    tbb = [ tbb ];
+    tbb = [
+      # Not packaged.
+      #tbb
+    ];
 
     all = plot ++ parametric_umap ++ tbb;
   };
