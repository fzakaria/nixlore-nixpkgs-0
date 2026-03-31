From: "Augustin Trancart" <augustin.trancart@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.async-tiff: init at 0.7.1
Date: Tue, 31 Mar 2026 14:26:18 +0000
Message-ID: <505365.patch.dbe04393a8fd@nixpkgs.nixlore.dev>
In-Reply-To: <505365@nixpkgs.nixlore.dev>
References: <505365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505365/commits/dbe04393a8fd50d17837990d911b4fc22a88a689
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/async-tiff/default.nix     | 93 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 95 insertions(+)
 create mode 100644 pkgs/development/python-modules/async-tiff/default.nix

diff --git a/pkgs/development/python-modules/async-tiff/default.nix b/pkgs/development/python-modules/async-tiff/default.nix
new file mode 100644
index 000000000000..b1291723dfdf
--- /dev/null
+++ b/pkgs/development/python-modules/async-tiff/default.nix
@@ -0,0 +1,93 @@
+{
+  # utils
+  buildPythonPackage,
+  fetchFromGitHub,
+  fetchpatch2,
+  lib,
+  rustPlatform,
+
+  # build and dependencies
+  llvmPackages,
+  maturin,
+  obspec,
+
+  # tests dependencies
+  pytestCheckHook,
+  numpy,
+  obstore,
+  pytest-asyncio,
+  rasterio,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "async-tiff";
+  version = "0.7.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "developmentseed";
+    repo = "async-tiff";
+    tag = "py-v${finalAttrs.version}";
+    hash = "sha256-o77iYqzBCloE5xgn0Sa6SWbrCMgnNuZwQ2MZ0wgtNew=";
+    fetchSubmodules = true;
+  };
+
+  patches = [
+    (fetchpatch2 {
+      url = "https://github.com/developmentseed/async-tiff/commit/c7db2fc693089f3326328cc59863f8a9a6dd1cb9.patch?full_index=1";
+      hash = "sha256-FsOZk8KZ3guqIoECYRsBQMEq8TrAQn9Z01NqUJAQOu8=";
+    })
+  ];
+
+  postPatch = ''
+    cd python
+  '';
+
+  buildSystem = [ maturin ];
+
+  buildInputs = [ llvmPackages.libclang ];
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    pname = finalAttrs.pname;
+    version = finalAttrs.version;
+    src = finalAttrs.src;
+    hash = "sha256-AKa4SsBYBCabMlYJqTcbHv9Z7ouqtiIEK0el/i/fo6I=";
+
+    preBuild = ''
+      cd python
+    '';
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+    rustPlatform.bindgenHook
+  ];
+
+  dependencies = [
+    obspec
+  ];
+
+  pythonImportsCheck = [ "async_tiff" ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  checkInputs = [
+    numpy
+    obstore
+    pytest-asyncio
+    rasterio
+  ];
+
+  disabledTests = [
+    # network access
+    "test_cog_s3"
+    "test_raise_typeerror_fetch_tile_striped_tiff"
+  ];
+
+  meta = {
+    description = "Async TIFF reader for Python";
+    homepage = "http://developmentseed.org/async-tiff/";
+    license = lib.licenses.mit;
+    teams = [ lib.teams.geospatial ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 922331fda58b..b0f810a11671 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -1122,6 +1122,8 @@ self: super: with self; {
 
   async-stagger = callPackage ../development/python-modules/async-stagger { };
 
+  async-tiff = callPackage ../development/python-modules/async-tiff { };
+
   async-timeout = callPackage ../development/python-modules/async-timeout { };
 
   async-tkinter-loop = callPackage ../development/python-modules/async-tkinter-loop { };
