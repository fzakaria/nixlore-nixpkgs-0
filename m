From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/clickhouse: tests: Add mcp test
Date: Fri, 11 Sep 2026 14:37:32 +0000
Message-ID: <562313.patch.e250663425a1@nixpkgs.nixlore.dev>
In-Reply-To: <562313@nixpkgs.nixlore.dev>
References: <562313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562313/commits/e250663425a19781970f4c4cb339eee78b39f484
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/clickhouse/default.nix |  6 +++
 nixos/tests/clickhouse/mcp.nix     | 60 ++++++++++++++++++++++++++++++
 2 files changed, 66 insertions(+)
 create mode 100644 nixos/tests/clickhouse/mcp.nix

diff --git a/nixos/tests/clickhouse/default.nix b/nixos/tests/clickhouse/default.nix
index 1299eb199f67..51671301db37 100644
--- a/nixos/tests/clickhouse/default.nix
+++ b/nixos/tests/clickhouse/default.nix
@@ -22,6 +22,12 @@
       inherit package;
     };
   };
+  mcp = runTest {
+    imports = [ ./mcp.nix ];
+    _module.args = {
+      inherit package;
+    };
+  };
   s3 = runTest {
     imports = [ ./s3.nix ];
     _module.args = {
diff --git a/nixos/tests/clickhouse/mcp.nix b/nixos/tests/clickhouse/mcp.nix
new file mode 100644
index 000000000000..a5a80a3bb937
--- /dev/null
+++ b/nixos/tests/clickhouse/mcp.nix
@@ -0,0 +1,60 @@
+{ pkgs, package, ... }:
+
+{
+  name = "clickhouse-mcp";
+
+  meta.maintainers = with pkgs.lib.maintainers; [
+    jpds
+    thevar1able
+  ];
+
+  nodes.machine =
+    { config, ... }:
+    {
+      virtualisation.memorySize = 4096;
+
+      services.clickhouse = {
+        enable = true;
+        inherit package;
+      };
+
+      # Define an mcp-clickhouse systemd service
+      systemd.services.mcp-clickhouse = {
+        after = [ "clickhouse.service" ];
+        requires = [ "clickhouse.service" ];
+        wantedBy = [ "multi-user.target" ];
+
+        serviceConfig = {
+          ExecStart = pkgs.lib.getExe pkgs.mcp-clickhouse;
+          Environment = [
+            "CLICKHOUSE_HOST=127.0.0.1"
+            "CLICKHOUSE_PORT=8123"
+            "CLICKHOUSE_USER=default"
+            "CLICKHOUSE_PASSWORD="
+            "CLICKHOUSE_SECURE=false"
+            "CLICKHOUSE_VERIFY=false"
+            "CLICKHOUSE_MCP_SERVER_TRANSPORT=http"
+            "CLICKHOUSE_MCP_BIND_HOST=127.0.0.1"
+            "CLICKHOUSE_MCP_BIND_PORT=8000"
+            "CLICKHOUSE_MCP_AUTH_TOKEN=test-token"
+          ];
+          DynamicUser = true;
+          Restart = "on-failure";
+          RestartSec = "5s";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("clickhouse.service")
+    machine.wait_for_open_port(8123)
+
+    machine.wait_for_unit("mcp-clickhouse.service")
+    machine.wait_for_open_port(8000)
+
+    # /health performs a ClickHouse probe and only returns 200 OK when the
+    # connection succeeds.
+    machine.succeed("curl -fsS http://127.0.0.1:8000/health | grep -qx OK")
+  '';
+}
