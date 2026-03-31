From: "macbucheron1" <nathandeprat@hotmail.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exegol-mcp: init at 1.0.0
Date: Tue, 31 Mar 2026 11:37:39 +0000
Message-ID: <505277.patch.4ebb34526251@nixpkgs.nixlore.dev>
In-Reply-To: <505277@nixpkgs.nixlore.dev>
References: <505277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/505277/commits/4ebb3452625165c9240f9ce9ed93cc14ce4f1158
X-GitHub-Login: Macbucheron1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ex/exegol-mcp/package.nix | 50 ++++++++++++++++++++++++++
 1 file changed, 50 insertions(+)
 create mode 100644 pkgs/by-name/ex/exegol-mcp/package.nix

diff --git a/pkgs/by-name/ex/exegol-mcp/package.nix b/pkgs/by-name/ex/exegol-mcp/package.nix
new file mode 100644
index 000000000000..4149bb81edff
--- /dev/null
+++ b/pkgs/by-name/ex/exegol-mcp/package.nix
@@ -0,0 +1,50 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+  exegol,
+}:
+python3Packages.buildPythonApplication rec {
+  pname = "exegol-mcp";
+  version = "1.0.0";
+  pyproject = true;
+
+  src = fetchFromGitHub {
+    owner = "ThePorgs";
+    repo = "Exegol-MCP";
+    tag = version;
+    hash = "sha256-A8mF6EJps7IUhgrk1Y6vic6JlS0bpxTq7CL1NEuC4qk=";
+  };
+
+  build-system = with python3Packages; [ pdm-backend ];
+
+  dependencies =
+    with python3Packages;
+    [
+      mcp
+    ]
+    ++ [ exegol ];
+
+  doCheck = true;
+
+  pythonImportsCheck = [ "exegol_mcp" ];
+
+  meta = {
+    description = "MCP server for Exegol";
+    homepage = "https://github.com/ThePorgs/Exegol-MCP";
+    changelog = "https://github.com/ThePorgs/Exegol-MCP/releases/tag/${src.tag}";
+    license = with lib.licenses; [
+      gpl3Only
+      {
+        fullName = "Exegol Software License (ESL) - Version 1.0";
+        url = "https://docs.exegol.com/legal/software-license";
+        free = false;
+        redistributable = false;
+      }
+    ];
+    mainProgram = "exegol-mcp";
+    maintainers = with lib.maintainers; [
+      macbucheron
+    ];
+  };
+}
