From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.bittensor-cli: init at 9.23.1
Date: Thu, 07 May 2026 00:53:36 +0000
Message-ID: <517497.patch.4204579c1062@nixpkgs.nixlore.dev>
In-Reply-To: <517497@nixpkgs.nixlore.dev>
References: <517497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/517497/commits/4204579c106235554c310aab5c0e4e21ca659dba
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bittensor-cli/default.nix  | 86 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 88 insertions(+)
 create mode 100644 pkgs/development/python-modules/bittensor-cli/default.nix

diff --git a/pkgs/development/python-modules/bittensor-cli/default.nix b/pkgs/development/python-modules/bittensor-cli/default.nix
new file mode 100644
index 000000000000..9dc55e510c7f
--- /dev/null
+++ b/pkgs/development/python-modules/bittensor-cli/default.nix
@@ -0,0 +1,86 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  flit-core,
+  aiohttp,
+  async-substrate-interface,
+  backoff,
+  bittensor-drand,
+  bittensor-wallet,
+  cyscale,
+  gitpython,
+  jinja2,
+  netaddr,
+  numpy,
+  packaging,
+  plotille,
+  plotly,
+  pycryptodome,
+  pyyaml,
+  rich,
+  typer,
+  pytestCheckHook,
+  pytest-asyncio,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "bittensor-cli";
+  version = "9.23.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "btcli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-rwPYuDfRi3L1BvNN+MoqJlJjyp/vyK7/p6iyB7RJ9Wk=";
+  };
+
+  build-system = [ flit-core ];
+
+  dependencies = [
+    aiohttp
+    async-substrate-interface
+    backoff
+    bittensor-drand
+    bittensor-wallet
+    cyscale
+    gitpython
+    jinja2
+    netaddr
+    numpy
+    packaging
+    plotille
+    plotly
+    pycryptodome
+    pyyaml
+    rich
+    typer
+  ];
+
+  pythonRelaxDeps = [
+    "rich"
+    "typer"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+  ];
+
+  # e2e tests require a running subtensor node
+  disabledTestPaths = [ "tests/e2e_tests" ];
+
+  pythonImportsCheck = [ "bittensor_cli" ];
+
+  meta = {
+    description = "Bittensor command line tool";
+    homepage = "https://github.com/latent-to/btcli";
+    changelog = "https://github.com/latent-to/btcli/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ kilyanni ];
+    mainProgram = "btcli";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 37ebac5e7663..1433b007ea56 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2192,6 +2192,8 @@ self: super: with self; {
 
   bitstruct = callPackage ../development/python-modules/bitstruct { };
 
+  bittensor-cli = callPackage ../development/python-modules/bittensor-cli { };
+
   bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
 
   bittensor-wallet = callPackage ../development/python-modules/bittensor-wallet { };
