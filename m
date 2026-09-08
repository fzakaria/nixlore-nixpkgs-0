From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/6] python3Packages.giskard-checks: init at 1.0.3
Date: Tue, 08 Sep 2026 17:15:27 +0000
Message-ID: <561333.patch.a4aafcfd47d4@nixpkgs.nixlore.dev>
In-Reply-To: <561333@nixpkgs.nixlore.dev>
References: <561333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561333/commits/a4aafcfd47d425bca00b5ae9704885169a49ea3f
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giskard-checks/default.nix | 95 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 97 insertions(+)
 create mode 100644 pkgs/development/python-modules/giskard-checks/default.nix

diff --git a/pkgs/development/python-modules/giskard-checks/default.nix b/pkgs/development/python-modules/giskard-checks/default.nix
new file mode 100644
index 000000000000..30919395d2d6
--- /dev/null
+++ b/pkgs/development/python-modules/giskard-checks/default.nix
@@ -0,0 +1,95 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  pythonOlder,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  giskard-agents,
+  giskard-core,
+  jinja2,
+  jsonpath-ng,
+  jsonschema,
+  numpy,
+  pydantic,
+  pydantic-settings,
+  regex,
+  rich,
+
+  # optional-dependencies
+  textstat,
+
+  # tests
+  pytest-asyncio,
+  pytest-timeout,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "giskard-checks";
+  version = "1.0.3";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Giskard-AI";
+    repo = "giskard-oss";
+    tag = "giskard-checks/v${finalAttrs.version}";
+    hash = "sha256-2ROTkkGw8GQNT1kK7RhUiK6HR2os1nInx2qki/juE3U=";
+  };
+
+  # All the giskard libraries are in one repository.
+  sourceRoot = "${finalAttrs.src.name}/libs/giskard-checks";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    giskard-agents
+    giskard-core
+    jinja2
+    jsonpath-ng
+    jsonschema
+    numpy
+    pydantic
+    pydantic-settings
+    regex
+    rich
+  ];
+
+  # TODO: package regorus from GitHub, then add it here. It's an optional
+  # dependency so the package works fine.
+  optional-dependencies = {
+    readability = [ textstat ];
+  };
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytest-timeout
+    pytestCheckHook
+    textstat
+  ];
+
+  # Needs regorus
+  disabledTests = [
+    "test_no_match_on_key_fails"
+    "test_serialization_round_trip"
+  ];
+
+  # Needs regorus
+  disabledTestPaths = [ "src/giskard/checks/builtin/rego_policy.py" ];
+
+  pythonImportsCheck = [ "giskard.checks" ];
+
+  meta = {
+    description = "Scenario evaluations and LLM-as-judge checks for agentic systems";
+    homepage = "https://github.com/Giskard-AI/giskard-oss";
+    changelog = "https://github.com/Giskard-AI/giskard-oss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gquetel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 8b9d88bb5451..7920f372203d 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6841,6 +6841,8 @@ self: super: with self; {
 
   giskard-agents = callPackage ../development/python-modules/giskard-agents { };
 
+  giskard-checks = callPackage ../development/python-modules/giskard-checks { };
+
   giskard-core = callPackage ../development/python-modules/giskard-core { };
 
   giskard-llm = callPackage ../development/python-modules/giskard-llm { };
