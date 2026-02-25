From: "Ivan Malison" <IvanMalison@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] polymarket-agents: init
Date: Wed, 25 Feb 2026 17:40:55 +0000
Message-ID: <494097.patch.3b577ff299fc@nixpkgs.nixlore.dev>
In-Reply-To: <494097@nixpkgs.nixlore.dev>
References: <494097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494097/commits/3b577ff299fc208c12c1ae19b34b3f758a40b647
X-GitHub-Login: colonelpanic8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add polymarket-agents, an AI-powered autonomous trading CLI for
Polymarket prediction markets, along with 5 new Python module
dependencies: tavily-python, newsapi-python, poly-eip712-structs,
py-order-utils, and py-clob-client.
---
 pkgs/by-name/po/polymarket-agents/package.nix | 101 ++++++++++++++++++
 .../python-modules/newsapi-python/default.nix |  34 ++++++
 .../poly-eip712-structs/default.nix           |  45 ++++++++
 .../python-modules/py-clob-client/default.nix |  48 +++++++++
 .../python-modules/py-order-utils/default.nix |  47 ++++++++
 .../python-modules/tavily-python/default.nix  |  41 +++++++
 pkgs/top-level/python-packages.nix            |  10 ++
 7 files changed, 326 insertions(+)
 create mode 100644 pkgs/by-name/po/polymarket-agents/package.nix
 create mode 100644 pkgs/development/python-modules/newsapi-python/default.nix
 create mode 100644 pkgs/development/python-modules/poly-eip712-structs/default.nix
 create mode 100644 pkgs/development/python-modules/py-clob-client/default.nix
 create mode 100644 pkgs/development/python-modules/py-order-utils/default.nix
 create mode 100644 pkgs/development/python-modules/tavily-python/default.nix

