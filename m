From: "remix7531" <131352678+remix7531@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] rocq-mcp: init at 0.2.1-unstable-2026-05-06
Date: Mon, 18 May 2026 09:53:02 +0000
Message-ID: <521507.patch.34e8485677f4@nixpkgs.nixlore.dev>
In-Reply-To: <521507@nixpkgs.nixlore.dev>
References: <521507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521507/commits/34e8485677f4cd78875bd922ec3da83dcfd369af
X-GitHub-Login: remix7531
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MCP server for Rocq/Coq proof development.
---
 pkgs/by-name/ro/rocq-mcp/package.nix | 41 ++++++++++++++++++++++++++++
 1 file changed, 41 insertions(+)
 create mode 100644 pkgs/by-name/ro/rocq-mcp/package.nix

diff --git a/pkgs/by-name/ro/rocq-mcp/package.nix b/pkgs/by-name/ro/rocq-mcp/package.nix
new file mode 100644
index 000000000000..03d11552581e
--- /dev/null
+++ b/pkgs/by-name/ro/rocq-mcp/package.nix
@@ -0,0 +1,41 @@
+{
+  lib,
+  python3Packages,
+  fetchFromGitHub,
+}:
+
+python3Packages.buildPythonApplication {
+  pname = "rocq-mcp";
+  version = "0.2.1-unstable-2026-05-06";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "LLM4Rocq";
+    repo = "rocq-mcp";
+    rev = "612dec76009237e89c52a85bd29c10a75e712831";
+    hash = "sha256-UdlwMv+bceC0xLTL+5q2l+1gKYrs6ChKAb01fIC+7dU=";
+  };
+
+  build-system = with python3Packages; [
+    setuptools
+  ];
+
+  dependencies = with python3Packages; [
+    fastmcp
+    psutil
+    pytanque
+  ];
+
+  # Tests require a running pet-server (Petanque/coq-lsp).
+  doCheck = false;
+
+  pythonImportsCheck = [ "rocq_mcp" ];
+
+  meta = {
+    description = "MCP server for Rocq/Coq proof development";
+    homepage = "https://github.com/LLM4Rocq/rocq-mcp";
+    license = lib.licenses.asl20;
+    maintainers = with lib.maintainers; [ remix7531 ];
+    mainProgram = "rocq-mcp";
+  };
+}
