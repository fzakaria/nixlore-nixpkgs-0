From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python3Packages.renderers: init at 0.2.0
Date: Sun, 15 Nov 2026 21:40:56 +0000
Message-ID: <588766.patch.dfd7edaaf916@nixpkgs.nixlore.dev>
In-Reply-To: <588766@nixpkgs.nixlore.dev>
References: <588766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588766/commits/dfd7edaaf91677b3eca507b2d1d32f6251da7214
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 .../python-modules/renderers/default.nix      | 102 ++++++++++++++++++
 pkgs/top-level/python-packages.nix            |   2 +
 2 files changed, 104 insertions(+)
 create mode 100644 pkgs/development/python-modules/renderers/default.nix

diff --git a/pkgs/development/python-modules/renderers/default.nix b/pkgs/development/python-modules/renderers/default.nix
new file mode 100644
index 000000000000..071bfe127a4d
--- /dev/null
+++ b/pkgs/development/python-modules/renderers/default.nix
@@ -0,0 +1,102 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+
+  # build-system
+  hatch-vcs,
+  hatchling,
+
+  # dependencies
+  jinja2,
+  numpy,
+  openai,
+  openai-harmony,
+  prime-pydantic-config,
+  tiktoken,
+
+  # optional-dependencies
+  pillow,
+  transformers,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+  torch,
+  torchvision,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "renderers";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "PrimeIntellect-ai";
+    repo = "renderers";
+    tag = "renderers-v${finalAttrs.version}";
+    hash = "sha256-iA7eRCFtpiGN3OHVOOXTaEinFrOQS8meAXypPORPjy0=";
+  };
+
+  env = {
+    SETUPTOOLS_SCM_PRETEND_VERSION = finalAttrs.version;
+    # Fail fast instead of retrying downloads from the HuggingFace Hub
+    HF_HUB_OFFLINE = "1";
+  };
+
+  build-system = [
+    hatch-vcs
+    hatchling
+  ];
+
+  dependencies = [
+    jinja2
+    numpy
+    openai
+    openai-harmony
+    prime-pydantic-config
+    tiktoken
+  ];
+
+  optional-dependencies = lib.fix (self: {
+    transformers = [
+      transformers
+    ];
+    multimodal = [
+      pillow
+    ]
+    ++ self.transformers;
+  });
+
+  pythonImportsCheck = [ "renderers" ];
+
+  nativeCheckInputs = [
+    pytest-asyncio
+    pytestCheckHook
+    torch
+    torchvision
+  ]
+  ++ lib.concatAttrValues finalAttrs.passthru.optional-dependencies;
+
+  # Most tests require downloading tokenizers from the HuggingFace Hub
+  enabledTestPaths = [
+    "tests/test_client.py"
+    "tests/test_incremental.py"
+    "tests/test_kimi_k25_tool_schema.py"
+    "tests/test_nemotron35_vlm.py"
+    "tests/test_nemotron3_ultra.py"
+    "tests/test_renderer_config.py"
+  ];
+  disabledTestMarks = [
+    "model"
+    "multimodal"
+  ];
+
+  meta = {
+    description = "Chat template renderers for deterministic message-to-token conversion in LLM training";
+    homepage = "https://github.com/PrimeIntellect-ai/renderers";
+    changelog = "https://github.com/PrimeIntellect-ai/renderers/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ GaetanLepage ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 9adad36a9a0b..d6292bf0f4d4 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -18274,6 +18274,8 @@ self: super: with self; {
 
   rendercv-fonts = callPackage ../development/python-modules/rendercv-fonts { };
 
+  renderers = callPackage ../development/python-modules/renderers { };
+
   reno = callPackage ../development/python-modules/reno { };
 
   renson-endura-delta = callPackage ../development/python-modules/renson-endura-delta { };
