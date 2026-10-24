From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.fbpca: init at 1.0
Date: Sat, 24 Oct 2026 10:07:43 +0000
Message-ID: <578253.patch.194b861d58fb@nixpkgs.nixlore.dev>
In-Reply-To: <578253@nixpkgs.nixlore.dev>
References: <578253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578253/commits/194b861d58fbc087f39aa4f5316524490dad5b85
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/fbpca/default.nix          | 58 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 60 insertions(+)
 create mode 100644 pkgs/development/python-modules/fbpca/default.nix

diff --git a/pkgs/development/python-modules/fbpca/default.nix b/pkgs/development/python-modules/fbpca/default.nix
new file mode 100644
index 000000000000..667a7bb8e5fc
--- /dev/null
+++ b/pkgs/development/python-modules/fbpca/default.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  numpy,
+  scipy,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "fbpca";
+  version = "1.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  # The GitHub repository (archived) has no tags
+  src = fetchPypi {
+    inherit (finalAttrs) pname version;
+    hash = "sha256-FQZ3ZCR5Zj8xf9u14G2rP5hyHPcDG7SoQRPXpjHEctE=";
+  };
+
+  # Recent scipy versions keep the product of dia_matrix objects as a (non-subscriptable)
+  # dia_matrix in a test helper
+  postPatch = ''
+    substituteInPlace fbpca.py \
+      --replace-fail \
+        "A = A[np.random.permutation(m), :]" \
+        "A = A.tocsr()[np.random.permutation(m), :]"
+  '';
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    numpy
+    scipy
+  ];
+
+  pythonImportsCheck = [ "fbpca" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # The unittest test cases live in the module itself
+  enabledTestPaths = [ "fbpca.py" ];
+
+  meta = {
+    description = "Fast computations of PCA/SVD/eigendecompositions via randomized methods";
+    homepage = "https://github.com/facebookarchive/fbpca";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 3c5ababd40d5..638fb5101503 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6067,6 +6067,8 @@ self: super: with self; {
 
   favicon = callPackage ../development/python-modules/favicon { };
 
+  fbpca = callPackage ../development/python-modules/fbpca { };
+
   fe25519 = callPackage ../development/python-modules/fe25519 { };
 
   feather-format = callPackage ../development/python-modules/feather-format { };
