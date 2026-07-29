From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/10] python3Packages.crewai-cli: init at 1.15.10
Date: Wed, 29 Jul 2026 14:04:03 +0000
Message-ID: <547095.patch.0fbfced09649@nixpkgs.nixlore.dev>
In-Reply-To: <547095@nixpkgs.nixlore.dev>
References: <547095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/547095/commits/0fbfced09649c784f4ce609c81d06df5cd786ae6
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/crewai-cli/default.nix     | 139 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 141 insertions(+)
 create mode 100644 pkgs/development/python-modules/crewai-cli/default.nix

diff --git a/pkgs/development/python-modules/crewai-cli/default.nix b/pkgs/development/python-modules/crewai-cli/default.nix
new file mode 100644
index 000000000000..64beda797437
--- /dev/null
+++ b/pkgs/development/python-modules/crewai-cli/default.nix
@@ -0,0 +1,139 @@
+{
+  lib,
+  buildPythonPackage,
+
+  # build-system
+  hatchling,
+
+  # dependencies
+  appdirs,
+  certifi,
+  click,
+  crewai-core,
+  cryptography,
+  httpx,
+  packaging,
+  pydantic,
+  pydantic-settings,
+  pyjwt,
+  python-dotenv,
+  rich,
+  textual,
+  tomli,
+  tomli-w,
+  uv,
+
+  # tests
+  versionCheckHook,
+
+  # passthru
+  aiohttp,
+  crewai,
+  pytest-asyncio,
+  pytest-recording,
+  pytest-subprocess,
+  pytest-timeout,
+  pytest-xdist,
+  pytestCheckHook,
+  vcrpy,
+  writableTmpDirAsHomeHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "crewai-cli";
+  version = "1.15.10";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  inherit (crewai-core) src;
+
+  sourceRoot = "${finalAttrs.src.name}/lib/cli";
+
+  build-system = [
+    hatchling
+  ];
+
+  pythonRelaxDeps = [
+    "click"
+    "crewai-core"
+    "pydantic"
+    "pydantic-settings"
+    "pyjwt"
+    "python-dotenv"
+    "textual"
+    "tomli"
+    "tomli-w"
+    "uv"
+  ];
+  dependencies = [
+    appdirs
+    certifi
+    click
+    crewai-core
+    cryptography
+    httpx
+    packaging
+    pydantic
+    pydantic-settings
+    pyjwt
+    python-dotenv
+    rich
+    textual
+    tomli
+    tomli-w
+    uv
+  ];
+
+  pythonImportsCheck = [ "crewai_cli" ];
+
+  nativeCheckInputs = [
+    versionCheckHook
+  ];
+
+  disabledTests = [
+    # error: Failed to discover managed Python installations
+    # Caused by: Could not read ELF interpreter from any of the following paths: /bin/sh, /usr/bin/env, /bin/dash, /bin/ls
+    "test_create_crew"
+    "test_deploy_with_project_name"
+    "test_deploy_with_remote_keeps_remote_path_when_fetch_fails"
+    "test_deploy_with_remote_keeps_remote_path_when_initial_commit_fails"
+    "test_deploy_with_uuid"
+    "test_json_runner_code_loads_current_cli_package_over_project_env"
+    "test_json_runner_imports_with_older_project_env_crewai_core"
+    "test_missing_crewai_package_shows_full_install_hint"
+    "test_publish_calls_api"
+    "test_publish_metadata_extraction_failure_continues_with_warning"
+
+    # ValueError: Git fetch failed with exit code
+    "test_publish_api_error"
+    "test_publish_failure"
+
+    # AssertionError: assert '"crewai[tools]>=1.15.0,<2.0.0"' in content
+    "test_create_success"
+  ];
+
+  # Circular dependency with crewai
+  passthru.tests = finalAttrs.finalPackage.overrideAttrs (old: {
+    nativeInstallCheckInputs = [
+      aiohttp
+      crewai
+      pytest-asyncio
+      pytest-recording
+      pytest-subprocess
+      pytest-timeout
+      pytest-xdist
+      pytestCheckHook
+      vcrpy
+      writableTmpDirAsHomeHook
+    ];
+  });
+
+  meta = {
+    description = "CLI for CrewAI: scaffold, run, deploy and manage AI agent crews";
+    homepage = "https://github.com/crewAIInc/crewAI/tree/main/lib/cli";
+    changelog = "https://github.com/crewAIInc/crewAI/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+    mainProgram = "crewai";
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index d0b5adc2bd59..90f1e3a7eba2 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -3677,6 +3677,8 @@ self: super: with self; {
 
   crewai = callPackage ../development/python-modules/crewai { };
 
+  crewai-cli = callPackage ../development/python-modules/crewai-cli { };
+
   crewai-core = callPackage ../development/python-modules/crewai-core { };
 
   crispy-bootstrap3 = callPackage ../development/python-modules/crispy-bootstrap3 { };
