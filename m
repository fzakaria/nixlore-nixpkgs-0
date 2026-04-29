From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bittensor-drand: init at 1.3.0
Date: Wed, 29 Apr 2026 06:05:01 +0000
Message-ID: <514654.patch.6c88fc3e3a76@nixpkgs.nixlore.dev>
In-Reply-To: <514654@nixpkgs.nixlore.dev>
References: <514654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514654/commits/6c88fc3e3a769edd948d1227360e49474ff43331
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bittensor-drand/default.nix               | 63 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 65 insertions(+)
 create mode 100644 pkgs/development/python-modules/bittensor-drand/default.nix

diff --git a/pkgs/development/python-modules/bittensor-drand/default.nix b/pkgs/development/python-modules/bittensor-drand/default.nix
new file mode 100644
index 000000000000..c875e79df9dd
--- /dev/null
+++ b/pkgs/development/python-modules/bittensor-drand/default.nix
@@ -0,0 +1,63 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bittensor-drand";
+  version = "1.3.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "bittensor-drand";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-0GizpmKGWbDjWCIAF1kPdz2sjn8B/e0qSIHmDqlDzZc=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-JasDf3qXzB6ddp1NjC+xtozsggwyk2nQbRw/Lbt02Kg=";
+  };
+
+  nativeBuildInputs = with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ];
+
+  nativeCheckInputs = [ pytestCheckHook ];
+
+  # remove source package so tests import the installed Rust extension, not the stub __init__.py
+  preCheck = ''
+    rm -rf bittensor_drand
+  '';
+
+  # All tests in test_commit_reveal.py and most in test_all_functions.py call
+  # the live drand network beacon, which is unavailable in the build sandbox.
+  disabledTests = [
+    "test_get_latest_round"
+    "test_encrypt_and_decrypt"
+    "test_encrypt_at_round_and_decrypt"
+    "test_get_signature_for_round"
+    "test_decrypt_with_signature"
+    "test_batch_decryption_optimization"
+    "test_get_encrypted_commitment"
+    "test_get_encrypted_commit"
+    "test_get_encrypted_commits"
+  ];
+
+  pythonImportsCheck = [ "bittensor_drand" ];
+
+  meta = {
+    description = "Bittensor drand integration for commit-reveal";
+    homepage = "https://github.com/latent-to/bittensor-drand";
+    changelog = "https://github.com/latent-to/bittensor-drand/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 770ef1bcca24..ed21c56f783f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2110,6 +2110,8 @@ self: super: with self; {
 
   bitstruct = callPackage ../development/python-modules/bitstruct { };
 
+  bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
+
   bitvavo-aio = callPackage ../development/python-modules/bitvavo-aio { };
 
   bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
