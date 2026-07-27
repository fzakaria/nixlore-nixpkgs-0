From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] python3Packages.bittensor-cli: drop
Date: Mon, 27 Jul 2026 17:56:29 +0000
Message-ID: <546372.patch.88c5858be070@nixpkgs.nixlore.dev>
In-Reply-To: <546372@nixpkgs.nixlore.dev>
References: <546372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546372/commits/88c5858be070443df695fe12718a09bfeb140b73
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bittensor-cli/default.nix  | 86 -------------------
 pkgs/top-level/python-aliases.nix             |  1 +
 pkgs/top-level/python-packages.nix            |  2 -
 3 files changed, 1 insertion(+), 88 deletions(-)
 delete mode 100644 pkgs/development/python-modules/bittensor-cli/default.nix

diff --git a/pkgs/development/python-modules/bittensor-cli/default.nix b/pkgs/development/python-modules/bittensor-cli/default.nix
deleted file mode 100644
index ffe87d6e8213..000000000000
--- a/pkgs/development/python-modules/bittensor-cli/default.nix
+++ /dev/null
@@ -1,86 +0,0 @@
-{
-  lib,
-  buildPythonPackage,
-  fetchFromGitHub,
-  flit-core,
-  aiohttp,
-  async-substrate-interface,
-  backoff,
-  bittensor-drand,
-  bittensor-wallet,
-  cyscale,
-  gitpython,
-  jinja2,
-  netaddr,
-  numpy,
-  packaging,
-  plotille,
-  plotly,
-  pycryptodome,
-  pyyaml,
-  rich,
-  typer,
-  pytestCheckHook,
-  pytest-asyncio,
-}:
-
-buildPythonPackage (finalAttrs: {
-  pname = "bittensor-cli";
-  version = "9.23.1";
-  pyproject = true;
-
-  __structuredAttrs = true;
-
-  src = fetchFromGitHub {
-    owner = "RaoFoundation";
-    repo = "btcli";
-    tag = "v${finalAttrs.version}";
-    hash = "sha256-rwPYuDfRi3L1BvNN+MoqJlJjyp/vyK7/p6iyB7RJ9Wk=";
-  };
-
-  build-system = [ flit-core ];
-
-  dependencies = [
-    aiohttp
-    async-substrate-interface
-    backoff
-    bittensor-drand
-    bittensor-wallet
-    cyscale
-    gitpython
-    jinja2
-    netaddr
-    numpy
-    packaging
-    plotille
-    plotly
-    pycryptodome
-    pyyaml
-    rich
-    typer
-  ];
-
-  pythonRelaxDeps = [
-    "rich"
-    "typer"
-  ];
-
-  nativeCheckInputs = [
-    pytestCheckHook
-    pytest-asyncio
-  ];
-
-  # e2e tests require a running subtensor node
-  disabledTestPaths = [ "tests/e2e_tests" ];
-
-  pythonImportsCheck = [ "bittensor_cli" ];
-
-  meta = {
-    description = "Bittensor command line tool";
-    homepage = "https://github.com/RaoFoundation/btcli";
-    changelog = "https://github.com/RaoFoundation/btcli/releases/tag/${finalAttrs.src.tag}";
-    license = lib.licenses.mit;
-    maintainers = with lib.maintainers; [ kilyanni ];
-    mainProgram = "btcli";
-  };
-})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 0b69429f5be2..c0e014126d98 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -131,6 +131,7 @@ mapAliases {
   bilibili-api-python = throw "'bilibili-api-python' was removed because its source is unavailable"; # added 2026-07-07
   bimmer-connected = throw "'bimmer-connected' was removed because BMW started blocking third parties"; # added 2026-03-30
   bip_utils = throw "'bip_utils' has been renamed to/replaced by 'bip-utils'"; # Converted to throw 2025-10-29
+  bittensor-cli = throw "'bittensor-cli' was removed because 'bittensor' now provides btcli"; # Added 2026-07-26
   bjoern = throw "'bjoern' has been removed, as the upstream repository was unmaintained and it was using libraries with severe security issues."; # Added 2025-09-01
   bkcharts = throw "'bkcharts' has been removed as the upstream repository was archived in 2018"; # added 2025-08-26
   BlinkStick = throw "'BlinkStick' has been renamed to/replaced by 'blinkstick'"; # Converted to throw 2025-10-29
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 753b24968b4c..8630058facc4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2443,8 +2443,6 @@ self: super: with self; {
 
   bittensor-core = callPackage ../development/python-modules/bittensor-core { };
 
-  bittensor-cli = callPackage ../development/python-modules/bittensor-cli { };
-
   bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
 
   bittensor-wallet = callPackage ../development/python-modules/bittensor-wallet { };
