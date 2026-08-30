From: "mdask" <me@mdask.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.infrahub-sdk: init at 1.23.1
Date: Sun, 30 Aug 2026 18:43:48 +0000
Message-ID: <558131.patch.2ab7dba43d7d@nixpkgs.nixlore.dev>
In-Reply-To: <558131@nixpkgs.nixlore.dev>
References: <558131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/558131/commits/2ab7dba43d7d8e98475764ce76f01dad53ee4788
X-GitHub-Login: mhdask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/infrahub-sdk/default.nix   | 108 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 110 insertions(+)
 create mode 100644 pkgs/development/python-modules/infrahub-sdk/default.nix

diff --git a/pkgs/development/python-modules/infrahub-sdk/default.nix b/pkgs/development/python-modules/infrahub-sdk/default.nix
new file mode 100644
index 000000000000..16990a67e919
--- /dev/null
+++ b/pkgs/development/python-modules/infrahub-sdk/default.nix
@@ -0,0 +1,108 @@
+{
+  lib,
+  fetchFromGitHub,
+  buildPythonPackage,
+  hatchling,
+  hatch-vcs,
+  pydantic,
+  pydantic-settings,
+  graphql-core,
+  httpx,
+  ujson,
+  dulwich,
+  whenever,
+  netutils,
+  tomli,
+  invoke,
+  jinja2,
+  jsonschema,
+  pytest-asyncio,
+  pytest-cov,
+  pytest-httpx,
+  pytest-xdist,
+  pytestCheckHook,
+  pyyaml,
+  rich,
+  ruamel-yaml,
+  typer,
+  ariadne-codegen,
+  gitMinimal,
+}:
+buildPythonPackage (finalAttrs: {
+  pname = "infrahub-sdk";
+  version = "1.23.1";
+  pyproject = true;
+  __structuredAttrs = true;
+  src = fetchFromGitHub {
+    owner = "opsmill";
+    repo = "infrahub-sdk-python";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-GugwLYVC8wP/Ahcr9wtXqsHFvlUKDTlT7q9N4Ssrlbo=";
+  };
+
+  dependencies = [
+    pydantic
+    pydantic-settings
+    graphql-core
+    httpx
+    ujson
+    dulwich
+    whenever
+    netutils
+    tomli
+  ];
+
+  build-system = [
+    hatchling
+    hatch-vcs
+  ];
+
+  # Upstream pins whenever<0.10.0; nixpkgs' whenever is 0.10.5.
+  pythonRelaxDeps = [ "whenever" ];
+
+  # whenever 0.10 made ZonedDateTime.round()'s `unit` argument positional-only,
+  # breaking Timestamp() (used everywhere) on nixpkgs' newer whenever.
+  postPatch = ''
+    substituteInPlace infrahub_sdk/timestamp.py \
+      --replace-fail 'round(unit="microsecond")' 'round("microsecond")'
+  '';
+
+  preCheck = ''
+    # Rich wraps CLI output at 80 columns and adds ANSI colours in the
+    # sandbox; tests assert on single-line, uncoloured strings
+    export COLUMNS=250
+    export NO_COLOR=1
+    export TERM=dumb
+  '';
+
+  nativeCheckInputs = [
+    invoke
+    jinja2
+    jsonschema
+    pytest-asyncio
+    pytest-cov
+    pytest-httpx
+    pytest-xdist
+    pytestCheckHook
+    pyyaml
+    rich
+    ruamel-yaml
+    typer
+    ariadne-codegen
+    gitMinimal
+  ];
+
+  disabledTestPaths = [
+    # Needs a running Infrahub instance via infrahub-testcontainers (not packaged).
+    "tests/integration"
+  ];
+
+  pythonImportsCheck = [ "infrahub_sdk" ];
+  meta = {
+    description = "Python client library and CLI to interact with the API of an Infrahub instance";
+    homepage = "https://github.com/opsmill/infrahub-sdk-python";
+    changelog = "https://github.com/opsmill/infrahub-sdk-python/releases/tag/v${finalAttrs.version}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ mhdask ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 28cdeb8e54ac..0cc1b6e500e4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -8339,6 +8339,8 @@ self: super: with self; {
 
   inform = callPackage ../development/python-modules/inform { };
 
+  infrahub-sdk = callPackage ../development/python-modules/infrahub-sdk { };
+
   infrared-protocols = callPackage ../development/python-modules/infrared-protocols { };
 
   ingredient-parser-nlp = callPackage ../development/python-modules/ingredient-parser-nlp { };
