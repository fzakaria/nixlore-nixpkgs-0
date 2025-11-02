From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.botorch: 0.15.1 -> 0.16.0
Date: Sun, 02 Nov 2025 18:00:57 +0000
Message-ID: <457864.patch.eb8f297921a8@nixpkgs.nixlore.dev>
In-Reply-To: <457864@nixpkgs.nixlore.dev>
References: <457864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457864/commits/eb8f297921a826a22e80cb0d0f6c7ce404829118
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pytorch/botorch/compare/v0.15.1...v0.16.0

Changelog: https://github.com/pytorch/botorch/blob/v0.16.0/CHANGELOG.md
---
 .../python-modules/botorch/default.nix          | 17 +++++++++++++----
 1 file changed, 13 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/botorch/default.nix b/pkgs/development/python-modules/botorch/default.nix
index f2b60e3b4a26..5cebb2e1e14e 100644
--- a/pkgs/development/python-modules/botorch/default.nix
+++ b/pkgs/development/python-modules/botorch/default.nix
@@ -15,7 +15,9 @@
   pyre-extensions,
   pyro-ppl,
   scipy,
+  threadpoolctl,
   torch,
+  typing-extensions,
 
   # optional-dependencies
   pymoo,
@@ -27,14 +29,14 @@
 
 buildPythonPackage rec {
   pname = "botorch";
-  version = "0.15.1";
+  version = "0.16.0";
   pyproject = true;
 
   src = fetchFromGitHub {
-    owner = "pytorch";
+    owner = "meta-pytorch";
     repo = "botorch";
     tag = "v${version}";
-    hash = "sha256-6hAsKIlwycZtLZn1vkcu4fR85uACA4FSkT5e/wos17A=";
+    hash = "sha256-XpcmWJcKaIxrM79MgjG7IF/DphTH402iltlh8ISeZ64=";
   };
 
   build-system = [
@@ -49,7 +51,9 @@ buildPythonPackage rec {
     pyre-extensions
     pyro-ppl
     scipy
+    threadpoolctl
     torch
+    typing-extensions
   ];
 
   optional-dependencies = {
@@ -62,6 +66,11 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
+  disabledTestPaths = [
+    # Requires unpackaged pfns
+    "test_community/models/test_prior_fitted_network.py"
+  ];
+
   disabledTests = [
     "test_all_cases_covered"
 
@@ -93,7 +102,7 @@ buildPythonPackage rec {
   requiredSystemFeatures = [ "big-parallel" ];
 
   meta = {
-    changelog = "https://github.com/pytorch/botorch/blob/${src.tag}/CHANGELOG.md";
+    changelog = "https://github.com/meta-pytorch/botorch/blob/${src.tag}/CHANGELOG.md";
     description = "Bayesian Optimization in PyTorch";
     homepage = "https://botorch.org";
     license = lib.licenses.mit;
