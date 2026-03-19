From: "superherointj" <sergiomarcelo@ya.ru>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] minimax-coding-plan-mcp: init at 0-unstable-2026-02-10
Date: Thu, 19 Mar 2026 22:57:56 +0000
Message-ID: <501452.patch.9b69555f201b@nixpkgs.nixlore.dev>
In-Reply-To: <501452@nixpkgs.nixlore.dev>
References: <501452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/501452/commits/9b69555f201b2edf0d68670fc1d2cc234cbcd794
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mi/minimax-coding-plan-mcp/package.nix    | 36 +++++++++++++++++++
 1 file changed, 36 insertions(+)
 create mode 100644 pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix

diff --git a/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
new file mode 100644
index 000000000000..af9717ff4a3f
--- /dev/null
+++ b/pkgs/by-name/mi/minimax-coding-plan-mcp/package.nix
@@ -0,0 +1,36 @@
+{
+  lib,
+  fetchFromGitHub,
+  python3Packages,
+}:
+
+python3Packages.buildPythonApplication (finalAttrs: {
+  pname = "minimax-coding-plan-mcp";
+  version = "0-unstable-2026-02-10";
+
+  src = fetchFromGitHub {
+    owner = "MiniMax-AI";
+    repo = "MiniMax-Coding-Plan-MCP";
+    rev = "fbac3b3e56922a1249e00eebe07d9ee68f4768dc";
+    hash = "sha256-pxXeakBfn2FYAiznuJyBy58FkoV/Sx1zSYaSFDZUJX0=";
+  };
+
+  pyproject = true;
+  build-system = [ python3Packages.setuptools ];
+
+  dependencies = with python3Packages; [
+    mcp
+    python-dotenv
+    requests
+  ];
+
+  pythonImportsCheck = [ "minimax_mcp" ];
+
+  meta = {
+    description = "MiniMax MCP server for coding-plan users with web search and image understanding";
+    homepage = "https://github.com/MiniMax-AI/MiniMax-Coding-Plan-MCP";
+    license = lib.licenses.mit;
+    maintainers = [ ];
+    mainProgram = "minimax-coding-plan-mcp";
+  };
+})
