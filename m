From: "Oleksii Filonenko" <12615679+Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] specify-cli: init at 0.0.52
Date: Wed, 24 Sep 2025 09:45:15 +0000
Message-ID: <445754.patch.077439dcc119@nixpkgs.nixlore.dev>
In-Reply-To: <445754@nixpkgs.nixlore.dev>
References: <445754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/445754/commits/077439dcc1192cac611c826a6b87d71be73f9a65
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggestions from @dotlambda

Co-Authored-By: dotlambda <dotlambda@users.noreply.github.com>
---
 pkgs/by-name/sp/specify-cli/package.nix | 45 +++++++++++++++++++++++++
 1 file changed, 45 insertions(+)
 create mode 100644 pkgs/by-name/sp/specify-cli/package.nix

diff --git a/pkgs/by-name/sp/specify-cli/package.nix b/pkgs/by-name/sp/specify-cli/package.nix
new file mode 100644
index 000000000000..5d07a0bbdc6b
--- /dev/null
+++ b/pkgs/by-name/sp/specify-cli/package.nix
@@ -0,0 +1,45 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication rec {
+  pname = "specify-cli";
+  version = "0.0.52";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "github";
+    repo = "spec-kit";
+    tag = "v${version}";
+    hash = "sha256-Z940x+CuJWTYFrvaCvdOazRstfLFUhcCnipiE3dlvR4=";
+  };
+
+  build-system = [
+    python3Packages.hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    httpx
+    httpx.optional-dependencies.socks
+    platformdirs
+    readchar
+    rich
+    truststore
+    typer
+  ];
+
+  pythonImportsCheck = [
+    "specify_cli"
+  ];
+
+  meta = {
+    description = "Tool to bootstrap your projects for Spec-Driven Development (SDD)";
+    homepage = "https://github.com/github/spec-kit";
+    changelog = "https://github.com/github/spec-kit/blob/${src.tag}/CHANGELOG.md";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ Br1ght0ne ];
+    mainProgram = "specify";
+  };
+}
