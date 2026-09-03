From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Thu, 03 Sep 2026 23:02:25 +0000
Message-ID: <559690.patch.db4f4a243746@nixpkgs.nixlore.dev>
In-Reply-To: <559690@nixpkgs.nixlore.dev>
References: <559690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559690/commits/db4f4a2437465254303496450672a9361be0bb40
X-GitHub-Login: jherland
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Gaétan Lepage <gaetan@glepage.com>
Assisted-by: Claude Sonnet 4.6 <noreply@anthropic.com>
---
 .../default.nix                               | 76 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 80 insertions(+)
 create mode 100644 pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix

diff --git a/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix
new file mode 100644
index 000000000000..139011d498c9
--- /dev/null
+++ b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix
@@ -0,0 +1,76 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  hatchling,
+  einops,
+  einx,
+  jaxtyping,
+  local-attention,
+  rotary-embedding-torch,
+  torch,
+  tqdm,
+  pytestCheckHook,
+  nix-update-script,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "native-sparse-attention-pytorch";
+  version = "0.2.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "lucidrains";
+    repo = "native-sparse-attention-pytorch";
+    tag = finalAttrs.version;
+    hash = "sha256-ec9eMHKP67BiybrHympRAZgbtl6pFLFRbNilmzZyQw8=";
+  };
+
+  build-system = [
+    hatchling
+  ];
+
+  dependencies = [
+    einops
+    einx
+    jaxtyping
+    local-attention
+    rotary-embedding-torch
+    torch
+  ];
+
+  pythonImportsCheck = [
+    "native_sparse_attention_pytorch"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    tqdm
+  ];
+
+  disabledTestPaths = [
+    # The following fails with: RuntimeError: Found no NVIDIA driver on your system.
+    "test_flex_masks.py"
+    # The following fails on: assert torch.cuda.is_available()
+    "test_triton_nsa.py"
+  ];
+
+  passthru = {
+    gpuCheck = finalAttrs.finalPackage.overrideAttrs {
+      requiredSystemFeatures = [ "cuda" ];
+
+      # Run all tests, including the ones that need a GPU
+      disabledTestPaths = [ ];
+    };
+
+    updateScript = nix-update-script { };
+  };
+
+  meta = {
+    description = "Native Sparse Attention";
+    homepage = "https://github.com/lucidrains/native-sparse-attention-pytorch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jherland ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 6d3a3fb79ae8..877b00dc6d21 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11845,6 +11845,10 @@ self: super: with self; {
 
   natasha = callPackage ../development/python-modules/natasha { };
 
+  native-sparse-attention-pytorch =
+    callPackage ../development/python-modules/native-sparse-attention-pytorch
+      { };
+
   nats-py = callPackage ../development/python-modules/nats-py { };
 
   nats-python = callPackage ../development/python-modules/nats-python { };
