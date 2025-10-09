From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] jiratui: init at 1.2.0
Date: Thu, 09 Oct 2025 15:10:27 +0000
Message-ID: <450337.patch.bf2b7d4ddb2f@nixpkgs.nixlore.dev>
In-Reply-To: <450337@nixpkgs.nixlore.dev>
References: <450337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/450337/commits/bf2b7d4ddb2feb1a0ed63a65073b78dace5000dc
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ji/jiratui/package.nix | 58 +++++++++++++++++++++++++++++
 1 file changed, 58 insertions(+)
 create mode 100644 pkgs/by-name/ji/jiratui/package.nix

diff --git a/pkgs/by-name/ji/jiratui/package.nix b/pkgs/by-name/ji/jiratui/package.nix
new file mode 100644
index 000000000000..1754c018ae74
--- /dev/null
+++ b/pkgs/by-name/ji/jiratui/package.nix
@@ -0,0 +1,58 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "jiratui";
+  version = "1.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "whyisdifficult";
+    repo = "jiratui";
+    tag = "v${version}";
+    hash = "sha256-2Fxf1pH2HCKtaJ1RYxUPJSuOrTmoy4RBXCLKLQKpwds=";
+  };
+
+  build-system = with python3Packages; [
+    uv-build
+  ];
+
+  dependencies =
+    with python3Packages;
+    [
+      click
+      httpx
+      pyaml
+      pydantic-settings
+      python-dateutil
+      python-json-logger
+      textual
+      xdg-base-dirs
+    ]
+    ++ textual.optional-dependencies.syntax;
+
+  pythonRelaxDeps = [
+    "click"
+  ];
+
+  pythonImportsCheck = [
+    "jiratui"
+  ];
+
+  doInstallCheck = true;
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  versionCheckProgramArg = "version";
+
+  meta = {
+    description = "A Textual User Interface for interacting with Atlassian Jira from your shell";
+    homepage = "https://github.com/whyisdifficult/jiratui";
+    changelog = "https://github.com/whyisdifficult/jiratui/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "jiratui";
+  };
+}
