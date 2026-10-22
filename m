From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.daft: 0.7.25 -> 0.7.26
Date: Thu, 22 Oct 2026 08:40:26 +0000
Message-ID: <577239.patch.04a89234386b@nixpkgs.nixlore.dev>
In-Reply-To: <577239@nixpkgs.nixlore.dev>
References: <577239@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577239/commits/04a89234386bb22a0351e0952b417f9139f09c15
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Eventual-Inc/Daft/compare/v0.7.25...v0.7.26

Changelog: https://github.com/Eventual-Inc/Daft/releases/tag/v0.7.26
---
 pkgs/development/python-modules/daft/default.nix | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/daft/default.nix b/pkgs/development/python-modules/daft/default.nix
index 47f32d06f3da..92d21bcac4b6 100644
--- a/pkgs/development/python-modules/daft/default.nix
+++ b/pkgs/development/python-modules/daft/default.nix
@@ -78,7 +78,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "daft";
-  version = "0.7.25";
+  version = "0.7.26";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -86,7 +86,7 @@ buildPythonPackage (finalAttrs: {
     owner = "Eventual-Inc";
     repo = "Daft";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-XVtMB+fZ1zbFoStwlZmmam3/t8eD7vRop+7YlNhuLhs=";
+    hash = "sha256-lIlKJPDW2r0BzvXfMCYH9+ZjgPjS33Lx1fRQrcbSbOo=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
@@ -356,6 +356,11 @@ buildPythonPackage (finalAttrs: {
     #   AssertionError: assert result is None
     "test_type_promotion_float_to_double"
     "test_type_promotion_int_to_long"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # ray.exceptions.RpcError: Timed out while waiting for GCS to become available.
+    "test_extension_ray_runner"
+    "test_extension_ray_runner_aggregate"
   ];
 
   pythonImportsCheck = [ "daft" ];
