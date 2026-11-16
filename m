From: "Willy" <jemand771@gmx.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.affine-gaps: follow upstream rename to affinegaps
Date: Mon, 16 Nov 2026 21:54:02 +0000
Message-ID: <589193.patch.ddab2dd70d19@nixpkgs.nixlore.dev>
In-Reply-To: <589193@nixpkgs.nixlore.dev>
References: <589193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589193/commits/ddab2dd70d19f323ba133482b3d32b0f99bbe3de
X-GitHub-Login: jemand771
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/affine-gaps/default.nix    | 49 -------------------
 .../python-modules/affinegaps/default.nix     | 49 +++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  4 +-
 4 files changed, 52 insertions(+), 51 deletions(-)
 delete mode 100644 pkgs/development/python-modules/affine-gaps/default.nix
 create mode 100644 pkgs/development/python-modules/affinegaps/default.nix

diff --git a/pkgs/development/python-modules/affine-gaps/default.nix b/pkgs/development/python-modules/affine-gaps/default.nix
deleted file mode 100644
index 1e1a93ae4c5c..000000000000
--- a/pkgs/development/python-modules/affine-gaps/default.nix
+++ /dev/null
@@ -1,49 +0,0 @@
-{
-  biopython,
-  buildPythonPackage,
-  colorama,
-  fetchFromGitHub,
-  hatchling,
-  lib,
-  numpy,
-  pytest-repeat,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "affine-gaps";
-  version = "0.2.5";
-  pyproject = true;
-
-  src = fetchFromGitHub {
-    owner = "unum-science";
-    repo = "AffineGaps";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-Nbm79gKuCMqcCWQCjk8O2bbnzXBvby6FB/YhzqeDIJw=";
-  };
-
-  build-system = [ hatchling ];
-
-  dependencies = [
-    colorama
-    numpy
-  ];
-
-  pythonImportsCheck = [ "affine_gaps" ];
-
-  nativeCheckInputs = [
-    biopython
-    pytest-repeat
-    pytestCheckHook
-  ];
-
-  enabledTestPaths = [ "test.py" ];
-
-  meta = {
-    changelog = "https://github.com/unum-science/AffineGaps/releases/tag/${finalAttrs.src.tag}";
-    homepage = "https://github.com/unum-science/AffineGaps";
-    license = lib.licenses.asl20;
-    mainProgram = "affine-gaps";
-    maintainers = [ lib.maintainers.dotlambda ];
-  };
-})
diff --git a/pkgs/development/python-modules/affinegaps/default.nix b/pkgs/development/python-modules/affinegaps/default.nix
new file mode 100644
index 000000000000..e39a464bac6d
--- /dev/null
+++ b/pkgs/development/python-modules/affinegaps/default.nix
@@ -0,0 +1,49 @@
+{
+  biopython,
+  buildPythonPackage,
+  colorama,
+  fetchFromGitHub,
+  hatchling,
+  lib,
+  numpy,
+  pytest-repeat,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "affinegaps";
+  version = "0.2.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "unum-science";
+    repo = "AffineGaps";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-Nbm79gKuCMqcCWQCjk8O2bbnzXBvby6FB/YhzqeDIJw=";
+  };
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    colorama
+    numpy
+  ];
+
+  pythonImportsCheck = [ "affinegaps" ];
+
+  nativeCheckInputs = [
+    biopython
+    pytest-repeat
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [ "test.py" ];
+
+  meta = {
+    changelog = "https://github.com/unum-science/AffineGaps/releases/tag/${finalAttrs.src.tag}";
+    homepage = "https://github.com/unum-science/AffineGaps";
+    license = lib.licenses.asl20;
+    mainProgram = "affinegaps";
+    maintainers = [ lib.maintainers.dotlambda ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 3947fab6dd62..d760c296947e 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -80,6 +80,7 @@ mapAliases {
   adbc-driver-bigquery = throw "'adbc-driver-bigquery' has been removed due to being archived upstream"; # added 2026-08-05
   adbc-driver-snowflake = throw "'adbc-driver-snowflake' has been removed due to being archived upstream"; # added 2026-08-05
   advocate = throw "'advocate' has been removed due to being archived upstream and unused"; # added 2026-07-01
+  affine-gaps = throw "'affine-gaps' has been renamed to 'affinegaps'"; # Added 2026-11-16
   ailment = throw "'ailment' has been merged into 'angr'"; # Added 2026-08-20
   aioinflux = throw "'aioinflux' was removed because it is abandoned upstream. For InfluxDB v2+ support, please use the official Python client library"; # Added 2026-01-15
   aiosasl = throw "'aiosasl' was removed because it is abandoned upstream and does not work on modern Python versions."; # Added 2026-06-28
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index e63f1f15e9b0..842b2d6127aa 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -140,10 +140,10 @@ self: super: with self; {
 
   affine = callPackage ../development/python-modules/affine { };
 
-  affine-gaps = callPackage ../development/python-modules/affine-gaps { };
-
   affinegap = callPackage ../development/python-modules/affinegap { };
 
+  affinegaps = callPackage ../development/python-modules/affinegaps { };
+
   afsapi = callPackage ../development/python-modules/afsapi { };
 
   agate = callPackage ../development/python-modules/agate { };
