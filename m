From: "Pui Yong Qing" <puiyongqing@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] lexy: init at 0.5.1
Date: Mon, 03 Nov 2025 15:35:37 +0000
Message-ID: <458137.patch.ad1e1b09112a@nixpkgs.nixlore.dev>
In-Reply-To: <458137@nixpkgs.nixlore.dev>
References: <458137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458137/commits/ad1e1b09112a68da704f8fe821c728dba67b66cd
X-GitHub-Login: puiyq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lexy/package.nix | 59 ++++++++++++++++++++++++++++++++
 1 file changed, 59 insertions(+)
 create mode 100644 pkgs/by-name/le/lexy/package.nix

diff --git a/pkgs/by-name/le/lexy/package.nix b/pkgs/by-name/le/lexy/package.nix
new file mode 100644
index 000000000000..cffb6a89c86a
--- /dev/null
+++ b/pkgs/by-name/le/lexy/package.nix
@@ -0,0 +1,59 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+  nix-update-script,
+  versionCheckHook,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "lexy";
+  version = "0.5.1";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "antoniorodr";
+    repo = "lexy";
+    tag = "v${version}";
+    hash = "sha256-r6Jy37Ici7l0jlQiGdF0YlbViW0Tl+0UwHMAe59YoKc=";
+  };
+
+  build-system = [
+    python3Packages.setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    beautifulsoup4
+    click
+    requests
+    typer
+    tomlkit
+  ];
+
+  optional-dependencies = with python3Packages; {
+    docs = [
+      mkdocs
+      mkdocs-awesome-nav
+      mkdocs-material
+    ];
+  };
+
+  pythonImportsCheck = [
+    "lexy"
+  ];
+
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+  versionCheckProgramArg = "--version";
+
+  passthru.updateScript = nix-update-script { };
+
+  meta = {
+    description = "Lightweight CLI tool that fetches programming tutorials from \"Learn X in Y Minutes\" directly into your terminal";
+    homepage = "https://github.com/antoniorodr/lexy.git";
+    changelog = "https://github.com/antoniorodr/lexy/blob/v${version}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ puiyq ];
+    mainProgram = "lexy";
+  };
+}
