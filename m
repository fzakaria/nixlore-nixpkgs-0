From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvtx: fix nvtx arg
Date: Mon, 26 Oct 2026 09:07:50 +0000
Message-ID: <579148.patch.3d72abe02ce9@nixpkgs.nixlore.dev>
In-Reply-To: <579148@nixpkgs.nixlore.dev>
References: <579148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579148/commits/3d72abe02ce962c660ef6b3c3c929e4e82fd09e6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/python-packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3eaca0d17043..36a7f6e438be 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12441,9 +12441,9 @@ self: super: with self; {
   nvmath-python = callPackage ../development/python-modules/nvmath-python { };
 
   nvtx = callPackage ../development/python-modules/nvtx {
-    # Only for its source and versions. Every CUDA package set from 12.9 on has the same source build, while earlier
-    # ones (possibly the default cudaPackages) use the redistributable.
-    nvtx = pkgs.cudaPackages_13.nvtx;
+    # Only for its source and versions. Every CUDA package set from 12.9 on has the same source
+    # build, while earlier ones (possibly the default cudaPackages) use the redistributable.
+    inherit (pkgs.cudaPackages) nvtx;
   };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };
