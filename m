From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lean-lsp-mcp: init at 0.26.1
Date: Wed, 15 Apr 2026 08:41:30 +0000
Message-ID: <510225.patch.c48719595fd5@nixpkgs.nixlore.dev>
In-Reply-To: <510225@nixpkgs.nixlore.dev>
References: <510225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510225/commits/c48719595fd5dbf9655f07f9f008042f2724405e
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/le/lean-lsp-mcp/package.nix | 47 ++++++++++++++++++++++++
 1 file changed, 47 insertions(+)
 create mode 100644 pkgs/by-name/le/lean-lsp-mcp/package.nix

diff --git a/pkgs/by-name/le/lean-lsp-mcp/package.nix b/pkgs/by-name/le/lean-lsp-mcp/package.nix
new file mode 100644
index 000000000000..c1d2d46c1cd9
--- /dev/null
+++ b/pkgs/by-name/le/lean-lsp-mcp/package.nix
@@ -0,0 +1,47 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "lean-lsp-mcp";
+  version = "0.26.1";
+  pyproject = true;
+
+  __structuredAttrs = true;
+
+  src = fetchFromGitHub {
+    owner = "oOo0oOo";
+    repo = "lean-lsp-mcp";
+    tag = "v${finalAttrs.version}";
+    hash = "sha256-OHbD6HujkXsqe8XpNr1bn+Pel2tbkX7tBapCcUe234o=";
+  };
+
+  build-system = with python3Packages; [ setuptools ];
+
+  dependencies = with python3Packages; [
+    leanclient
+    mcp
+    orjson
+    certifi
+  ];
+
+  pythonRelaxDeps = [
+    "mcp"
+    "leanclient"
+  ];
+
+  # Tests require a real Lean toolchain
+  doCheck = false;
+
+  pythonImportsCheck = [ "lean_lsp_mcp" ];
+
+  meta = {
+    description = "MCP server for the Lean theorem prover via the Lean LSP";
+    homepage = "https://github.com/oOo0oOo/lean-lsp-mcp";
+    license = lib.licenses.mit;
+    maintainers = with lib.maintainers; [ remix7531 ];
+    mainProgram = "lean-lsp-mcp";
+  };
+})
