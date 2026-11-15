From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.torch-remat: init at 0.2.2
Date: Sun, 15 Nov 2026 14:51:21 +0000
Message-ID: <588619.patch.7b45c53b60a6@nixpkgs.nixlore.dev>
In-Reply-To: <588619@nixpkgs.nixlore.dev>
References: <588619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588619/commits/7b45c53b60a6efb58a7766266e6dfc45e2bfe93c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/torch-remat/default.nix    | 64 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 66 insertions(+)
 create mode 100644 pkgs/development/python-modules/torch-remat/default.nix

diff --git a/pkgs/development/python-modules/torch-remat/default.nix b/pkgs/development/python-modules/torch-remat/default.nix
new file mode 100644
index 000000000000..611031081eb4
--- /dev/null
+++ b/pkgs/development/python-modules/torch-remat/default.nix
@@ -0,0 +1,64 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  setuptools,
+
+  # dependencies
+  torch,
+
+  # tests
+  expecttest,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torch-remat";
+  version = "0.2.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "meta-pytorch";
+    repo = "remat";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-bUonwvGPaCJ29YxokoCTn8zSxcAxmxyQMeFtoAhC99s=";
+  };
+
+  # The version was not bumped in pyproject.toml for the v0.2.2 tag
+  postPatch = ''
+    substituteInPlace pyproject.toml \
+      --replace-fail \
+        'version = "0.2.0"' \
+        'version = "${finalAttrs.version}"'
+  '';
+
+  build-system = [
+    setuptools
+  ];
+
+  dependencies = [
+    torch
+  ];
+
+  pythonImportsCheck = [ "torch_remat" ];
+
+  nativeCheckInputs = [
+    expecttest
+    pytestCheckHook
+  ];
+
+  disabledTests = [
+    # AttributeError: module 'torch._C' has no attribute '_cuda_memorySnapshot'
+    "test_fetch_is_memoized_until_refresh_or_clear"
+  ];
+
+  meta = {
+    description = "Explicit activation rematerialization helpers for PyTorch";
+    homepage = "https://github.com/meta-pytorch/remat";
+    changelog = "https://github.com/meta-pytorch/remat/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.bsd3;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 443623d6b5db..05f632035787 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -21205,6 +21205,8 @@ self: super: with self; {
 
   torch-pitch-shift = callPackage ../development/python-modules/torch-pitch-shift { };
 
+  torch-remat = callPackage ../development/python-modules/torch-remat { };
+
   torch-tb-profiler = callPackage ../development/python-modules/torch-tb-profiler/default.nix { };
 
   torch-tensorrt = callPackage ../development/python-modules/torch-tensorrt {
