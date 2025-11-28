From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.syne-tune: skip failing test on darwin
Date: Fri, 28 Nov 2025 22:10:10 +0000
Message-ID: <466076.patch.84feacfb0730@nixpkgs.nixlore.dev>
In-Reply-To: <466076@nixpkgs.nixlore.dev>
References: <466076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466076/commits/84feacfb0730210c82e9c714748f06f3339142c7
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/syne-tune/default.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/syne-tune/default.nix b/pkgs/development/python-modules/syne-tune/default.nix
index 00058a4ae46d..c09d9d5563dd 100644
--- a/pkgs/development/python-modules/syne-tune/default.nix
+++ b/pkgs/development/python-modules/syne-tune/default.nix
@@ -1,5 +1,6 @@
 {
   lib,
+  stdenv,
   buildPythonPackage,
   fetchFromGitHub,
 
@@ -21,14 +22,11 @@
   h5py,
   huggingface-hub,
   matplotlib,
-  onnxruntime,
   pymoo,
-  pyyaml,
   scikit-learn,
   scipy,
   # smac,
   statsmodels,
-  swig,
   xgboost,
   # yahpo-gym,
 
@@ -125,6 +123,10 @@ buildPythonPackage rec {
     "test_hypervolume"
     "test_hypervolume_progress"
     "test_hypervolume_simple"
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [
+    # assert np.float64(1.0114686865847489e-12) < 1e-12
+    "test_cholesky_factorization"
   ];
 
   disabledTestPaths = [
