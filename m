From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/13] python3Packages.opensfm: skip failing tests on python>=3.14
Date: Sat, 13 Jun 2026 22:24:12 +0000
Message-ID: <531490.patch.595abd895f26@nixpkgs.nixlore.dev>
In-Reply-To: <531490@nixpkgs.nixlore.dev>
References: <531490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/531490/commits/595abd895f263aaede377e419b92df3d1fec45f7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opensfm/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/python-modules/opensfm/default.nix b/pkgs/development/python-modules/opensfm/default.nix
index 7ba20688f3c4..c1b4583a80c7 100644
--- a/pkgs/development/python-modules/opensfm/default.nix
+++ b/pkgs/development/python-modules/opensfm/default.nix
@@ -3,6 +3,7 @@
   stdenv,
   buildPythonPackage,
   fetchFromGitHub,
+  pythonAtLeast,
 
   # build-system
   ninja,
@@ -151,6 +152,11 @@ buildPythonPackage (finalAttrs: {
     # flaky
     "test_match_candidates_from_metadata_bow"
   ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # _pickle.UnpicklingError: global 'numpy._core.numeric._frombuffer' is forbidden
+    "test_run_all"
+    "test_shot_view_ref_count"
+  ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     "test_reconstruction_incremental"
     "test_reconstruction_triangulation"