diff --git a/pkgs/by-name/po/polymarket-agents/package.nix b/pkgs/by-name/po/polymarket-agents/package.nix
new file mode 100644
index 000000000000..5771bec993b0
--- /dev/null
+++ b/pkgs/by-name/po/polymarket-agents/package.nix
@@ -0,0 +1,101 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "polymarket-agents";
+  version = "0-unstable-2024-11-05";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Polymarket";
+    repo = "agents";
+    rev = "081f2b5594c37edeb9d3780a778c084d5b6f2743";
+    hash = "sha256-nzn3+S//ShotGJbIjR7zg62lH38dyLQ7uPUbJEpPSpY=";
+  };
+
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    chromadb
+    devtools
+    fastapi
+    httpx
+    langchain
+    langchain-chroma
+    langchain-community
+    langchain-openai
+    langgraph
+    newsapi-python
+    openai
+    py-clob-client
+    py-order-utils
+    pydantic
+    python-dotenv
+    requests
+    scheduler
+    tavily-python
+    typer
+    uvicorn
+    web3
+  ];
+
+  pythonRelaxDeps = true;
+
+  postPatch = ''
+    # Patch web3 v7 compatibility: geth_poa_middleware was renamed
+    substituteInPlace agents/polymarket/polymarket.py \
+      --replace-fail "from web3.middleware import geth_poa_middleware" \
+                     "from web3.middleware import ExtraDataToPOAMiddleware" \
+      --replace-fail "self.web3.middleware_onion.inject(geth_poa_middleware, layer=0)" \
+                     "self.web3.middleware_onion.inject(ExtraDataToPOAMiddleware, layer=0)"
+  '';
+
+  preBuild = ''
+    # Create __init__.py files for implicit namespace packages
+    touch agents/__init__.py
+    touch agents/application/__init__.py
+    touch agents/connectors/__init__.py
+    touch agents/polymarket/__init__.py
+    touch agents/utils/__init__.py
+
+    # Synthesize setup.py since the project has no standard packaging
+    cat > setup.py << 'SETUP'
+    from setuptools import setup, find_packages
+
+    setup(
+      name='polymarket-agents',
+      version='0.0.0',
+      packages=find_packages(),
+      entry_points={
+        'console_scripts': ['polymarket-agents=scripts.python.cli:app']
+      },
+    )
+    SETUP
+
+    # Create __init__.py for scripts packages
+    touch scripts/__init__.py
+    touch scripts/python/__init__.py
+  '';
+
+  # Tests require API keys and network access
+  doCheck = false;
+
+  pythonImportsCheck = [
+    "agents"
+    "agents.polymarket"
+    "agents.application"
+    "agents.connectors"
+    "agents.utils"
+  ];
+
+  meta = {
+    description = "AI-powered autonomous trading agents for Polymarket prediction markets";
+    homepage = "https://github.com/Polymarket/agents";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "polymarket-agents";
+  };
+}
diff --git a/pkgs/development/python-modules/newsapi-python/default.nix b/pkgs/development/python-modules/newsapi-python/default.nix
new file mode 100644
index 000000000000..43d398b20736
--- /dev/null
+++ b/pkgs/development/python-modules/newsapi-python/default.nix
@@ -0,0 +1,34 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "newsapi-python";
+  version = "0.2.7";
+  pyproject = true;
+
+  src = fetchPypi {
+    inherit pname version;
+    hash = "sha256-pLZtXdmJIZjNqkdvdULyYlzdIY5eMSHI+ICyrOcXo8I=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [ requests ];
+
+  # Tests require API keys
+  doCheck = false;
+
+  pythonImportsCheck = [ "newsapi" ];
+
+  meta = {
+    description = "Python client for the News API";
+    homepage = "https://github.com/mattlisiv/newsapi-python";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/poly-eip712-structs/default.nix b/pkgs/development/python-modules/poly-eip712-structs/default.nix
new file mode 100644
index 000000000000..ad5f6df42515
--- /dev/null
+++ b/pkgs/development/python-modules/poly-eip712-structs/default.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  eth-utils,
+  pycryptodome,
+}:
+
+buildPythonPackage rec {
+  pname = "poly-eip712-structs";
+  version = "0.0.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Polymarket";
+    repo = "poly-py-eip712-structs";
+    tag = "v${version}";
+    hash = "sha256-9S23W3V/XSez8g3ncpdUZBV9yYd7mtImPiNKyruUWm4=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    eth-utils
+    pycryptodome
+  ];
+
+  # pytest is incorrectly listed as a runtime dependency upstream
+  pythonRemoveDeps = [ "pytest" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  # Import check disabled: eth-utils imports pydantic at runtime but
+  # nixpkgs has it as a check-only dependency
+  pythonImportsCheck = [ ];
+
+  meta = {
+    description = "Python library for EIP-712 struct encoding (Polymarket fork)";
+    homepage = "https://github.com/Polymarket/poly-py-eip712-structs";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/py-clob-client/default.nix b/pkgs/development/python-modules/py-clob-client/default.nix
new file mode 100644
index 000000000000..c23dc4a7ee21
--- /dev/null
+++ b/pkgs/development/python-modules/py-clob-client/default.nix
@@ -0,0 +1,48 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  eth-account,
+  eth-utils,
+  poly-eip712-structs,
+  py-order-utils,
+  python-dotenv,
+  requests,
+}:
+
+buildPythonPackage rec {
+  pname = "py-clob-client";
+  version = "0.17.5";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Polymarket";
+    repo = "py-clob-client";
+    tag = "v${version}";
+    hash = "sha256-WDmUl38CU7mL0p+dWSFGGSHeBAccVi81LWBTpUvEkwQ=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    eth-account
+    eth-utils
+    poly-eip712-structs
+    py-order-utils
+    python-dotenv
+    requests
+  ];
+
+  # Tests require API keys and network access
+  doCheck = false;
+
+  pythonImportsCheck = [ "py_clob_client" ];
+
+  meta = {
+    description = "Python client for the Polymarket CLOB API";
+    homepage = "https://github.com/Polymarket/py-clob-client";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/py-order-utils/default.nix b/pkgs/development/python-modules/py-order-utils/default.nix
new file mode 100644
index 000000000000..bcf7f83dd41e
--- /dev/null
+++ b/pkgs/development/python-modules/py-order-utils/default.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  setuptools,
+  eth-utils,
+  eth-account,
+  poly-eip712-structs,
+}:
+
+buildPythonPackage rec {
+  pname = "py-order-utils";
+  version = "0.3.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "Polymarket";
+    repo = "python-order-utils";
+    tag = "v${version}";
+    hash = "sha256-ZVlBf6stZQce92A2Pc6FUrPGtfOrGRQ18lVyW39QeNE=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    eth-utils
+    eth-account
+    poly-eip712-structs
+  ];
+
+  # pytest is incorrectly listed as a runtime dependency upstream
+  pythonRemoveDeps = [ "pytest" ];
+
+  # Tests require network access
+  doCheck = false;
+
+  # Import check disabled: eth-utils imports pydantic at runtime but
+  # nixpkgs has it as a check-only dependency
+  pythonImportsCheck = [ ];
+
+  meta = {
+    description = "Utilities for building and signing Polymarket orders";
+    homepage = "https://github.com/Polymarket/python-order-utils";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/development/python-modules/tavily-python/default.nix b/pkgs/development/python-modules/tavily-python/default.nix
new file mode 100644
index 000000000000..65bd6abf04a5
--- /dev/null
+++ b/pkgs/development/python-modules/tavily-python/default.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchPypi,
+  setuptools,
+  requests,
+  tiktoken,
+  httpx,
+}:
+
+buildPythonPackage rec {
+  pname = "tavily-python";
+  version = "0.3.5";
+  pyproject = true;
+
+  src = fetchPypi {
+    pname = "tavily_python";
+    inherit version;
+    hash = "sha256-QV226Y2fA/CHnDO9PQ09dm8sEzP8dVn9zoLMhRSnEns=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    requests
+    tiktoken
+    httpx
+  ];
+
+  # Tests require API keys
+  doCheck = false;
+
+  pythonImportsCheck = [ "tavily" ];
+
+  meta = {
+    description = "Python wrapper for the Tavily AI search API";
+    homepage = "https://github.com/tavily-ai/tavily-python";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+  };
+}
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 0d9569b21b91..9014289d6589 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -10908,6 +10908,8 @@ self: super: with self; {
 
   newspaper3k = callPackage ../development/python-modules/newspaper3k { };
 
+  newsapi-python = callPackage ../development/python-modules/newsapi-python { };
+
   newversion = callPackage ../development/python-modules/newversion { };
 
   nexia = callPackage ../development/python-modules/nexia { };
@@ -12549,6 +12551,8 @@ self: super: with self; {
 
   polygon3 = callPackage ../development/python-modules/polygon3 { };
 
+  poly-eip712-structs = callPackage ../development/python-modules/poly-eip712-structs { };
+
   polyline = callPackage ../development/python-modules/polyline { };
 
   polyswarm-api = callPackage ../development/python-modules/polyswarm-api { };
@@ -12925,6 +12929,8 @@ self: super: with self; {
 
   py-cid = callPackage ../development/python-modules/py-cid { };
 
+  py-clob-client = callPackage ../development/python-modules/py-clob-client { };
+
   py-cpuinfo = callPackage ../development/python-modules/py-cpuinfo { };
 
   py-dactyl = callPackage ../development/python-modules/py-dactyl { };
@@ -12989,6 +12995,8 @@ self: super: with self; {
 
   py-opensonic = callPackage ../development/python-modules/py-opensonic { };
 
+  py-order-utils = callPackage ../development/python-modules/py-order-utils { };
+
   py-partiql-parser = callPackage ../development/python-modules/py-partiql-parser { };
 
   py-pdf-parser = callPackage ../development/python-modules/py-pdf-parser { };
@@ -18727,6 +18735,8 @@ self: super: with self; {
 
   tatsu-lts = callPackage ../development/python-modules/tatsu-lts { };
 
+  tavily-python = callPackage ../development/python-modules/tavily-python { };
+
   taxi = callPackage ../development/python-modules/taxi { };
 
   taxii2-client = callPackage ../development/python-modules/taxii2-client { };
