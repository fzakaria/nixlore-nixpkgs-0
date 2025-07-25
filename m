From: "nooneknows" <157999171+nooneknowspeter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] talculate: init at 0.2.0
Date: Fri, 25 Jul 2025 18:48:23 +0000
Message-ID: <428421.patch.797e118a69d2@nixpkgs.nixlore.dev>
In-Reply-To: <428421@nixpkgs.nixlore.dev>
References: <428421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/428421/commits/797e118a69d22568353fde1595cf285b14bb5697
X-GitHub-Login: nooneknowspeter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/talculate/package.nix | 68 +++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)
 create mode 100644 pkgs/by-name/ta/talculate/package.nix

diff --git a/pkgs/by-name/ta/talculate/package.nix b/pkgs/by-name/ta/talculate/package.nix
new file mode 100644
index 000000000000..3b1ba39d3aca
--- /dev/null
+++ b/pkgs/by-name/ta/talculate/package.nix
@@ -0,0 +1,68 @@
+{
+  lib,
+  python3,
+  fetchFromGitHub,
+  fetchPypi,
+}:
+
+let
+  textual = python3.pkgs.textual.overridePythonAttrs (old: {
+    version = "3.7.0";
+    src = fetchPypi {
+      pname = "textual";
+      version = "3.7.0";
+      sha256 = "sha256-1ctxC0aRotm5B1/y3J6+zy2DaciTrzNU2tNElgyR18k=";
+    };
+    # https://github.com/NixOS/nixpkgs/pull/425777
+    doCheck = false; # tests fail
+  });
+
+  tree-sitter = python3.pkgs.tree-sitter.overridePythonAttrs (old: {
+    version = "0.21.0";
+    src = fetchPypi {
+      pname = "tree-sitter";
+      version = "0.21.0";
+      sha256 = "sha256-x07J7/MODFufAO5XjMpk3zIrmIXIoVNkosU39IWrzHc=";
+    };
+    doCheck = false; # tests fail
+  });
+in
+
+python3.pkgs.buildPythonApplication rec {
+  pname = "talculate";
+  version = "0.2.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "nooneknowspeter";
+    repo = "talculate";
+    rev = version;
+    hash = "sha256-f5WCOKfZHkCvCwRoq2GKOjklCTJKKcyPyqXDt2jDlKg=";
+  };
+
+  build-system = [
+    python3.pkgs.poetry-core
+  ];
+
+  dependencies = with python3.pkgs; [
+    pyperclip
+    pyyaml
+    rich
+    textual
+    tree-sitter
+    xdg
+  ];
+
+  pythonImportsCheck = [
+    "talculate"
+  ];
+
+  meta = {
+    description = "A programmer oriented tui calculator. simple keys. minimal ui";
+    homepage = "https://github.com/nooneknowspeter/talculate";
+    changelog = "https://github.com/nooneknowspeter/talculate/blob/${src.rev}/CHANGELOG.md";
+    license = lib.licenses.unfree;
+    maintainers = with lib.maintainers; [ nooneknowspeter ];
+    mainProgram = "talc";
+  };
+}
