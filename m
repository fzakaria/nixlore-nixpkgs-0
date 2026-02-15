From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mlx: disable flaky test affected by racy cpu backend
Date: Sun, 15 Feb 2026 05:28:26 +0000
Message-ID: <490575.patch.50cdfab5aaa4@nixpkgs.nixlore.dev>
In-Reply-To: <490575@nixpkgs.nixlore.dev>
References: <490575@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/490575/commits/50cdfab5aaa458addecced9bafd200d09a20d867
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mlx/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mlx/default.nix b/pkgs/development/python-modules/mlx/default.nix
index 3e72fc401a41..c1404df3d27a 100644
--- a/pkgs/development/python-modules/mlx/default.nix
+++ b/pkgs/development/python-modules/mlx/default.nix
@@ -127,8 +127,13 @@ buildPythonPackage (finalAttrs: {
   ];
 
   disabledTests = [
-    # brittle memory leak test, see: https://github.com/ml-explore/mlx/pull/3088
+    # brittle memory leak test, see:
+    # https://github.com/ml-explore/mlx/pull/3088
     "test_siblings_without_eval"
+
+    # affected by racy cpu implementation, see:
+    # https://github.com/ml-explore/mlx/pull/3131
+    "test_gather_qmm_sorted"
   ]
   ++ lib.optionals (stdenv.hostPlatform.isLinux && stdenv.hostPlatform.isx86_64) [
     # Segmentation fault
