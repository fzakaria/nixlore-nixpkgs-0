From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.bittensor-drand: drop
Date: Mon, 27 Jul 2026 17:56:31 +0000
Message-ID: <546372.patch.5a683af5fafc@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372/commits/5a683af5fafc103489902fd5b5ccc634be6379af
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../bittensor-drand/default.nix               | 63 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 65 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bittensor-drand/default.nix

diff --git a/pkgs/development/python-modules/bittensor-drand/default.nix b/pkgs/development/python-modules/bittensor-drand/default.nix
deleted file mode 100644
index 31423cd98558..000000000000
--- a/pkgs/development/python-modules/bittensor-drand/default.nix
+++ /dev/null
@@ -1,63 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  rustPlatform,
-  pytestCheckHook,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "bittensor-drand";
-  version = "2.0.0";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "latent-to";
-    repo = "bittensor-drand";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-c1dAbHlVpQ9+x8ASmOO3zAwJLvyJBTzti1qEOfoKzxg=";
-  };
-
-  cargoDeps = rustPlatform.fetchCargoVendor {
-    inherit (finalAttrs) pname version src;
-    hash = "sha256-XpAuoJfBpXNgI3MeMXuMOi9l91oJDb0qfbQ1acflM9s=";
-  };
-
-  nativeBuildInputs = with rustPlatform; [
-    cargoSetupHook
-    maturinBuildHook
-  ];
-
-  nativeCheckInputs = [ pytestCheckHook ];
-
-  # remove source package so tests import the installed Rust extension, not the stub __init__.py
-  preCheck = ''
-    rm -rf bittensor_drand
-  '';
-
-  # All tests in test_commit_reveal.py and most in test_all_functions.py call
-  # the live drand network beacon, which is unavailable in the build sandbox.
-  disabledTests = [
-    "test_get_latest_round"
-    "test_encrypt_and_decrypt"
-    "test_encrypt_at_round_and_decrypt"
-    "test_get_signature_for_round"
-    "test_decrypt_with_signature"
-    "test_batch_decryption_optimization"
-    "test_get_encrypted_commitment"
-    "test_get_encrypted_commit"
-    "test_get_encrypted_commits"
-  ];
-
-  pythonImportsCheck = [ "bittensor_drand" ];
-
-  meta = {
-    description = "Bittensor drand integration for commit-reveal";
-    homepage = "https://github.com/latent-to/bittensor-drand";
-    changelog = "https://github.com/latent-to/bittensor-drand/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kilyanni ];
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index a6c63d333b1f..c30761fc758c 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -132,6 +132,7 @@ mapAliases {
   bimmer-connected = throw "'bimmer-connected' was removed because BMW started blocking third parties"; # added 2026-03-30
   bip_utils = throw "'bip_utils' has been renamed to/replaced by 'bip-utils'"; # Converted to throw 2025-10-29
   bittensor-cli = throw "'bittensor-cli' was removed because 'bittensor' now provides btcli"; # Added 2026-07-26
+  bittensor-drand = throw "'bittensor-drand' was removed because 'bittensor' 11 absorbed it upstream"; # Added 2026-07-26
   bittensor-wallet = throw "'bittensor-wallet' was removed because 'bittensor' 11 absorbed it upstream"; # Added 2026-07-26
   bjoern = throw "'bjoern' has been removed, as the upstream repository was unmaintained and it was using libraries with severe security issues."; # Added 2025-09-01
   bkcharts = throw "'bkcharts' has been removed as the upstream repository was archived in 2018"; # added 2025-08-26
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index ff21a4499f89..8b3ac0756df8 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2443,8 +2443,6 @@ self: super: with self; {
 
   bittensor-core = callPackage ../development/python-modules/bittensor-core { };
 
-  bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
-
   bitvavo-aio = callPackage ../development/python-modules/bitvavo-aio { };
 
   bitvector-for-humans = callPackage ../development/python-modules/bitvector-for-humans { };
