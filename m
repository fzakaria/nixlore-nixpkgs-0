From: "kilyanni" <github@nkilian.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.bittensor-cli: init at 9.21.0
Date: Wed, 29 Apr 2026 06:14:20 +0000
Message-ID: <514656.patch.79155ee7197d@nixpkgs.nixlore.dev>
In-Reply-To: <514656@nixpkgs.nixlore.dev>
References: <514656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/514656/commits/79155ee7197d29cf01aa86843e1840ba715a06b4
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/bittensor-cli/default.nix  | 81 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 83 insertions(+)
 create mode 100644 pkgs/development/python-modules/bittensor-cli/default.nix

diff --git a/pkgs/development/python-modules/bittensor-cli/default.nix b/pkgs/development/python-modules/bittensor-cli/default.nix
new file mode 100644
index 000000000000..827f48c3c134
--- /dev/null
+++ b/pkgs/development/python-modules/bittensor-cli/default.nix
@@ -0,0 +1,81 @@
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
+  version = "9.21.0";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "latent-to";
+    repo = "btcli";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-S4omNwksE2tvGjdXBBOdFRvy1KcHrWt87o2kWIC8Sz0=";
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
index 0da27536f197..61976381f1ab 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -2120,6 +2120,8 @@ self: super: with self; {
 
   bitstruct = callPackage ../development/python-modules/bitstruct { };
 
+  bittensor-cli = callPackage ../development/python-modules/bittensor-cli { };
+
   bittensor-drand = callPackage ../development/python-modules/bittensor-drand { };
 
   bittensor-wallet = callPackage ../development/python-modules/bittensor-wallet { };
