From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.bittensor-wallet: drop
Date: Mon, 27 Jul 2026 17:56:30 +0000
Message-ID: <546372.patch.b57ec6cc858e@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372/commits/b57ec6cc858ede21532f12d79623b7238fed5acc
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bittensor-wallet/default.nix              | 87 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 89 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bittensor-wallet/default.nix

diff --git a/pkgs/development/python-modules/bittensor-wallet/default.nix b/pkgs/development/python-modules/bittensor-wallet/default.nix
deleted file mode 100644
index d6e04065d52c..000000000000
--- a/pkgs/development/python-modules/bittensor-wallet/default.nix
+++ /dev/null
@@ -1,87 +0,0 @@
-{
-  lib,
-  stdenv,
-  buildPythonPackage,
-  fetchFromGitHub,
-  rustPlatform,
-  pkg-config,
-  openssl,
-  libsodium,
-  libiconv,
-  pytestCheckHook,
-  ansible-vault,
-  setuptools,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "bittensor-wallet";
-  version = "4.1.0";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "latent-to";
-    repo = "btwallet";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-XjDldS3B3d9cR21M7HElqTAIyWjCdhSw1yBWHarVOcI=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-Dy9/yD/dT7cjKpM7S+h0iaXQUBnqYDMtQVZfIuaY1Ck=";
-  };
-
-  nativeBuildInputs = [
-    pkg-config
-  ]
-  ++ (with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ]);
-
-  buildInputs = [
-    openssl
-    libsodium
-  ]
-  ++ lib.optionals stdenv.hostPlatform.isDarwin [ libiconv ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    ansible-vault
-    setuptools
-  ];
-
-  # On darwin /tmp accesses are restricted inside the nix sandbox.
-  # mock_wallet is part of the installed package and used by downstream packages' tests,
-  # so it has to resolve a writable path at runtime.
-  postPatch = lib.optionalString stdenv.hostPlatform.isDarwin ''
-    substituteInPlace bittensor_wallet/mock/wallet_mock.py \
-      --replace-fail 'import os' $'import os\nimport tempfile' \
-      --replace-fail '"/tmp/mock_wallet"' 'tempfile.gettempdir() + "/mock_wallet"'
-  '';
-
-  preCheck = ''
-    # remove source package so tests import the installed Rust extension
-    rm -rf bittensor_wallet
-    # ansible-vault writes to HOME
-    export HOME=$(mktemp -d)
-  ''
-  + lib.optionalString stdenv.hostPlatform.isDarwin ''
-    walletTestPath=$(mktemp -d)
-    sed -i "s|/tmp/tests_wallets|$walletTestPath/tests_wallets|g" tests/test_wallet.py tests/test_keypair.py
-  '';
-
-  # test_common_calls.py requires bittensor, which depends on this package, which'd create a circular dependency
-  disabledTestPaths = [ "tests/test_common_calls.py" ];
-
-  pythonImportsCheck = [ "bittensor_wallet" ];
-
-  meta = {
-    description = "Bittensor wallet implementation";
-    homepage = "https://github.com/latent-to/btwallet";
-    changelog = "https://github.com/latent-to/btwallet/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kilyanni ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index c0e014126d98..a6c63d333b1f 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -132,6 +132,7 @@ mapAliases {
   bimmer-connected = throw "'bimmer-connected' was removed because BMW started blocking third parties"; # added 2026-03-30
   bip_utils = throw "'bip_utils' has been renamed to/replaced by 'bip-utils'"; # Converted to throw 2025-10-29
   bittensor-cli = throw "'bittensor-cli' was removed because 'bittensor' now provides btcli"; # Added 2026-07-26
+  bittensor-wallet = throw "'bittensor-wallet' was removed because 'bittensor' 11 absorbed it upstream"; # Added 2026-07-26
   bjoern = throw "'bjoern' has been removed, as the upstream repository was unmaintained and it was using libraries with severe security issues."; # Added 2025-09-01
   bkcharts = throw "'bkcharts' has been removed as the upstream repository was archived in 2018"; # added 2025-08-26
   BlinkStick = throw "'BlinkStick' has been renamed to/replaced by 'blinkstick'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8630058facc4..ff21a4499f89 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2445,8 +2445,6 @@ self: super: with self; {
 
   bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
 
-  bittensor-wallet = callPackage ../development/python-modules/bittensor-wallet { };
-
   bitvavo-aio = callPackage ../development/python-modules/bitvavo-aio { };
 
   bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
