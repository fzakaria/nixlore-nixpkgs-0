From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] python3Packages.parsnip-cif: rename from parsnip, per #532778
Date: Mon, 26 Oct 2026 20:35:30 +0000
Message-ID: <579385.patch.a92aaf39bc46@nixpkgs.nixlore.dev>
In-Reply-To: <579385@nixpkgs.nixlore.dev>
References: <579385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/579385/commits/a92aaf39bc468f292c16e3980c97df2665fbf80a
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

PR #532778 added `pythonMetadataCheckPhase`, which [raised][1] the mismatch
between upstream's GitHub repository name and the `project.name` they
use in their `pyproject.toml`. They started using `parsnip-cif` [long
ago][2], before the package was [added to nixpkgs][3].

[1]: https://hydra.nixos.org/build/350404512/step/1/log
[2]: https://github.com/glotzerlab/parsnip/commit/6eb4017f3c23efcf17eb867fa761ef02c1536244
[3]: https://github.com/NixOS/nixpkgs/commit/f1f6b55f192152809a8a0e991cc63c5871f49cc0
---
 .../python-modules/freud/default.nix          |  4 +-
 .../python-modules/parsnip-cif/default.nix    | 85 +++++++++++++++++++
 .../python-modules/parsnip/default.nix        | 85 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 +-
 5 files changed, 89 insertions(+), 88 deletions(-)
 create mode 100644 pkgs/development/python-modules/parsnip-cif/default.nix
 delete mode 100644 pkgs/development/python-modules/parsnip/default.nix

diff --git a/pkgs/development/python-modules/freud/default.nix b/pkgs/development/python-modules/freud/default.nix
index 6181840f24f8..9a1af6fff4cb 100644
--- a/pkgs/development/python-modules/freud/default.nix
+++ b/pkgs/development/python-modules/freud/default.nix
@@ -17,7 +17,7 @@
   onetbb,
 
   # dependencies
-  parsnip,
+  parsnip-cif,
   rowan,
   scipy,
 
