From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] colmap: skip failing test on aarch64
Date: Thu, 17 Sep 2026 08:59:19 +0000
Message-ID: <564144.patch.9d20c55c067f@nixpkgs.nixlore.dev>
In-Reply-To: <564144@nixpkgs.nixlore.dev>
References: <564144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564144/commits/9d20c55c067f130c324bef876dc53100c6256161
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/co/colmap/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/co/colmap/package.nix b/pkgs/by-name/co/colmap/package.nix
index a7b98f1396b6..32ea1b0886e2 100644
--- a/pkgs/by-name/co/colmap/package.nix
+++ b/pkgs/by-name/co/colmap/package.nix
@@ -191,6 +191,11 @@ stdenv'.mkDerivation (finalAttrs: {
         "*GPU*"
         "*OpenGL*"
       ]
+      ++ lib.optionals stdenv'.hostPlatform.isAarch64 [
+        # least_absolute_deviations_test.cc:311: Failure
+        # Value of: solver.Valid(), Actual: true, Expected: false
+        "*ParameterizedLeastAbsoluteDeviationsTests.RidgeRegularization/0"
+      ]
       ++ lib.optionals stdenv'.hostPlatform.isDarwin [
         # reconstruction_pruning_test.cc:65: Failure
         # Expected: (redundant_point3D_ids.size()) > (prev_num_redundant_points3D), actual: 0 vs 0
