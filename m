From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.mhcflurry: 2.1.5 -> 2.2.0
Date: Thu, 26 Mar 2026 21:33:23 +0000
Message-ID: <503862.patch.8ee204ce47bc@nixpkgs.nixlore.dev>
In-Reply-To: <503862@nixpkgs.nixlore.dev>
References: <503862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/503862/commits/8ee204ce47bc1a21458e19f5020f43d9f24f4d49
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openvax/mhcflurry/compare/v2.1.5...v2.2.0

Changelog: https://github.com/openvax/mhcflurry/releases/tag/v2.2.0
---
 .../python-modules/mhcflurry/default.nix      | 42 +++++++++----------
 1 file changed, 21 insertions(+), 21 deletions(-)

diff --git a/pkgs/development/python-modules/mhcflurry/default.nix b/pkgs/development/python-modules/mhcflurry/default.nix
index 88b99c0da802..fb1b06509b2d 100644
--- a/pkgs/development/python-modules/mhcflurry/default.nix
+++ b/pkgs/development/python-modules/mhcflurry/default.nix
@@ -3,53 +3,48 @@
   buildPythonPackage,
   fetchFromGitHub,
 
+  # build-system
+  setuptools,
+
   # dependencies
   appdirs,
-  keras,
   mhcgnomes,
   numpy,
   pandas,
   pyyaml,
   scikit-learn,
-  tensorflow,
-  tf-keras,
+  torch,
   tqdm,
 
   # tests
   pytestCheckHook,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "mhcflurry";
-  version = "2.1.5";
+  version = "2.2.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openvax";
     repo = "mhcflurry";
-    tag = "v${version}";
-    hash = "sha256-TNb3oKZvgBuXoSwsTuEJjFKEVZyHynazuPInj7wVKs8=";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-xtxPQg4Hsu7PzbXdjf0MlEaOYeAZaMG3gSNsa6l9RiM=";
   };
 
-  # pipes has been removed in python 3.13
-  postPatch = ''
-    substituteInPlace mhcflurry/downloads.py \
-      --replace-fail \
-        "from pipes import quote" \
-        "from shlex import quote"
-  '';
+  build-system = [
+    setuptools
+  ];
 
   # keras and tensorflow are not in the official setup.py requirements but are required for the CLI utilities to run.
   dependencies = [
     appdirs
-    keras
     mhcgnomes
     numpy
     pandas
     pyyaml
     scikit-learn
-    tensorflow
-    tf-keras
+    torch
     tqdm
   ];
 
@@ -62,27 +57,32 @@ buildPythonPackage rec {
     "test_a1_mage_epitope_downloaded_models"
     "test_a1_titin_epitope_downloaded_models"
     "test_a2_hiv_epitope_downloaded_models"
+    "test_allele_specific_affinity_predictions"
     "test_basic"
     "test_caching"
     "test_class1_neural_network_a0205_training_accuracy"
     "test_commandline_sequences"
     "test_correlation"
     "test_csv"
+    "test_downloaded_predictor"
     "test_downloaded_predictor_gives_percentile_ranks"
     "test_downloaded_predictor_invalid_peptides"
     "test_downloaded_predictor_is_savable"
     "test_downloaded_predictor_is_serializable"
     "test_downloaded_predictor_small"
-    "test_downloaded_predictor"
+    "test_fasta"
     "test_fasta_50nm"
     "test_fasta_best"
-    "test_fasta"
     "test_merge"
     "test_no_csv"
     "test_on_hpv"
+    "test_pan_allele_affinity_predictions"
+    "test_presentation_predictions"
     "test_run_cluster_parallelism"
     "test_run_parallel"
     "test_run_serial"
+    "test_selected_peptides_mhcflurry_matches_csv"
+    "test_selected_peptides_netmhcpan_affinity_close"
     "test_speed_allele_specific"
     "test_speed_pan_allele"
   ];
@@ -99,8 +99,8 @@ buildPythonPackage rec {
   meta = {
     description = "Peptide-MHC I binding affinity prediction";
     homepage = "https://github.com/openvax/mhcflurry";
-    changelog = "https://github.com/openvax/mhcflurry/releases/tag/v${version}";
+    changelog = "https://github.com/openvax/mhcflurry/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.asl20;
     maintainers = with lib.maintainers; [ samuela ];
   };
-}
+})
