From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.pydantic-zarr: init at 0.9.1
Date: Mon, 09 Feb 2026 17:17:26 +0000
Message-ID: <488800.patch.8773b4db6a73@nixpkgs.nixlore.dev>
In-Reply-To: <488800@nixpkgs.nixlore.dev>
References: <488800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/488800/commits/8773b4db6a73d54e24e7e3580faf96a0b21b69ef
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pydantic-zarr/default.nix  | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/pydantic-zarr/default.nix

diff --git a/pkgs/development/python-modules/pydantic-zarr/default.nix b/pkgs/development/python-modules/pydantic-zarr/default.nix
new file mode 100644
index 000000000000..91e8ca9f312a
--- /dev/null
+++ b/pkgs/development/python-modules/pydantic-zarr/default.nix
@@ -0,0 +1,64 @@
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
+  numpy,
+  packaging,
+  pydantic,
+
+  # tests
+  dask,
+  pytest-examples,
+  pytestCheckHook,
+  xarray,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "pydantic-zarr";
+  version = "0.9.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "zarr-developers";
+    repo = "pydantic-zarr";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rgtRN3EXSORa2g2a4aCZacCDLeWM6BosZe5XR0Pg6pU=";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    numpy
+    packaging
+    pydantic
+  ];
+
+  pythonImportsCheck = [ "pydantic_zarr" ];
+
+  nativeCheckInputs = [
+    dask
+    pytest-examples
+    pytestCheckHook
+    xarray
+  ];
+
+  meta = {
+    description = "Pydantic models for Zarr";
+    homepage = "https://github.com/zarr-developers/pydantic-zarr";
+    changelog = "https://github.com/zarr-developers/pydantic-zarr/releases/tag/${finalAttrs.src.tag}";
+    license = with lib.licenses; [
+      bsd3
+      mit
+    ];
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ba53cbfaf701..61905b8100a9 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -13312,6 +13312,8 @@ self: super: with self; {
 
   pydantic-settings = callPackage ../development/python-modules/pydantic-settings { };
 
+  pydantic-zarr = callPackage ../development/python-modules/pydantic-zarr { };
+
   pydantic_1 = callPackage ../development/python-modules/pydantic/1.nix { };
 
   pydash = callPackage ../development/python-modules/pydash { };
