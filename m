From: "Zexin Yuan" <git@yzx9.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.alphashape: disable failing 3d regression tests on aarch64
Date: Wed, 16 Sep 2026 13:39:35 +0000
Message-ID: <563898.patch.17661d1de069@nixpkgs.nixlore.dev>
In-Reply-To: <563898@nixpkgs.nixlore.dev>
References: <563898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563898/commits/17661d1de0692fc0efd35621b4f86921f6dcffe6
X-GitHub-Login: yzx9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

test_3_dimensional_regression and its _with_dynamic_alpha variant
compare the exact vertex order and orientation of every face against
a hard-coded Delaunay triangulation of a point set that contains
exactly co-spherical subsets (e.g. (0,0,0), (0,0,1), (0,1,0), (0,1,1)
and (.25,.5,.5) all lie at exactly 1.125 from (-0.875,.5,.5)), for
which the triangulation is not unique. The emitted face order follows
from last-ulp floating point differences and differs on aarch64
(darwin and linux) from the hard-coded x86_64 result, while the shape
itself (same 14 vertices, same 24 triangles) is equivalent. This made
the package fail to build on all aarch64 platforms.

The substring match of pytest -k also deselects the _with_dynamic_alpha
variant, so a single entry is sufficient.

Assisted-by: Claude-Code:GLM-5.3
---
 .../development/python-modules/alphashape/default.nix | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/pkgs/development/python-modules/alphashape/default.nix b/pkgs/development/python-modules/alphashape/default.nix
index 06c793bb64cb..83388e084a14 100644
--- a/pkgs/development/python-modules/alphashape/default.nix
+++ b/pkgs/development/python-modules/alphashape/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -56,6 +57,16 @@ buildPythonPackage (finalAttrs: {
     # TypeError
     "test_given_a_four_point_polygon_with_no_alpha_return_input"
     "test_given_a_point_return_a_point"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isAarch64 [
+    # The tests compare the exact vertex order and orientation of every face
+    # against a hard-coded Delaunay triangulation of a point set containing
+    # exactly co-spherical subsets, for which the triangulation is not unique
+    # and the resulting face order varies with the architecture's floating
+    # point behavior: fails on aarch64 (darwin and linux) with an otherwise
+    # equivalent shape. The substring match also deselects the
+    # _with_dynamic_alpha variant of the test.
+    "test_3_dimensional_regression"
   ];
 
   pythonImportsCheck = [ "alphashape" ];
