From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/12] python3Packages.pqc-audit: fix build with mcp v2
Date: Fri, 16 Oct 2026 22:08:15 +0000
Message-ID: <575004.patch.e53cc4110a19@nixpkgs.nixlore.dev>
In-Reply-To: <575004@nixpkgs.nixlore.dev>
References: <575004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/575004/commits/e53cc4110a1945d67261bd6755e82af6d8906682
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pqc-audit/default.nix      |  5 +++
 .../pqc-audit/mcp-v2-compat.patch             | 35 +++++++++++++++++++
 2 files changed, 40 insertions(+)
 create mode 100644 pkgs/development/python-modules/pqc-audit/mcp-v2-compat.patch

diff --git a/pkgs/development/python-modules/pqc-audit/default.nix b/pkgs/development/python-modules/pqc-audit/default.nix
index 9a0f7540a2ff..c9df403868f6 100644
--- a/pkgs/development/python-modules/pqc-audit/default.nix
+++ b/pkgs/development/python-modules/pqc-audit/default.nix
@@ -24,6 +24,11 @@ buildPythonPackage (finalAttrs: {
     hash = "sha256-6Nm73BvFNh8gxxWBzuvIBCJLCxO2px+H4c9iRYIMxi8=";
   };
 
+  patches = [
+    # https://github.com/rauleteee/pqc-scanner/pull/1
+    ./mcp-v2-compat.patch
+  ];
+
   build-system = [ setuptools ];
 
   dependencies = [ rich ];
diff --git a/pkgs/development/python-modules/pqc-audit/mcp-v2-compat.patch b/pkgs/development/python-modules/pqc-audit/mcp-v2-compat.patch
new file mode 100644
index 000000000000..1bffe41eef93
--- /dev/null
+++ b/pkgs/development/python-modules/pqc-audit/mcp-v2-compat.patch
@@ -0,0 +1,35 @@
+diff --git a/src/pqc_scanner/interfaces/mcp_server.py b/src/pqc_scanner/interfaces/mcp_server.py
+index bfb31d9..48a7096 100644
+--- a/src/pqc_scanner/interfaces/mcp_server.py
++++ b/src/pqc_scanner/interfaces/mcp_server.py
+@@ -11,12 +11,12 @@ Run the server (stdio transport) with ``pqc-audit-mcp`` or
+ 
+ from __future__ import annotations
+ 
+-from mcp.server.fastmcp import FastMCP
++from mcp.server.mcpserver import MCPServer
+ 
+ from pqc_scanner import scan, to_cbom
+ from pqc_scanner.outputs.report import summarize
+ 
+-mcp = FastMCP(
++mcp = MCPServer(
+     "pqc-audit",
+     instructions=(
+         "Detects quantum-vulnerable cryptography (RSA, ECC, DH, Ed25519, …) across "
+diff --git a/tests/test_mcp.py b/tests/test_mcp.py
+index cf904d9..e52642d 100644
+--- a/tests/test_mcp.py
++++ b/tests/test_mcp.py
+@@ -43,9 +43,9 @@ def test_call_tool_through_mcp_dispatch():
+     # Exercise the actual MCP tool-dispatch path, not just the Python function.
+     # FastMCP returns a list of content blocks; a dict result is serialized to
+     # JSON in a TextContent block.
+-    blocks = asyncio.run(
++    result = asyncio.run(
+         mcp_server.mcp.call_tool("scan_repository", {"path": str(EXAMPLES)})
+     )
+-    payload = json.loads(blocks[0].text)
++    payload = json.loads(result.content[0].text)
+     assert payload["summary"]["CRITICAL"] >= 1
+     assert payload["verdict"].startswith("quantum-critical")
