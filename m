From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stac-validator: 3.11.0 -> 4.1.0
Date: Mon, 06 Apr 2026 13:13:17 +0000
Message-ID: <507268.patch.8f4891f69a82@nixpkgs.nixlore.dev>
In-Reply-To: <507268@nixpkgs.nixlore.dev>
References: <507268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/507268/commits/8f4891f69a82cacfa51a79891ad5507d4250998a
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/st/stac-validator/package.nix    | 40 ---------------
 .../python-modules/stac-validator/default.nix | 49 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 pkgs/top-level/python-packages.nix            |  2 +
 4 files changed, 53 insertions(+), 40 deletions(-)
 delete mode 100644 pkgs/by-name/st/stac-validator/package.nix
 create mode 100644 pkgs/development/python-modules/stac-validator/default.nix

diff --git a/pkgs/by-name/st/stac-validator/package.nix b/pkgs/by-name/st/stac-validator/package.nix
deleted file mode 100644
index 505c789eff0e..000000000000
--- a/pkgs/by-name/st/stac-validator/package.nix
+++ /dev/null
@@ -1,40 +0,0 @@
-{
-  lib,
-  fetchFromGitHub,
-  python3Packages,
-}:
-
-python3Packages.buildPythonPackage rec {
-  pname = "stac-validator";
-  version = "3.11.0";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "stac-utils";
-    repo = "stac-validator";
-    tag = "v${version}";
-    hash = "sha256-5wcnEdk8+/stdJVQ97Me/+H3GrS7DA+Nd0OQtPEXDl4=";
-  };
-
-  build-system = [ python3Packages.setuptools ];
-
-  pythonRelaxDeps = [
-    "click"
-  ];
-
-  dependencies = with python3Packages; [
-    click
-    jsonschema
-    pyyaml
-    requests
-  ];
-
-  pythonImportsCheck = [ "stac_validator" ];
-
-  meta = {
-    description = "Validator for the SpatioTemporal Asset Catalog (STAC) specification";
-    homepage = "https://github.com/stac-utils/stac-validator";
-    license = lib.licenses.asl20;
-    teams = [ lib.teams.geospatial ];
-  };
-}
diff --git a/pkgs/development/python-modules/stac-validator/default.nix b/pkgs/development/python-modules/stac-validator/default.nix
new file mode 100644
index 000000000000..1af6890b0e3e
--- /dev/null
+++ b/pkgs/development/python-modules/stac-validator/default.nix
@@ -0,0 +1,49 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+
+  # build systems
+  setuptools,
+  # runtime deps
+  click,
+  jsonschema,
+  pyyaml,
+  requests,
+  tqdm,
+}:
+buildPythonPackage rec {
+  pname = "stac-validator";
+  version = "4.1.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "stac-utils";
+    repo = "stac-validator";
+    tag = "v${version}";
+    hash = "sha256-qO1DRYpPn+zarHTj2mZQ2LJ2uhmS1bax6Yxy035ZEUA=";
+  };
+
+  build-system = [ setuptools ];
+
+  pythonRelaxDeps = [
+    "click"
+  ];
+
+  dependencies = [
+    click
+    jsonschema
+    pyyaml
+    requests
+    tqdm
+  ];
+
+  pythonImportsCheck = [ "stac_validator" ];
+
+  meta = {
+    description = "Validator for the SpatioTemporal Asset Catalog (STAC) specification";
+    homepage = "https://github.com/stac-utils/stac-validator";
+    license = lib.licenses.asl20;
+    teams = [ lib.teams.geospatial ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0c6306892b86..17c98ce43265 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1636,6 +1636,8 @@ with pkgs;
     haskellPackages.generateOptparseApplicativeCompletions [ "cabal2nix" ] haskellPackages.cabal2nix
   );
 
+  stac-validator = with python3Packages; toPythonApplication stac-validator;
+
   stack2nix =
     with haskell.lib;
     overrideCabal (justStaticExecutables haskellPackages.stack2nix) (_: {
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2f8c149f03c9..eaf96e4fdd3e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18468,6 +18468,8 @@ self: super: with self; {
 
   stable-baselines3 = callPackage ../development/python-modules/stable-baselines3 { };
 
+  stac-validator = callPackage ../development/python-modules/stac-validator { };
+
   stack-data = callPackage ../development/python-modules/stack-data { };
 
   stackprinter = callPackage ../development/python-modules/stackprinter { };
