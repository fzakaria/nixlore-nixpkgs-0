From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/10] python3Packages.crewai-core: init at 1.15.10
Date: Wed, 29 Jul 2026 14:04:02 +0000
Message-ID: <547095.patch.0cae2ab83ac9@nixpkgs.nixlore.dev>
In-Reply-To: <547095@nixpkgs.nixlore.dev>
References: <547095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547095/commits/0cae2ab83ac9b8bb0996905db192c4582d105299
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crewai-core/default.nix    | 92 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 94 insertions(+)
 create mode 100644 pkgs/development/python-modules/crewai-core/default.nix

diff --git a/pkgs/development/python-modules/crewai-core/default.nix b/pkgs/development/python-modules/crewai-core/default.nix
new file mode 100644
index 000000000000..de9591bca56a
--- /dev/null
+++ b/pkgs/development/python-modules/crewai-core/default.nix
@@ -0,0 +1,92 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  appdirs,
+  cryptography,
+  httpx,
+  opentelemetry-api,
+  opentelemetry-exporter-otlp-proto-http,
+  opentelemetry-sdk,
+  packaging,
+  portalocker,
+  pydantic,
+  pyjwt,
+  rich,
+  tomli,
+
+  # tests
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "crewai-core";
+  version = "1.15.10";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "crewAIInc";
+    repo = "crewAI";
+    tag = finalAttrs.version;
+    hash = "sha256-O59F1TqQsTW2TBkuUTiNu4f35UeajRVSVc2HomxHK3Q=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/lib/crewai-core";
+
+  build-system = [ hatchling ];
+
+  pythonRelaxDeps = [
+    "opentelemetry-api"
+    "opentelemetry-exporter-otlp-proto-http"
+    "opentelemetry-sdk"
+    "portalocker"
+    "pydantic"
+    "tomli"
+  ];
+
+  dependencies = [
+    appdirs
+    cryptography
+    httpx
+    opentelemetry-api
+    opentelemetry-exporter-otlp-proto-http
+    opentelemetry-sdk
+    packaging
+    portalocker
+    pydantic
+    pyjwt
+    rich
+    tomli
+  ];
+
+  pythonImportsCheck = [ "crewai_core" ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+  ];
+
+  enabledTestPaths = [
+    "tests"
+  ];
+
+  pytestFlags = [
+    # Avoid loading the repository-wide conftest.py (needs many optional test deps)
+    "--confcutdir=tests"
+    # Drop addopts from the repository-wide pyproject.toml (xdist, socket, timeout)
+    "--override-ini=addopts="
+  ];
+
+  meta = {
+    description = "Shared utilities for CrewAI (version, paths, user-data, telemetry, printer)";
+    homepage = "https://github.com/crewAIInc/crewAI/tree/main/lib/crewai-core";
+    changelog = "https://github.com/crewAIInc/crewAI/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index c0d80e6d9044..d0b5adc2bd59 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3677,6 +3677,8 @@ self: super: with self; {
 
   crewai = callPackage ../development/python-modules/crewai { };
 
+  crewai-core = callPackage ../development/python-modules/crewai-core { };
+
   crispy-bootstrap3 = callPackage ../development/python-modules/crispy-bootstrap3 { };
 
   crispy-bootstrap4 = callPackage ../development/python-modules/crispy-bootstrap4 { };
