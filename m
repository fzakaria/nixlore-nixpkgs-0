From: "Pol Dellaiera" <pol.dellaiera@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] mcp-server-git: init at 2026.1.26
Date: Thu, 02 Apr 2026 19:35:25 +0000
Message-ID: <506102.patch.ef9aa3ae88f3@nixpkgs.nixlore.dev>
In-Reply-To: <506102@nixpkgs.nixlore.dev>
References: <506102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506102/commits/ef9aa3ae88f3c2dc3a2b99d0f9c19166d06c7ec4
X-GitHub-Login: drupol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcp-server-git/package.nix | 47 ++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/mc/mcp-server-git/package.nix

diff --git a/pkgs/by-name/mc/mcp-server-git/package.nix b/pkgs/by-name/mc/mcp-server-git/package.nix
new file mode 100644
index 000000000000..f5f78899a692
--- /dev/null
+++ b/pkgs/by-name/mc/mcp-server-git/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "mcp-server-git";
+  version = "2026.1.26";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "modelcontextprotocol";
+    repo = "servers";
+    tag = finalAttrs.version;
+    hash = "sha256-uULXUEHFZpYm/fmF6PkOFCxS+B+0q3dMveLG+3JHrhk=";
+  };
+
+  sourceRoot = "${finalAttrs.src.name}/src/git/";
+
+  build-system = with python3Packages; [
+    hatchling
+  ];
+
+  dependencies = with python3Packages; [
+    click
+    gitpython
+    mcp
+    pydantic
+  ];
+
+  nativeCheckInputs = with python3Packages; [
+    pytestCheckHook
+  ];
+
+  pythonImportsCheck = [ "mcp_server_git" ];
+
+  meta = {
+    changelog = "https://github.com/modelcontextprotocol/servers/releases/tag/${finalAttrs.version}";
+    description = "Model Context Protocol server providing tools to read, search, and manipulate Git repositories programmatically via LLMs";
+    homepage = "https://github.com/modelcontextprotocol/servers";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ drupol ];
+    mainProgram = "mcp-server-git";
+    platforms = lib.platforms.all;
+  };
+})
