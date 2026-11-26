From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/93] agentic-radar: init at 0.14.2
Date: Thu, 26 Nov 2026 10:37:06 +0000
Message-ID: <593545.patch.82ce9230a453@nixpkgs.nixlore.dev>
In-Reply-To: <593545@nixpkgs.nixlore.dev>
References: <593545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593545/commits/82ce9230a45333b91d42cba6f811c3e4efcdbdd4
X-GitHub-Login: cktiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security scanner for LLM agentic workflows

https://github.com/splx-ai/agentic-radar
---
 pkgs/by-name/ag/agentic-radar/package.nix | 61 +++++++++++++++++++++++
 1 file changed, 61 insertions(+)
 create mode 100644 pkgs/by-name/ag/agentic-radar/package.nix

diff --git a/pkgs/by-name/ag/agentic-radar/package.nix b/pkgs/by-name/ag/agentic-radar/package.nix
new file mode 100644
index 000000000000..7fe2c95bf48d
--- /dev/null
+++ b/pkgs/by-name/ag/agentic-radar/package.nix
@@ -0,0 +1,61 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "agentic-radar";
+  version = "0.14.2";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "splx-ai";
+    repo = "agentic-radar";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-YRdTWQdG3CwCl76t1FkuvP7w1nKhcWFBqx6aErPitog=";
+  };
+
+  pythonRelaxDeps = [
+    "websockets"
+    "importlib-resources"
+    "openai"
+    "rich"
+  ];
+
+  pythonRemoveDeps = [
+    "dotenv"
+    "typer-slim"
+  ];
+
+  build-system = with python3Packages; [ poetry-core ];
+
+  dependencies = with python3Packages; [
+    # crewai-tools  # Optional dependency
+    importlib-resources
+    jinja2
+    openai
+    openai-agents
+    pydantic
+    python-dotenv
+    pyyaml
+    rich
+    typer
+  ];
+
+  nativeCheckInputs = with python3Packages; [ pytestCheckHook ];
+
+  pythonImportsCheck = [ "agentic_radar" ];
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Security scanner for LLM agentic workflows";
+    homepage = "https://github.com/splx-ai/agentic-radar";
+    changelog = "https://github.com/splx-ai/agentic-radar/blob/${finalAttrs.src.rev}/CHANGELOG.md";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ fab ];
+    mainProgram = "agentic-radar";
+  };
+})
