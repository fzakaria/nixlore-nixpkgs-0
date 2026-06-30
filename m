From: =?utf-8?q?Jos=C3=A9_Luis_Lafuente?= <jl@lafuente.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.native-sparse-attention-pytorch: init at 0.2.3
Date: Tue, 30 Jun 2026 08:55:15 +0000
Message-ID: <536962.patch.9a82ffe0baf2@nixpkgs.nixlore.dev>
In-Reply-To: <536962@nixpkgs.nixlore.dev>
References: <536962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536962/commits/9a82ffe0baf28832c8e02ccf2e09dd2e722b89fa
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../default.nix                               | 74 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  4 +
 2 files changed, 78 insertions(+)
 create mode 100644 pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix

diff --git a/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix
new file mode 100644
index 000000000000..d543160c4ccb
--- /dev/null
+++ b/pkgs/development/python-modules/native-sparse-attention-pytorch/default.nix
@@ -0,0 +1,74 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  hatchling,
+  einops,
+  einx,
+  jaxtyping,
+  local-attention,
+  rotary-embedding-torch,
+  torch,
+  tqdm,
+  wandb,
+  pytest,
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
+  src = fetchPypi {
+    pname = "native_sparse_attention_pytorch";
+    inherit (finalAttrs) version;
+    hash = "sha256-e5SBu1LuVl1QmIaMc0UoXog0IkiRX/jj5i9/6UW+LaA=";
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
+  optional-dependencies = {
+    examples = [
+      tqdm
+      wandb
+    ];
+    test = [
+      pytest
+      tqdm
+    ];
+  };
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
+  enabledTestPaths = [ "tests/" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Native Sparse Attention";
+    homepage = "https://pypi.org/project/native-sparse-attention-pytorch";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ jlesquembre ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 81b1bd4dac5a..c39a176762de 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -11170,6 +11170,10 @@ self: super: with self; {
 
   natasha = callPackage ../development/python-modules/natasha { };
 
+  native-sparse-attention-pytorch =
+    callPackage ../development/python-modules/native-sparse-attention-pytorch
+      { };
+
   nats-py = callPackage ../development/python-modules/nats-py { };
 
   nats-python = callPackage ../development/python-modules/nats-python { };
