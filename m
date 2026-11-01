From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/prometheus: add prometheus-mcp test
Date: Sun, 01 Nov 2026 00:25:54 +0000
Message-ID: <581602.patch.620aa4682646@nixpkgs.nixlore.dev>
In-Reply-To: <581602@nixpkgs.nixlore.dev>
References: <581602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581602/commits/620aa4682646596dec75b9692ce7d0b32da82059
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/prometheus/default.nix         |  1 +
 nixos/tests/prometheus/mcp.nix             | 91 ++++++++++++++++++++++
 pkgs/by-name/pr/prometheus-mcp/package.nix |  8 +-
 3 files changed, 99 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/prometheus/mcp.nix

diff --git a/nixos/tests/prometheus/default.nix b/nixos/tests/prometheus/default.nix
index 2a9e81ca7c37..e215d9d71c2e 100644
--- a/nixos/tests/prometheus/default.nix
+++ b/nixos/tests/prometheus/default.nix
@@ -5,6 +5,7 @@
   alertmanager-ntfy = runTest ./alertmanager-ntfy.nix;
   config-reload = runTest ./config-reload.nix;
   federation = runTest ./federation.nix;
+  mcp = runTest ./mcp.nix;
   prometheus-pair = runTest ./prometheus-pair.nix;
   pushgateway = runTest ./pushgateway.nix;
   remote-write = runTest ./remote-write.nix;
diff --git a/nixos/tests/prometheus/mcp.nix b/nixos/tests/prometheus/mcp.nix
new file mode 100644
index 000000000000..900248ab314d
--- /dev/null
+++ b/nixos/tests/prometheus/mcp.nix
@@ -0,0 +1,91 @@
+{ lib, pkgs, ... }:
+
+let
+  mcpClient =
+    pkgs.writers.writePython3Bin "prometheus-mcp-client"
+      {
+        libraries = [ pkgs.python3Packages.mcp ];
+        flakeIgnore = [ "E501" ];
+      }
+      ''
+        """Query Prometheus through prometheus-mcp with the MCP Python SDK."""
+
+        import asyncio
+
+        from mcp import ClientSession
+        from mcp.client.streamable_http import streamable_http_client
+
+
+        async def main():
+            async with streamable_http_client("http://127.0.0.1:8080/mcp") as (read, write):
+                async with ClientSession(read, write) as session:
+                    await session.initialize()
+                    result = await session.call_tool("query", {"query": "prom_mcp_build_info"})
+                    text = "".join(getattr(block, "text", "") for block in result.content)
+                    if result.is_error or "prometheus-mcp" not in text:
+                        raise RuntimeError(f"query failed: {result}")
+
+
+        asyncio.run(main())
+      '';
+in
+{
+  name = "prometheus-mcp";
+
+  meta.maintainers = with lib.maintainers; [
+    fpletz
+    Frostman
+    jpds
+  ];
+
+  nodes.machine =
+    { ... }:
+    {
+      virtualisation.memorySize = 1024;
+
+      services.prometheus = {
+        enable = true;
+        globalConfig.scrape_interval = "1s";
+
+        scrapeConfigs = [
+          {
+            job_name = "prometheus";
+            static_configs = [ { targets = [ "127.0.0.1:9090" ]; } ];
+          }
+          {
+            job_name = "prometheus-mcp";
+            static_configs = [ { targets = [ "127.0.0.1:8080" ]; } ];
+          }
+        ];
+      };
+
+      systemd.services.prometheus-mcp = {
+        wantedBy = [ "multi-user.target" ];
+        after = [ "prometheus.service" ];
+        requires = [ "prometheus.service" ];
+
+        serviceConfig = {
+          ExecStart = "${lib.getExe pkgs.prometheus-mcp} --mcp.transport=http --web.listen-address=127.0.0.1:8080 --prometheus.url=http://127.0.0.1:9090";
+          DynamicUser = true;
+          Restart = "on-failure";
+          RestartSec = "5s";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_unit("prometheus.service")
+    machine.wait_for_open_port(9090)
+
+    machine.wait_for_unit("prometheus-mcp.service")
+    machine.wait_for_open_port(8080)
+
+    # Prometheus scrapes the MCP server's own metrics here; the MCP tool call
+    # below then queries them back out of Prometheus.
+    machine.wait_until_succeeds(
+      "curl -sSf 'http://127.0.0.1:9090/api/v1/query?query=prom_mcp_build_info' | grep -q prometheus-mcp"
+    )
+
+    machine.succeed("${lib.getExe mcpClient}")
+  '';
+}
diff --git a/pkgs/by-name/pr/prometheus-mcp/package.nix b/pkgs/by-name/pr/prometheus-mcp/package.nix
index dccc2e395080..9009587834a7 100644
--- a/pkgs/by-name/pr/prometheus-mcp/package.nix
+++ b/pkgs/by-name/pr/prometheus-mcp/package.nix
@@ -3,6 +3,7 @@
   buildGoModule,
   fetchFromGitHub,
   nix-update-script,
+  nixosTests,
   versionCheckHook,
 }:
 
@@ -34,7 +35,12 @@ buildGoModule (finalAttrs: {
   ];
   doInstallCheck = true;
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests = {
+      inherit (nixosTests.prometheus) mcp;
+    };
+  };
 
   meta = {
     description = "MCP server for LLMs to interact with Prometheus";
