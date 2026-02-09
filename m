From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.ome-zarr-models: init at 1.5
Date: Mon, 09 Feb 2026 17:17:27 +0000
Message-ID: <488800.patch.b14041a1d9b4@nixpkgs.nixlore.dev>
In-Reply-To: <488800@nixpkgs.nixlore.dev>
References: <488800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488800/commits/b14041a1d9b4177a1babea811718753f0336dacf
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../ome-zarr-models/default.nix               | 94 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 96 insertions(+)
 create mode 100644 pkgs/development/python-modules/ome-zarr-models/default.nix

diff --git a/pkgs/development/python-modules/ome-zarr-models/default.nix b/pkgs/development/python-modules/ome-zarr-models/default.nix
new file mode 100644
index 000000000000..85adf56190ba
--- /dev/null
+++ b/pkgs/development/python-modules/ome-zarr-models/default.nix
@@ -0,0 +1,94 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonAtLeast,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  pydantic,
+  pydantic-zarr,
+  zarr,
+
+  # tests
+  aiohttp,
+  fsspec,
+  pytest-cov-stub,
+  pytest-vcr,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "ome-zarr-models";
+  version = "1.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ome-zarr-models";
+    repo = "ome-zarr-models-py";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-lEzYP4AcEV6EtE+E8yqNHJPIPJ0RwWtzm77fcdxYGYk=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    pydantic
+    pydantic-zarr
+    zarr
+  ];
+
+  pythonImportsCheck = [ "ome_zarr_models" ];
+
+  nativeCheckInputs = [
+    aiohttp
+    fsspec
+    pytest-cov-stub
+    pytest-vcr
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # Require internet connection
+    "test_bioformats2raw_get_image"
+    "test_load_remote_data"
+  ]
+  ++ lib.optionals (pythonAtLeast "3.14") [
+    # pydantic.errors.PydanticUserError: `Image` is not fully defined; you should define all
+    # referenced types, then call `Image.model_rebuild()`.
+    "test_datasets"
+    "test_example_hcs"
+    "test_from_zarr_ectopic_group"
+    "test_from_zarr_missing_array"
+    "test_global_transform"
+    "test_image"
+    "test_multiscale_group_ectopic_group"
+    "test_multiscale_group_missing_arrays"
+    "test_new_image"
+    "test_no_global_transform"
+    "test_non_existent_wells"
+    "test_non_existent_wells_from_zarr"
+    "test_well"
+
+    # RuntimeError: Could not successfully validate
+    # <Group file:///build/source/tests/data/examples/v04/hcs_example.ome.zarr> against any OME-Zarr
+    # group model
+    "test_cli_validate"
+    "test_load_ome_zarr_group"
+  ];
+
+  meta = {
+    description = "Minimal Python package for reading, writing and validating OME-Zarr (meta)data";
+    homepage = "https://ome-zarr-models-py.readthedocs.io/en/stable";
+    downloadPage = "https://github.com/ome-zarr-models/ome-zarr-models-py";
+    changelog = "https://github.com/ome-zarr-models/ome-zarr-models-py/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 61905b8100a9..b3b151ad0ab9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11231,6 +11231,8 @@ self: super: with self; {
 
   ome-zarr = callPackage ../development/python-modules/ome-zarr { };
 
+  ome-zarr-models = callPackage ../development/python-modules/ome-zarr-models { };
+
   omegaconf = callPackage ../development/python-modules/omegaconf { };
 
   omemo = callPackage ../development/python-modules/omemo { };