@@ -69,7 +69,7 @@ buildPythonPackage (finalAttrs: {
 
   dependencies = [
     numpy
-    parsnip
+    parsnip-cif
     rowan
     scipy
   ];
diff --git a/pkgs/development/python-modules/parsnip-cif/default.nix b/pkgs/development/python-modules/parsnip-cif/default.nix
new file mode 100644
index 000000000000..71da78d62968
--- /dev/null
+++ b/pkgs/development/python-modules/parsnip-cif/default.nix
@@ -0,0 +1,85 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  more-itertools,
+  numpy,
+
+  # tests
+  ase,
+  gemmi,
+  gsd,
+  pycifrw,
+  pytest-doctestplus,
+  pytestCheckHook,
+  sympy,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "parsnip-cif";
+  version = "1.0.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "glotzerlab";
+    repo = "parsnip";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-27FEp+Z+Q4a2RR01YVmN7eUClpto8uUysp5mZWeKz7M=";
+  };
+
+  patches = [
+    # Numpy 2.5 compatibility, see: https://github.com/glotzerlab/parsnip/pull/245
+    (fetchpatch {
+      url = "https://github.com/glotzerlab/parsnip/commit/41a6bd6e42ea212203d5ce5864c687927b834586.patch";
+      includes = [
+        # Other files are changelog & credits
+        "parsnip/parsnip.py"
+      ];
+      hash = "sha256-Y91fITsPkmcct2tDsaHtNB8ct41IMtw1A+QnRwChc7k=";
+    })
+  ];
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    more-itertools
+    numpy
+  ];
+
+  nativeCheckInputs = [
+    ase
+    gemmi
+    gsd
+    pycifrw
+    pytest-doctestplus
+    pytestCheckHook
+    sympy
+  ];
+
+  pythonImportsCheck = [
+    "parsnip"
+  ];
+
+  disabledTestPaths = [
+    # Don't test docs
+    "doc/source/"
+  ];
+
+  meta = {
+    description = "Lightweight, performant library for parsing CIF files in Python";
+    homepage = "https://github.com/glotzerlab/parsnip";
+    changelog = "https://github.com/glotzerlab/parsnip/blob/${finalAttrs.src.tag}/changelog.rst";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ doronbehar ];
+  };
+})
diff --git a/pkgs/development/python-modules/parsnip/default.nix b/pkgs/development/python-modules/parsnip/default.nix
deleted file mode 100644
index ecba18084e7b..000000000000
--- a/pkgs/development/python-modules/parsnip/default.nix
+++ /dev/null
@@ -1,85 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  fetchpatch,
-
-  # build-system
-  setuptools,
-
-  # dependencies
-  more-itertools,
-  numpy,
-
-  # tests
-  ase,
-  gemmi,
-  gsd,
-  pycifrw,
-  pytest-doctestplus,
-  pytestCheckHook,
-  sympy,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "parsnip";
-  version = "1.0.0";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "glotzerlab";
-    repo = "parsnip";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-27FEp+Z+Q4a2RR01YVmN7eUClpto8uUysp5mZWeKz7M=";
-  };
-
-  patches = [
-    # Numpy 2.5 compatibility, see: https://github.com/glotzerlab/parsnip/pull/245
-    (fetchpatch {
-      url = "https://github.com/glotzerlab/parsnip/commit/41a6bd6e42ea212203d5ce5864c687927b834586.patch";
-      includes = [
-        # Other files are changelog & credits
-        "parsnip/parsnip.py"
-      ];
-      hash = "sha256-Y91fITsPkmcct2tDsaHtNB8ct41IMtw1A+QnRwChc7k=";
-    })
-  ];
-
-  build-system = [
-    setuptools
-  ];
-
-  dependencies = [
-    more-itertools
-    numpy
-  ];
-
-  nativeCheckInputs = [
-    ase
-    gemmi
-    gsd
-    pycifrw
-    pytest-doctestplus
-    pytestCheckHook
-    sympy
-  ];
-
-  pythonImportsCheck = [
-    "parsnip"
-  ];
-
-  disabledTestPaths = [
-    # Don't test docs
-    "doc/source/"
-  ];
-
-  meta = {
-    description = "Lightweight, performant library for parsing CIF files in Python";
-    homepage = "https://github.com/glotzerlab/parsnip";
-    changelog = "https://github.com/glotzerlab/parsnip/blob/${finalAttrs.src.tag}/changelog.rst";
-    license = lib.licenses.bsd3;
-    maintainers = with lib.maintainers; [ doronbehar ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 6f95a3eb1cd4..4daf2a74eb9c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -497,6 +497,7 @@ mapAliases {
   paramz = throw "'paramz' has been removed as it is incompatible with Numpy 2"; # added 2025-11-10
   paranoid-crypto = throw "'paranoid-crypto' has been removed because Google archived the unmaintained project."; # Added 2026-09-02
   parselmouth = praat-parselmouth; # added 2026-07-26
+  parsnip = parsnip-cif; # Added 2026-10-26
   password-entropy = warnAlias "'password-entropy' has been renamed to 'data-password-entropy'" data-password-entropy; # Added 2026-07-26
   PasteDeploy = throw "'PasteDeploy' has been renamed to/replaced by 'pastedeploy'"; # Converted to throw 2025-10-29
   patator = throw "'patator' has been removed as it was dependant on removed packages and broken"; # Added 2025-12-30
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index dccbfc02f446..744e4d5e27ba 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13335,7 +13335,7 @@ self: super: with self; {
 
   parsley = callPackage ../development/python-modules/parsley { };
 
-  parsnip = callPackage ../development/python-modules/parsnip { };
+  parsnip-cif = callPackage ../development/python-modules/parsnip-cif { };
 
   parso = callPackage ../development/python-modules/parso { };
 
