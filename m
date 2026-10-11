From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.optiland: 0.6.2 -> 0.6.3
Date: Sun, 11 Oct 2026 14:34:58 +0000
Message-ID: <572833.patch.a6c5a800cffb@nixpkgs.nixlore.dev>
In-Reply-To: <572833@nixpkgs.nixlore.dev>
References: <572833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572833/commits/a6c5a800cffb285cf2e1e92b1ec519094761afb8
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HarrisonKramer/optiland/compare/v0.6.2...v0.6.3
---
 .../python-modules/optiland/default.nix       | 20 ++++++++++---------
 1 file changed, 11 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/python-modules/optiland/default.nix b/pkgs/development/python-modules/optiland/default.nix
index 2ff310c59be3..b0533eff6827 100644
--- a/pkgs/development/python-modules/optiland/default.nix
+++ b/pkgs/development/python-modules/optiland/default.nix
@@ -2,6 +2,7 @@
   lib,
   buildPythonPackage,
   fetchFromGitHub,
+  stdenv,
 
   # build-system
   hatchling,
@@ -33,7 +34,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "optiland";
-  version = "0.6.2";
+  version = "0.6.3";
   pyproject = true;
   __structuredAttrs = true;
 
@@ -41,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     owner = "HarrisonKramer";
     repo = "optiland";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4A58AdEDVvHtG3ZS67Ycpd+kRKt69BLEtPMaIGR1dvI=";
+    hash = "sha256-iyTvY+aqczzNCa13i/PnEiVAxXlqw9TWviqBANBV/sw=";
   };
 
   postPatch = ''
@@ -95,13 +96,14 @@ buildPythonPackage (finalAttrs: {
     # From some reason, importing pyside6 during tests causes a core dump of the
     # python interpreter, so we disable all GUI tests.
     "tests/gui/"
-    # All of these 5 fail similarly, see:
-    # https://github.com/optiland/optiland/issues/746
-    "tests/test_ray_aiming.py::test_epd_invariant_under_translation[backend=numpy-25.0-issue613"
-    "tests/test_ray_aiming.py::test_epd_invariant_under_translation[backend=numpy--15.0-issue613"
-    "tests/test_ray_aiming.py::test_float_by_stop_epd_invariant_under_translation[backend=numpy-30.0"
-    "tests/test_ray_aiming.py::test_float_by_stop_epd_invariant_under_translation[backend=numpy--10.0"
-    "tests/test_ray_aiming.py::test_float_by_stop_epd_invariant_under_translation[backend=numpy-1000.0"
+    # Flaky test according to the experience in:
+    # https://github.com/NixOS/nixpkgs/pull/572833#issuecomment-6135335498
+    "tests/test_materials.py::TestBaseMaterial::test_large_array_cache_key_avoids_python_scalar_overhead"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # https://github.com/optiland/optiland/issues/927
+    "tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=numpy-wide_fov]"
+    "tests/regression/test_golden_snapshots.py::test_golden_snapshot[backend=torch-wide_fov]"
   ];
 
   pythonImportsCheck = [
