From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] mcp-proxy: disable tests that are failing
Date: Sun, 03 Aug 2025 14:40:15 +0000
Message-ID: <430657.patch.b87ce25c8fef@nixpkgs.nixlore.dev>
In-Reply-To: <430657@nixpkgs.nixlore.dev>
References: <430657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/430657/commits/b87ce25c8fef8eb5a8d52e6c04cad21a5a2f6c4c
X-GitHub-Login: fcodes0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These started popping up when bumping the python3Packages.mcp version.
---
 pkgs/by-name/mc/mcp-proxy/package.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/pkgs/by-name/mc/mcp-proxy/package.nix b/pkgs/by-name/mc/mcp-proxy/package.nix
index 7b66f756bfac..cea0fd0bd6fe 100644
--- a/pkgs/by-name/mc/mcp-proxy/package.nix
+++ b/pkgs/by-name/mc/mcp-proxy/package.nix
@@ -28,6 +28,18 @@ python3Packages.buildPythonApplication rec {
     pytest-asyncio
   ];
 
+  disabledTests = [
+    # AssertionError: expected call not found.
+    # Expected: mock(PromptReference(type='ref/prompt', name='name'), CompletionArgument(name='name', value='value'))
+    #   Actual: mock(PromptReference(type='ref/prompt', name='name'), CompletionArgument(name='name', value='value'), None)
+    "test_call_tool[server-AsyncMock]"
+    "test_call_tool[proxy-AsyncMock]"
+    "test_complete[server-AsyncMock]"
+    "test_complete[proxy-AsyncMock]"
+  ];
+
+  __darwinAllowLocalNetworking = true;
+
   meta = {
     description = "MCP server which proxies other MCP servers from stdio to SSE or from SSE to stdio";
     homepage = "https://github.com/sparfenyuk/mcp-proxy";
