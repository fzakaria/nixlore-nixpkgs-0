From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mlx: remove obsolete disabledTests entry
Date: Mon, 20 Jul 2026 23:21:22 +0000
Message-ID: <544008.patch.c7f4c87b9c5d@nixpkgs.nixlore.dev>
In-Reply-To: <544008@nixpkgs.nixlore.dev>
References: <544008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/544008/commits/c7f4c87b9c5d764d4acbd88abb59e4eb4c930836
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The skipped test was fixed in 0.31.2.
---
 pkgs/development/python-modules/mlx/default.nix | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index b6937c9d78c8..4db98899b12d 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -113,11 +113,7 @@ buildPythonPackage (finalAttrs: {
     "python/tests/"
   ];
 
-  disabledTests = [
-    # brittle memory leak test, see: https://github.com/ml-explore/mlx/pull/3088
-    "test_siblings_without_eval"
-  ]
-  ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
+  disabledTests = lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
     # Segmentation fault
     "test_lapack"
     "test_multivariate_normal"
