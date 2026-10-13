From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.nvidia-resiliency-ext: init at 0.7.0
Date: Tue, 13 Oct 2026 14:37:22 +0000
Message-ID: <573615.patch.d55dd111866a@nixpkgs.nixlore.dev>
In-Reply-To: <573615@nixpkgs.nixlore.dev>
References: <573615@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573615/commits/d55dd111866af483656ab556e5931466f68020bb
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../nvidia-resiliency-ext/default.nix         | 115 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 117 insertions(+)
 create mode 100644 pkgs/development/python-modules/nvidia-resiliency-ext/default.nix

diff --git a/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
new file mode 100644
index 000000000000..1d2010d94106
--- /dev/null
+++ b/pkgs/development/python-modules/nvidia-resiliency-ext/default.nix
@@ -0,0 +1,115 @@
+{
+  lib,
+  config,
+  buildPythonPackage,
+  cudaPackages,
+  fetchFromGitHub,
+
+  # build-system
+  grpcio-tools,
+  poetry-core,
+  poetry-dynamic-versioning,
+  pybind11,
+  setuptools,
+
+  # dependencies
+  defusedxml,
+  fastapi,
+  grpcio,
+  httpx,
+  numpy,
+  nvidia-ml-py,
+  packaging,
+  protobuf,
+  psutil,
+  pydantic,
+  pydantic-settings,
+  pyyaml,
+  slowapi,
+  torch,
+  uvicorn,
+
+  # optional-dependencies
+  mcp,
+  setproctitle,
+  slack-bolt,
+  slack-sdk,
+
+  # tests
+  pytestCheckHook,
+
+  cudaSupport ? config.cudaSupport,
+}:
+
+buildPythonPackage.override { stdenv = cudaPackages.backendStdenv; } (finalAttrs: {
+  pname = "nvidia-resiliency-ext";
+  version = "0.7.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "NVIDIA";
+    repo = "nvidia-resiliency-ext";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-sQcmZP6oPVf6uty+M7FNJi8nhqY/r2HFAH787jzRwik=";
+  };
+
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        "grpcio-tools>=1.76.0,<1.77.0" \
+        "grpcio-tools"
+  '';
+
+  build-system = [
+    grpcio-tools
+    poetry-core
+    poetry-dynamic-versioning
+    pybind11
+    setuptools
+  ];
+
+  dependencies = [
+    defusedxml
+    fastapi
+    grpcio
+    grpcio-tools
+    httpx
+    numpy
+    nvidia-ml-py
+    packaging
+    protobuf
+    psutil
+    pydantic
+    pydantic-settings
+    pyyaml
+    slowapi
+    torch
+    uvicorn
+  ];
+
+  optional-dependencies = {
+    attribution = [
+      mcp
+      setproctitle
+      slack-bolt
+      slack-sdk
+    ];
+  };
+
+  pythonImportsCheck = [ "nvidia_resiliency_ext" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  meta = {
+    description = "Python package for framework developers and users to implement fault-tolerant features";
+    homepage = "https://github.com/NVIDIA/nvidia-resiliency-ext";
+    changelog = "https://github.com/NVIDIA/nvidia-resiliency-ext/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    teams = [ lib.teams.cuda ];
+    broken = !cudaSupport;
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9492e8b4550b..c3553a2e4348 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -12373,6 +12373,8 @@ self: super: with self; {
 
   nvidia-ml-py = callPackage ../development/python-modules/nvidia-ml-py { };
 
+  nvidia-resiliency-ext = callPackage ../development/python-modules/nvidia-resiliency-ext { };
+
   nvmath-python = callPackage ../development/python-modules/nvmath-python { };
 
   nwdiag = callPackage ../development/python-modules/nwdiag { };
