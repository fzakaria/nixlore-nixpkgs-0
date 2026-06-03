From: "Sam Estep" <sam@samestep.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] claude-code-log: init at 1.4.0
Date: Wed, 03 Jun 2026 14:26:39 +0000
Message-ID: <527586.patch.0ae670466055@nixpkgs.nixlore.dev>
In-Reply-To: <527586@nixpkgs.nixlore.dev>
References: <527586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/527586/commits/0ae670466055741bf3984a0aec5f235d069a33d6
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude:opus-4.8
---
 pkgs/by-name/cl/claude-code-log/package.nix | 51 +++++++++++++++++++++
 1 file changed, 51 insertions(+)
 create mode 100644 pkgs/by-name/cl/claude-code-log/package.nix

diff --git a/pkgs/by-name/cl/claude-code-log/package.nix b/pkgs/by-name/cl/claude-code-log/package.nix
new file mode 100644
index 000000000000..69ec5a15bbb1
--- /dev/null
+++ b/pkgs/by-name/cl/claude-code-log/package.nix
@@ -0,0 +1,51 @@
+{
+  fetchFromGitHub,
+  lib,
+  python3Packages,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "claude-code-log";
+  version = "1.4.0";
+  pyproject = true;
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "daaain";
+    repo = "claude-code-log";
+    tag = finalAttrs.version;
+    hash = "sha256-ZKf3y9AI3xiez2zIWWEmqJnJgLrPy+Dx52Bi8ryhPiY=";
+  };
+
+  build-system = [ python3Packages.hatchling ];
+
+  dependencies = with python3Packages; [
+    click
+    dateparser
+    gitpython
+    jinja2
+    mistune
+    packaging
+    pydantic
+    pygments
+    textual
+    toml
+  ];
+
+  nativeCheckInputs = [ versionCheckHook ];
+
+  pythonImportsCheck = [
+    "claude_code_log.cli" # Entrypoint.
+    "claude_code_log.tui" # Not eagerly imported by the CLI module.
+  ];
+
+  meta = {
+    description = "Convert Claude Code transcript JSONL files into HTML, Markdown, or JSON";
+    homepage = "https://github.com/daaain/claude-code-log";
+    changelog = "https://github.com/daaain/claude-code-log/releases/tag/${finalAttrs.version}";
+    license = lib.licenses.mit;
+    mainProgram = "claude-code-log";
+    maintainers = with lib.maintainers; [ samestep ];
+  };
+})
