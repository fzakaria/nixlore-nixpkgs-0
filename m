From: "Ho Seok Lee" <hoseoklee99@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.cooler: init at 0.10.4
Date: Mon, 19 Oct 2026 20:24:53 +0000
Message-ID: <576108.patch.733412cb271c@nixpkgs.nixlore.dev>
In-Reply-To: <576108@nixpkgs.nixlore.dev>
References: <576108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576108/commits/733412cb271cba872a8c1c349d5a627fcb3b153b
X-GitHub-Login: hoseok-lee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/cooler/default.nix         | 91 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 93 insertions(+)
 create mode 100644 pkgs/development/python-modules/cooler/default.nix

diff --git a/pkgs/development/python-modules/cooler/default.nix b/pkgs/development/python-modules/cooler/default.nix
new file mode 100644
index 000000000000..936d5932e576
--- /dev/null
+++ b/pkgs/development/python-modules/cooler/default.nix
@@ -0,0 +1,91 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  asciitree,
+  click,
+  cytoolz,
+  h5py,
+  multiprocess,
+  numpy,
+  pandas,
+  pyfaidx,
+  pyyaml,
+  scipy,
+  simplejson,
+
+  # tests
+  biopython,
+  dask,
+  hypothesis,
+  matplotlib,
+  pyarrow,
+  pytest-cov-stub,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "cooler";
+  version = "0.10.4";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "open2c";
+    repo = "cooler";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-eD7nJhYtikGc2OwSn5XQXQWT5u+04v6vBiWR2oiaOj0=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    asciitree
+    click
+    cytoolz
+    h5py
+    multiprocess
+    numpy
+    pandas
+    pyfaidx
+    pyyaml
+    scipy
+    simplejson
+  ];
+
+  nativeCheckInputs = [
+    biopython
+    dask
+    hypothesis
+    matplotlib
+    pyarrow
+    pytest-cov-stub
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Requires network access
+    "test_roundtrip"
+
+    # Requires ipytree, which is not packaged
+    "test_print_trees"
+  ];
+
+  pythonImportsCheck = [ "cooler" ];
+
+  meta = {
+    description = "Sparse binary format for genomic interaction matrices";
+    homepage = "https://github.com/open2c/cooler";
+    changelog = "https://github.com/open2c/cooler/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ hoseok-lee ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9caef2cbfdbd..4632122d5fb7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3695,6 +3695,8 @@ self: super: with self; {
 
   cookies = callPackage ../development/python-modules/cookies { };
 
+  cooler = callPackage ../development/python-modules/cooler { };
+
   coolname = callPackage ../development/python-modules/coolname { };
 
   coordinates = callPackage ../development/python-modules/coordinates { };
