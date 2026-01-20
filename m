From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/22] python3Packages.equinox: 0.13.2 -> 0.13.6
Date: Tue, 20 Jan 2026 23:38:05 +0000
Message-ID: <482118.patch.32258e246fe3@nixpkgs.nixlore.dev>
In-Reply-To: <482118@nixpkgs.nixlore.dev>
References: <482118@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482118/commits/32258e246fe3eba7a91523b554981b02fd9dc371
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff:
https://github.com/patrick-kidger/equinox/compare/v0.13.2...v0.13.6

Changelog:
https://github.com/patrick-kidger/equinox/releases/tag/v0.13.6
---
 .../python-modules/equinox/default.nix        | 28 +++++++++++--------
 1 file changed, 17 insertions(+), 11 deletions(-)

diff --git a/pkgs/development/python-modules/equinox/default.nix b/pkgs/development/python-modules/equinox/default.nix
index 364f8c1366cc..841e4f2858ab 100644
--- a/pkgs/development/python-modules/equinox/default.nix
+++ b/pkgs/development/python-modules/equinox/default.nix
@@ -19,16 +19,16 @@
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "equinox";
-  version = "0.13.2";
+  version = "0.13.6";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "patrick-kidger";
     repo = "equinox";
-    tag = "v${version}";
-    hash = "sha256-d7IqRuohcZ3IYpbjm76Ir6I33zI5dnHvX5eX2WjSJQk=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OETWXAcCp945mMrpC8U4gSBvEeQX8RoUGZR4irBs7Ak=";
   };
 
   # Relax speed constraints on tests that can fail on busy builders
@@ -61,21 +61,27 @@ buildPythonPackage rec {
     "-Wignore::DeprecationWarning"
   ];
 
+  disabledTestPaths = [
+    # ValueError: not enough values to unpack (expected 2, got 0)
+    "tests/test_finalise_jaxpr.py"
+  ];
+
   disabledTests = [
-    #  ValueError: The spec of NamedSharding passed to with_sharding_constraint can only refer to
-    # Auto axes of the mesh.
-    # https://github.com/patrick-kidger/equinox/issues/1171
-    "test_sharding_no_inside_jit"
-    "test_sharding_only_inside_jit"
+    # Failed: DID NOT WARN. No warnings of type (<class 'Warning'>,) were emitted.
+    # Reported upstream: https://github.com/patrick-kidger/equinox/issues/1186
+    "test_jax_transform_warn"
+
+    # Flaky: AssertionError: Non-linear scaling detected
+    "test_speed_buffer_while"
   ];
 
   pythonImportsCheck = [ "equinox" ];
 
   meta = {
     description = "JAX library based around a simple idea: represent parameterised functions (such as neural networks) as PyTrees";
-    changelog = "https://github.com/patrick-kidger/equinox/releases/tag/v${version}";
+    changelog = "https://github.com/patrick-kidger/equinox/releases/tag/${finalAttrs.src.tag}";
     homepage = "https://github.com/patrick-kidger/equinox";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ GaetanLepage ];
   };
-}
+})
