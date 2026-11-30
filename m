From: "bileamScheuvens" <benedictbileam@gmx.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.umap-learn: 0.5.12 -> 0.6.0
Date: Mon, 30 Nov 2026 13:50:13 +0000
Message-ID: <595572.patch.be10ef1015f4@nixpkgs.nixlore.dev>
In-Reply-To: <595572@nixpkgs.nixlore.dev>
References: <595572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/595572/commits/be10ef1015f4c2864329d98306df9dd17125fc28
X-GitHub-Login: bileamScheuvens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/umap-learn/default.nix     | 29 +++++--------------
 1 file changed, 7 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/umap-learn/default.nix b/pkgs/development/python-modules/umap-learn/default.nix
index 239bcc3b898c..749c2649b5a6 100644
--- a/pkgs/development/python-modules/umap-learn/default.nix
+++ b/pkgs/development/python-modules/umap-learn/default.nix
@@ -34,14 +34,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "umap-learn";
-  version = "0.5.12";
+  version = "0.6.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "lmcinnes";
     repo = "umap";
     tag = "release-${finalAttrs.version}";
-    hash = "sha256-NORv3wJliKfft/+kMNKL133PKPN88Pt23yqbT1LjUKE=";
+    hash = "sha256-aHAMXVCx6cqg9z43KHnAeAXMoVWMTv7uyScxDGVKois=";
   };
 
   build-system = [ setuptools ];
@@ -72,11 +72,6 @@ buildPythonPackage (finalAttrs: {
       tensorflow
       tensorflow-probability
     ];
-
-    tbb = [
-      # Not packaged.
-      #tbb
-    ];
   };
 
   nativeCheckInputs = [
@@ -84,26 +79,16 @@ buildPythonPackage (finalAttrs: {
     writableTmpDirAsHomeHook
   ];
 
-  disabledTests = [
-    # Plot functionality requires additional packages.
-    # These test also fail with 'RuntimeError: cannot cache function' error.
-    "test_plot_runs_at_all"
-    "test_umap_plot_testability"
-    "test_umap_update_large"
-
-    # Flaky test. Fails with AssertionError sometimes.
-    "test_sparse_hellinger"
-    "test_densmap_trustworthiness_on_iris_supervised"
-
-    # tensorflow maybe incompatible? https://github.com/lmcinnes/umap/issues/821
-    "test_save_load"
-  ];
+  # need more than 1 thread for test_unseeded_parallel_fit_is_finite to pass
+  preCheck = ''
+    export NUMBA_NUM_THREADS=2
+  '';
 
   meta = {
     description = "Uniform Manifold Approximation and Projection";
     homepage = "https://github.com/lmcinnes/umap";
     changelog = "https://github.com/lmcinnes/umap/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.bsd3;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ bileam ];
   };
 })
