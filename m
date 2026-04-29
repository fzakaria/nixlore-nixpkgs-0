From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bt-decode: init at 0.8.0
Date: Wed, 29 Apr 2026 04:51:22 +0000
Message-ID: <514642.patch.d31862feaf8e@nixpkgs.nixlore.dev>
In-Reply-To: <514642@nixpkgs.nixlore.dev>
References: <514642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514642/commits/d31862feaf8eee718b1c0b9b04b34d1b3d4581d8
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bt-decode/default.nix      | 57 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 59 insertions(+)
 create mode 100644 pkgs/development/python-modules/bt-decode/default.nix

diff --git a/pkgs/development/python-modules/bt-decode/default.nix b/pkgs/development/python-modules/bt-decode/default.nix
new file mode 100644
index 000000000000..94a4714a1bc0
--- /dev/null
+++ b/pkgs/development/python-modules/bt-decode/default.nix
@@ -0,0 +1,57 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  toml,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bt-decode";
+  version = "0.8.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "bt-decode";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-jpCnYKoTVq2NCxE1vZhJzSagXtx43efDSdA5jWsZ95k=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-qj4S1104HaFs6JePwgBjAI/4z7aH71Wq9CDvnSxlXmM=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  dependencies = [ toml ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # these tests compare against bittensor, which is not in nixpkgs
+  disabledTestPaths = [
+    "tests/test_decode_delegate_info.py"
+    "tests/test_decode_neurons.py"
+    "tests/test_decode_stake_info.py"
+    "tests/test_decode_subnet_hyp.py"
+    "tests/test_decode_subnet_info.py"
+  ];
+
+  pythonImportsCheck = [ "bt_decode" ];
+
+  meta = {
+    description = "Fast SCALE decoding of Bittensor data structures";
+    longDescription = "A python wrapper around the rust scale-codec crate for fast scale-decoding of Bittensor data structures.";
+    homepage = "https://github.com/latent-to/bt-decode";
+    changelog = "https://github.com/latent-to/bt-decode/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d66783552dc8..99b42143303e 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2343,6 +2343,8 @@ self: super: with self; {
 
   bsuite = callPackage ../development/python-modules/bsuite { };
 
+  bt-decode = callPackage ../development/python-modules/bt-decode { };
+
   bt-proximity = callPackage ../development/python-modules/bt-proximity { };
 
   btchip-python = callPackage ../development/python-modules/btchip-python { };
