From: "LodWKobku" <lodwkobku@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] python3Packages.deeptutor: init at 1.4.2
Date: Thu, 25 Jun 2026 11:24:41 +0000
Message-ID: <535249.patch.8e0424acad99@nixpkgs.nixlore.dev>
In-Reply-To: <535249@nixpkgs.nixlore.dev>
References: <535249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/535249/commits/8e0424acad9925d45d28cd42a2ff1b3f0224fa6a
X-GitHub-Login: LodWKobku
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/deeptutor/default.nix      | 193 ++++++++++++++++++
 pkgs/top-level/python-aliases.nix             |   1 +
 pkgs/top-level/python-packages.nix            |   2 +
 3 files changed, 196 insertions(+)
 create mode 100644 pkgs/development/python-modules/deeptutor/default.nix

diff --git a/pkgs/development/python-modules/deeptutor/default.nix b/pkgs/development/python-modules/deeptutor/default.nix
new file mode 100644
index 000000000000..47abd521baf7
--- /dev/null
+++ b/pkgs/development/python-modules/deeptutor/default.nix
@@ -0,0 +1,193 @@
+{
+  lib,
+  buildPythonPackage,
+  fetchFromGitHub,
+  nix-update-script,
+  # Build system
+  setuptools,
+  # Dependencies
+  pyyaml,
+  jinja2,
+  openai,
+  tiktoken,
+  aiohttp,
+  httpx,
+  requests,
+  ddgs,
+  nest-asyncio,
+  tenacity,
+  pydantic,
+  pydantic-settings,
+  aiosqlite,
+  typer,
+  rich,
+  prompt-toolkit,
+  pyte,
+  anthropic,
+  dashscope,
+  perplexityai,
+  oauth-cli-kit,
+  llama-index,
+  llama-index-retrievers-bm25,
+  pymupdf,
+  numpy,
+  arxiv,
+  python-docx,
+  openpyxl,
+  python-pptx,
+  pypdf,
+  pdfplumber,
+  reportlab,
+  defusedxml,
+  fastapi,
+  uvicorn,
+  websockets,
+  python-multipart,
+  bcrypt,
+  python-jose,
+  pocketbase,
+  loguru,
+  json-repair,
+  # Optional dependencies
+  mcp,
+  python-telegram-bot,
+  wecom-aibot-sdk,
+  lark-oapi,
+  dingtalk-stream,
+  slack-sdk,
+  slackify-markdown,
+  qq-botpy,
+  python-socketio,
+  msgpack,
+  python-socks,
+  socksio,
+  websocket-client,
+  zulip,
+  pyjwt,
+  qrcode,
+  # Tests
+  git,
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "deeptutor";
+  version = "1.4.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "HKUDS";
+    repo = "DeepTutor";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-7LwXsYAKTIj7jvuF5t0dzplVu8Ww+rh92cMJyFHHHrM=";
+  };
+
+  build-system = [ setuptools ];
+
+  dependencies = [
+    pyyaml
+    jinja2
+    openai
+    tiktoken
+    aiohttp
+    httpx
+    requests
+    ddgs
+    nest-asyncio
+    tenacity
+    pydantic
+    pydantic-settings
+    aiosqlite
+    typer
+    rich
+    prompt-toolkit
+    pyte
+    anthropic
+    dashscope
+    perplexityai
+    oauth-cli-kit
+    llama-index
+    llama-index-retrievers-bm25
+    pymupdf
+    numpy
+    arxiv
+    python-docx
+    openpyxl
+    python-pptx
+    pypdf
+    pdfplumber
+    reportlab
+    defusedxml
+    fastapi
+    uvicorn
+    websockets
+    python-multipart
+    bcrypt
+    python-jose
+    pocketbase
+    loguru
+    json-repair
+  ]
+  ++ python-jose.optional-dependencies.cryptography;
+
+  optional-dependencies = {
+    partners = [
+      mcp
+      python-telegram-bot
+      wecom-aibot-sdk
+      lark-oapi
+      dingtalk-stream
+      slack-sdk
+      slackify-markdown
+      qq-botpy
+      python-socketio
+      msgpack
+      python-socks
+      socksio
+      websocket-client
+      zulip
+      pyjwt
+      qrcode
+    ]
+    ++ python-telegram-bot.optional-dependencies.socks
+    ++ pyjwt.optional-dependencies.crypto;
+  };
+  pythonRelaxDeps = [
+    "json-repair"
+  ];
+
+  nativeCheckInputs = [
+    pytestCheckHook
+    pytest-asyncio
+    git
+  ]
+  ++ finalAttrs.passthru.optional-dependencies.partners;
+  pytestFlags = [
+    "--import-mode=importlib"
+  ];
+  pythonImportsCheck = [ "deeptutor" ];
+  enabledTestPaths = [
+    "tests"
+  ];
+  disabledTestPaths = [
+    "tests/scripts/test_cli_kit.py" # Missing _cli_kit.py file
+    "tests/services/rag/test_llamaindex_storage_layout.py" # KeyError: 'storage_path
+    "tests/services/config/test_chat_params_config.py" # Strict params requrements
+    "tests/services/search/test_web_search_runtime.py" # Regex error
+    "tests/services/test_prompt_manager.py" # Importing prompt fails becouse of wrong naming
+  ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Agent-native, Open-sourced Personalized Tutoring";
+    mainProgram = "deeptutor";
+    homepage = "https://github.com/HKUDS/DeepTutor";
+    changelog = "https://github.com/HKUDS/DeepTutor/releases/tag/${finalAttrs.src.tag}";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [
+      LodWKobku
+    ];
+  };
+})
diff --git a/pkgs/top-level/python-aliases.nix b/pkgs/top-level/python-aliases.nix
index 39dd35b5823b..d6b9aaaf5128 100644
--- a/pkgs/top-level/python-aliases.nix
+++ b/pkgs/top-level/python-aliases.nix
@@ -192,6 +192,7 @@ mapAliases {
   debian = throw "'debian' has been renamed to/replaced by 'python-debian'"; # Converted to throw 2025-10-29
   dedupe-pylbfgs = pylbfgs; # added 2026-06-28
   deepsearch-glm = throw "'deepsearch-glm' has been removed due to lack of upstream maintenance"; # Added 2025-03-04
+  DeepTutor = throw "'DeepTutor' has been renamed to/replaced by 'deeptutor'"; # added 2026-06-25
   deezer-python-async = throw "'deezer-python-async' has been removed because Music-Assistant moved to deezer-python-gql"; # Added 2026-08-21
   derpconf = throw "'derpconf' has been removed because it is unmaintained upstream"; # Added 2026-09-05
   detectron2 = throw "'detectron2' has been removed because it is unmaintained upstream"; # Added 2026-09-06
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 2d0fabacb159..ee55ff08134f 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -4304,6 +4304,8 @@ self: super: with self; {
 
   deeptoolsintervals = callPackage ../development/python-modules/deeptoolsintervals { };
 
+  deeptutor = callPackage ../development/python-modules/deeptutor { };
+
   deepwave = callPackage ../development/python-modules/deepwave { };
 
   deezer-py = callPackage ../development/python-modules/deezer-py { };
