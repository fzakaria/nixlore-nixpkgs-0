From: "Luna Nova" <git@lunnova.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.einops: disable scripts/ tests due to reported failures
Date: Mon, 25 Aug 2025 16:24:40 +0000
Message-ID: <436813.patch.bdd7ef230c07@nixpkgs.nixlore.dev>
In-Reply-To: <436813@nixpkgs.nixlore.dev>
References: <436813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/436813/commits/bdd7ef230c07b581d1075175951009da5bbe0162
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes #418240 python312Packages.einops: (check) notebook.py test failed from timeout
---
 pkgs/development/python-modules/einops/default.nix | 14 ++++----------
 1 file changed, 4 insertions(+), 10 deletions(-)

diff --git a/pkgs/development/python-modules/einops/default.nix b/pkgs/development/python-modules/einops/default.nix
index 24757c9268b4..b4048b660337 100644
--- a/pkgs/development/python-modules/einops/default.nix
+++ b/pkgs/development/python-modules/einops/default.nix
@@ -45,18 +45,12 @@ buildPythonPackage rec {
 
   pythonImportsCheck = [ "einops" ];
 
-  disabledTests = [
-    # Tests are failing as mxnet is not pulled-in
-    # https://github.com/NixOS/nixpkgs/issues/174872
-    "test_all_notebooks"
-    "test_dl_notebook_with_all_backends"
-    "test_backends_installed"
-    # depends on tensorflow, which is not available on Python 3.13
-    "test_notebook_2_with_all_backends"
+  disabledTestPaths = [
+    # skip folder with notebook samples that depend on large packages
+    # or accelerator access and have been unreliable
+    "scripts/"
   ];
 
-  disabledTestPaths = [ "einops/tests/test_layers.py" ];
-
   __darwinAllowLocalNetworking = true;
 
   meta = with lib; {
