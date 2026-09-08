From: "gquetel" <quetel.gregor@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.giskard-llm: init at 1.0.0
Date: Tue, 08 Sep 2026 17:15:25 +0000
Message-ID: <561333.patch.0f13473e2860@nixpkgs.nixlore.dev>
In-Reply-To: <561333@nixpkgs.nixlore.dev>
References: <561333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561333/commits/0f13473e2860a5ae68009023bc5e25d07ba5a005
X-GitHub-Login: gquetel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/giskard-llm/default.nix    | 84 +++++++++++++++++++
 pkgs/top-level/python-packages.nix            |  2 +
 2 files changed, 86 insertions(+)
 create mode 100644 pkgs/development/python-modules/giskard-llm/default.nix

diff --git a/pkgs/development/python-modules/giskard-llm/default.nix b/pkgs/development/python-modules/giskard-llm/default.nix
new file mode 100644
index 000000000000..82e0457d4283
--- /dev/null
+++ b/pkgs/development/python-modules/giskard-llm/default.nix
@@ -0,0 +1,84 @@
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
+  giskard-core,
+  pydantic,
+
+  # optional-dependencies
+  anthropic,
+  openai,
+
+  # tests
+  pytest-asyncio,
+  pytestCheckHook,
+}:
+
+buildPythonPackage (finalAttrs: {
+  pname = "giskard-llm";
+  version = "1.0.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  disabled = pythonOlder "3.12";
+
+  src = fetchFromGitHub {
+    owner = "Giskard-AI";
+    repo = "giskard-oss";
+    tag = "giskard-llm/v${finalAttrs.version}";
+    hash = "sha256-alH/c9hc6/h/Z5QRxqMAbJYY4fpXsFcp8YDgENwmGVQ=";
+  };
+
+  # All the giskard libraries are in one repository.
+  sourceRoot = "${finalAttrs.src.name}/libs/giskard-llm";
+
+  build-system = [ hatchling ];
+
+  dependencies = [
+    giskard-core
+    pydantic
+  ];
+
+  # The google and all extras need google-genai 2.x. nixpkgs has 1.x.
+  optional-dependencies = {
+    openai = [ openai ];
+    anthropic = [ anthropic ];
+    azure = [ openai ];
+  };
+
+  nativeCheckInputs = [
+    anthropic
+    openai
+    pytest-asyncio
+    pytestCheckHook
+  ];
+
+  # Don't attempt connections during build.
+  env.DO_NOT_TRACK = "1";
+
+  disabledTestPaths = [
+    # These tests call the provider APIs.
+    "tests/functional"
+    # These tests look for google-genai 2.x. nixpkgs has 1.x, so pytest fails
+    # when it loads them.
+    "tests/test_smoke.py"
+    "tests/translators/test_google_chat.py"
+    "tests/translators/test_google_response.py"
+  ];
+
+  pythonImportsCheck = [ "giskard.llm" ];
+
+  meta = {
+    description = "Routing layer for LLM providers used by the Giskard libraries";
+    homepage = "https://github.com/Giskard-AI/giskard-oss";
+    changelog = "https://github.com/Giskard-AI/giskard-oss/blob/${finalAttrs.src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ gquetel ];
+  };
+})
diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
index 35b7ebf199dd..e554febd4ec6 100644
--- a/pkgs/top-level/python-packages.nix
+++ b/pkgs/top-level/python-packages.nix
@@ -6841,6 +6841,8 @@ self: super: with self; {
 
   giskard-core = callPackage ../development/python-modules/giskard-core { };
 
+  giskard-llm = callPackage ../development/python-modules/giskard-llm { };
+
   git-annex-adapter = callPackage ../development/python-modules/git-annex-adapter { };
 
   git-dummy = callPackage ../development/python-modules/git-dummy { };
