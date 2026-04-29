From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.bittensor-wallet: init at 4.0.1
Date: Wed, 29 Apr 2026 06:15:39 +0000
Message-ID: <514657.patch.c69ad2f5bc2b@nixpkgs.nixlore.dev>
In-Reply-To: <514657@nixpkgs.nixlore.dev>
References: <514657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514657/commits/c69ad2f5bc2b03d5e218cab105a3126b7b3e472e
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bittensor-wallet/default.nix              | 87 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 89 insertions(+)
 create mode 100644 pkgs/development/python-modules/bittensor-wallet/default.nix

diff --git a/pkgs/development/python-modules/bittensor-wallet/default.nix b/pkgs/development/python-modules/bittensor-wallet/default.nix
new file mode 100644
index 000000000000..ea8f04d4356e
--- /dev/null
+++ b/pkgs/development/python-modules/bittensor-wallet/default.nix
@@ -0,0 +1,87 @@
+{
+  lib,
+  stdenv,
+  buildPythonPackage,
+  fetchFromGitHub,
+  rustPlatform,
+  pkg-config,
+  openssl,
+  libsodium,
+  libiconv,
+  pytestCheckHook,
+  ansible-vault-rw,
+  setuptools,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bittensor-wallet";
+  version = "4.0.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "btwallet";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-L774RPoasixvW+0Z4WuJ6eLuazLQscckRU++VCAiFug=";
+  };
+
+  cargoDeps = rustPlatform.fetchCargoVendor {
+    inherit (finalAttrs) pname version src;
+    hash = "sha256-ETr7XhSmUTqtWDGzJMq5ijaLL8+tqmLJa/ngmzwWiFg=";
+  };
+
+  nativeBuildInputs = [
+    pkg-config
+  ]
+  ++ (with rustPlatform; [
+    cargoSetupHook
+    maturinBuildHook
+  ]);
+
+  buildInputs = [
+    openssl
+    libsodium
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    ansible-vault-rw
+    setuptools
+  ];
+
+  # On darwin /tmp accesses are restricted inside the nix sandbox.
+  # mock_wallet is part of the installed package and used by downstream packages' tests,
+  # so it has to resolve a writable path at runtime.
+  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
+    substituteInPlace bittensor_wallet/mock/wallet_mock.py \
+      --replace-fail 'import os' $'import os\nimport tempfile' \
+      --replace-fail '"/tmp/mock_wallet"' 'tempfile.gettempdir() + "/mock_wallet"'
+  '';
+
+  preCheck = ''
+    # remove source package so tests import the installed Rust extension
+    rm -rf bittensor_wallet
+    # ansible-vault writes to HOME
+    export HOME=$(mktemp -d)
+  ''
+  + lib.optionalString stdenv.hostPlatform.isDarwin ''
+    walletTestPath=$(mktemp -d)
+    sed -i "s|/tmp/tests_wallets|$walletTestPath/tests_wallets|g" tests/test_wallet.py tests/test_keypair.py
+  '';
+
+  # test_common_calls.py requires bittensor, which depends on this package, which'd create a circular dependency
+  disabledTestPaths = [ "tests/test_common_calls.py" ];
+
+  pythonImportsCheck = [ "bittensor_wallet" ];
+
+  meta = {
+    description = "Bittensor wallet implementation";
+    homepage = "https://github.com/latent-to/btwallet";
+    changelog = "https://github.com/latent-to/btwallet/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilyanni ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 4e65749da218..22cc875749b7 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2122,6 +2122,8 @@ self: super: with self; {
 
   bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
 
+  bittensor-wallet = callPackage ../development/python-modules/bittensor-wallet { };
+
   bitvavo-aio = callPackage ../development/python-modules/bitvavo-aio { };
 
   bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
