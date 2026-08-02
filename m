From: "ProxyVT" <tikit.us@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixosTests.aria2-next: init
Date: Sun, 02 Aug 2026 12:18:09 +0000
Message-ID: <548401.patch.a710d0bb2fc0@nixpkgs.nixlore.dev>
In-Reply-To: <548401@nixpkgs.nixlore.dev>
References: <548401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548401/commits/a710d0bb2fc0557b59f2d9feea03b20db22662ef
X-GitHub-Login: ProxyVT
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |   1 +
 nixos/tests/aria2-next.nix | 143 +++++++++++++++++++++++++++++++++++++
 2 files changed, 144 insertions(+)
 create mode 100644 nixos/tests/aria2-next.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 1fbd745cc07f..7ff846582732 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -294,6 +294,7 @@ in
   appliance-repart-image = runTest ./appliance-repart-image.nix;
   appliance-repart-image-verity-store = runTest ./appliance-repart-image-verity-store.nix;
   aria2 = runTest ./aria2.nix;
+  aria2-next = runTest ./aria2-next.nix;
   armagetronad = runTest ./armagetronad.nix;
   artalk = runTest ./artalk.nix;
   asynch = runTest ./asynch.nix;
diff --git a/nixos/tests/aria2-next.nix b/nixos/tests/aria2-next.nix
new file mode 100644
index 000000000000..a9c956c62494
--- /dev/null
+++ b/nixos/tests/aria2-next.nix
@@ -0,0 +1,143 @@
+{ pkgs, lib, ... }:
+let
+  rpcSecret = "supersecret";
+  rpcPort = 6800;
+
+  curlBody = {
+    jsonrpc = "2.0";
+    id = 1;
+    method = "aria2.getVersion";
+    params = [ "token:${rpcSecret}" ];
+  };
+
+  addUriBody = {
+    jsonrpc = "2.0";
+    id = 2;
+    method = "aria2.addUri";
+    params = [
+      "token:${rpcSecret}"
+      [ "http://localhost/index.html" ]
+      {
+        dir = "/tmp";
+        out = "test-download.txt";
+      }
+    ];
+  };
+
+  getGlobalStatBody = {
+    jsonrpc = "2.0";
+    id = 4;
+    method = "aria2.getGlobalStat";
+    params = [ "token:${rpcSecret}" ];
+  };
+
+  xmlRpcBody = pkgs.writeText "rpc-body.xml" ''
+    <?xml version="1.0"?>
+    <methodCall>
+      <methodName>aria2.getVersion</methodName>
+      <params>
+        <param>
+          <value><string>token:${rpcSecret}</string></value>
+        </param>
+      </params>
+    </methodCall>
+  '';
+in
+{
+  name = "aria2-next";
+
+  nodes.machine = { pkgs, ... }: {
+    environment.etc."aria2Rpc".text = rpcSecret;
+
+    services.nginx = {
+      enable = true;
+      virtualHosts."localhost" = {
+        root = pkgs.writeTextDir "index.html" "<html><body>Test</body></html>";
+        locations."/" = {
+          tryFiles = "$uri $uri/ =404";
+        };
+      };
+    };
+
+    services.aria2 = {
+      enable = true;
+      package = pkgs.aria2-next;
+      rpcSecretFile = "/etc/aria2Rpc";
+      settings = {
+        enable-rpc = true;
+        rpc-listen-port = rpcPort;
+        allow-overwrite = false;
+        check-integrity = true;
+        console-log-level = "warn";
+        listen-port = [
+          {
+            from = 20000;
+            to = 20010;
+          }
+          {
+            from = 22222;
+            to = 22222;
+          }
+        ];
+        max-concurrent-downloads = 50;
+        seed-ratio = 1.2;
+        summary-interval = 0;
+      };
+    };
+
+    environment.systemPackages = with pkgs; [ curl ];
+  };
+
+  testScript = ''
+    machine.start()
+    machine.wait_for_unit("aria2.service")
+    machine.wait_for_unit("nginx.service")
+    machine.wait_for_open_port(${toString rpcPort})
+
+    print("Testing JSON-RPC getVersion...")
+    curl_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/json" \
+                -d \'${builtins.toJSON curlBody}\' http://localhost:${toString rpcPort}/jsonrpc'
+    response = machine.wait_until_succeeds(curl_cmd)
+    assert '"result"' in response, f"getVersion: no result in {response!r}"
+    assert '"error"' not in response, f"getVersion: error in {response!r}"
+    print(f"getVersion response: {response}")
+
+    print("Testing XML-RPC getVersion...")
+    xml_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/xml" \
+               -d @${xmlRpcBody} http://localhost:${toString rpcPort}/rpc'
+    xml_response = machine.wait_until_succeeds(xml_cmd)
+    assert "<methodResponse>" in xml_response, \
+        f"XML-RPC: no <methodResponse> in {xml_response!r}"
+    assert "<name>version</name>" in xml_response, \
+        f"XML-RPC: no version field in {xml_response!r}"
+    print(f"XML-RPC response: {xml_response}")
+
+    print("Testing HTTP download...")
+    add_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/json" \
+               -d \'${builtins.toJSON addUriBody}\' http://localhost:${toString rpcPort}/jsonrpc'
+    add_response = machine.succeed(add_cmd)
+    assert '"result"' in add_response, f"addUri: no result in {add_response!r}"
+    assert '"error"' not in add_response, f"addUri: error in {add_response!r}"
+    print(f"addUri response: {add_response}")
+    machine.wait_until_succeeds("test -f /tmp/test-download.txt")
+    machine.wait_until_succeeds("grep -q 'Test' /tmp/test-download.txt")
+    print("Download completed successfully")
+
+    print("Testing getGlobalStat...")
+    stat_cmd = 'curl --fail-with-body -X POST -H "Content-Type: application/json" \
+                -d \'${builtins.toJSON getGlobalStatBody}\' http://localhost:${toString rpcPort}/jsonrpc'
+    stat_response = machine.succeed(stat_cmd)
+    assert '"result"' in stat_response, f"getGlobalStat: no result in {stat_response!r}"
+    assert '"error"' not in stat_response, f"getGlobalStat: error in {stat_response!r}"
+    print(f"Global stat: {stat_response}")
+
+    print("Testing graceful shutdown...")
+    machine.succeed("systemctl stop aria2.service")
+    machine.wait_until_fails("systemctl is-active --quiet aria2.service")
+    print("Service stopped cleanly")
+
+    machine.shutdown()
+  '';
+
+  meta.maintainers = with lib.maintainers; [ ProxyVT ];
+}
