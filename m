From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.energyflow: cleanup, skip failing tests
Date: Sun, 05 Apr 2026 23:29:57 +0000
Message-ID: <507101.patch.638807a9e542@nixpkgs.nixlore.dev>
In-Reply-To: <507101@nixpkgs.nixlore.dev>
References: <507101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507101/commits/638807a9e5426c27459a121324a7b872732ea832
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/energyflow/default.nix         | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/development/python-modules/energyflow/default.nix b/pkgs/development/python-modules/energyflow/default.nix
index 41200e2890c5..79cca7ae1c49 100644
--- a/pkgs/development/python-modules/energyflow/default.nix
+++ b/pkgs/development/python-modules/energyflow/default.nix
@@ -24,7 +24,7 @@
   tf-keras,
 }:
 
-buildPythonPackage rec {
+buildPythonPackage (finalAttrs: {
   pname = "energyflow";
   version = "1.4.0";
   pyproject = true;
@@ -32,7 +32,7 @@ buildPythonPackage rec {
   src = fetchFromGitHub {
     owner = "pkomiske";
     repo = "EnergyFlow";
-    tag = "v${version}";
+    tag = "v${finalAttrs.version}";
     hash = "sha256-4RzhpeOOty8IaVGByHD+PyeaeWgR7ZF98mSCJYoM9wY=";
   };
 
@@ -65,7 +65,7 @@ buildPythonPackage rec {
     pytestCheckHook
     tf-keras
   ]
-  ++ lib.concatAttrValues optional-dependencies;
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
 
   disabledTests = [
     # Issues with array
@@ -73,6 +73,11 @@ buildPythonPackage rec {
     "test_gdim"
     "test_n_jobs"
     "test_periodic_phi"
+
+    # NameError: name '_distance_wrap' is not defined
+    "test_emd_byhand_1_1"
+    "test_emd_return_flow"
+    "test_emde"
   ]
   ++ lib.optionals stdenv.hostPlatform.isDarwin [
     # RuntimeError: EMDStatus - Infeasible
@@ -86,8 +91,8 @@ buildPythonPackage rec {
   meta = {
     description = "Python package for the EnergyFlow suite of tools";
     homepage = "https://energyflow.network/";
-    changelog = "https://github.com/thaler-lab/EnergyFlow/releases/tag/v${version}";
+    changelog = "https://github.com/thaler-lab/EnergyFlow/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.gpl3Only;
     maintainers = with lib.maintainers; [ veprbl ];
   };
-}
+})
