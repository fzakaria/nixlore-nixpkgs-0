From: "Guilhem Saurel" <guilhem.saurel@laas.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.torchrunx: init at 0.4.0
Date: Tue, 15 Sep 2026 20:35:09 +0000
Message-ID: <563697.patch.81a1e390d248@nixpkgs.nixlore.dev>
In-Reply-To: <563697@nixpkgs.nixlore.dev>
References: <563697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/563697/commits/81a1e390d24882ce5253cafe9b86b26507512688
X-GitHub-Login: nim65s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/torchrunx/default.nix      | 71 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 73 insertions(+)
 create mode 100644 pkgs/development/python-modules/torchrunx/default.nix

diff --git a/pkgs/development/python-modules/torchrunx/default.nix b/pkgs/development/python-modules/torchrunx/default.nix
new file mode 100644
index 000000000000..847cb156aaad
--- /dev/null
+++ b/pkgs/development/python-modules/torchrunx/default.nix
@@ -0,0 +1,71 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  uv-build,
+  cloudpickle,
+  fabric,
+  numpy,
+  torch,
+  nix-update-script,
+  pytestCheckHook,
+  submitit,
+  transformers,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "torchrunx";
+  version = "0.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "apoorvkh";
+    repo = "torchrunx";
+    tag = finalAttrs.version;
+    hash = "sha256-cb9X65rnacgB59NdjEVpReFZD1wvC9GWmE0BULnCTow=";
+  };
+
+  build-system = [
+    uv-build
+  ];
+
+  dependencies = [
+    cloudpickle
+    fabric
+    numpy
+    torch
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  checkInputs = [
+    submitit
+    transformers
+  ];
+
+  pythonImportsCheck = [
+    "torchrunx"
+  ];
+
+  disabledTests = [
+    # RuntimeError: Not in a SLURM job
+    "test_launch"
+    # RuntimeError: Could not detect "srun", are you indeed on a slurm cluster?
+    "test_submitit"
+    #  RuntimeError: workers_per_host="gpu", but no GPUs detected on: ['localhost'].
+    "test_distributed_train"
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Easily run PyTorch on multiple GPUs & machines";
+    homepage = "https://github.com/apoorvkh/torchrunx";
+    changelog = "https://github.com/apoorvkh/torchrunx/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.gpl3Only;
+    maintainers = with lib.maintainers; [ nim65s ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0e93e2dfef94..0c345ea93905 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -20962,6 +20962,8 @@ self: super: with self; {
 
   torchrl = callPackage ../development/python-modules/torchrl { };
 
+  torchrunx = callPackage ../development/python-modules/torchrunx { };
+
   torchsde = callPackage ../development/python-modules/torchsde { };
 
   torchsnapshot = callPackage ../development/python-modules/torchsnapshot { };
