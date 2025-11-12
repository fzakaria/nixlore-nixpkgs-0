From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] python3Packages.kagglehub: init at 0.3.13
Date: Wed, 12 Nov 2025 13:48:29 +0000
Message-ID: <460928.patch.0cb24530789b@nixpkgs.nixlore.dev>
In-Reply-To: <460928@nixpkgs.nixlore.dev>
References: <460928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460928/commits/0cb24530789bdd28a99360b89248102561864b72
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/kagglehub/default.nix      | 114 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 116 insertions(+)
 create mode 100644 pkgs/development/python-modules/kagglehub/default.nix

diff --git a/pkgs/development/python-modules/kagglehub/default.nix b/pkgs/development/python-modules/kagglehub/default.nix
new file mode 100644
index 000000000000..258e68c855b9
--- /dev/null
+++ b/pkgs/development/python-modules/kagglehub/default.nix
@@ -0,0 +1,114 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  packaging,
+  pyyaml,
+  requests,
+  tqdm,
+
+  # optional-dependencies
+  # hf-datasets
+  datasets,
+  kagglehub,
+  # pandas-datasets
+  pandas,
+  # polars-datasets
+  polars,
+  # signing
+  betterproto,
+  model-signing,
+  sigstore,
+
+  # tests
+  fastexcel,
+  flask,
+  flask-jwt-extended,
+  jwt,
+  openpyxl,
+  pytestCheckHook,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage rec {
+  pname = "kagglehub";
+  version = "0.3.13";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Kaggle";
+    repo = "kagglehub";
+    tag = "v${version}";
+    hash = "sha256-pwQZhNtps2wZeLlMMsX0M8t6qBuEdL3m/Kjf0Qdk0PM=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    packaging
+    pyyaml
+    requests
+    tqdm
+  ];
+
+  optional-dependencies = {
+    hf-datasets = [
+      datasets
+      kagglehub
+    ];
+    pandas-datasets = [
+      pandas
+    ];
+    polars-datasets = [
+      polars
+    ];
+    signing = [
+      betterproto
+      model-signing
+      sigstore
+    ];
+  };
+
+  pythonImportsCheck = [ "kagglehub" ];
+
+  nativeCheckInputs = [
+    datasets
+    fastexcel
+    flask
+    flask-jwt-extended
+    jwt
+    model-signing
+    openpyxl
+    polars
+    pytestCheckHook
+    writableTmpDirAsHomeHook
+  ]
+  ++ optional-dependencies.pandas-datasets;
+
+  disabledTestPaths = [
+    # Require internet access
+    "integration_tests/"
+  ];
+
+  disabledTests = [
+    # Requires internet access
+    "test_model_signing"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
+  meta = {
+    description = "Python library to access Kaggle resources";
+    homepage = "https://github.com/Kaggle/kagglehub";
+    changelog = "https://github.com/Kaggle/kagglehub/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index f4a9d9fa9642..3d2272df2645 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -7809,6 +7809,8 @@ self: super: with self; {
 
   kaggle = callPackage ../development/python-modules/kaggle { };
 
+  kagglehub = callPackage ../development/python-modules/kagglehub { };
+
   kahip = toPythonModule (
     pkgs.kahip.override {
       pythonSupport = true;
