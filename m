From: "Jonathan Davies" <jpds@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/iggy: Add test
Date: Mon, 11 May 2026 17:15:36 +0000
Message-ID: <519080.patch.ff5e7f2f604f@nixpkgs.nixlore.dev>
In-Reply-To: <519080@nixpkgs.nixlore.dev>
References: <519080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/519080/commits/ff5e7f2f604f68f6a41b5fe7bbb6b2f1309e320d
X-GitHub-Login: jpds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix        |   1 +
 nixos/tests/iggy.nix             | 104 +++++++++++++++++++++++++++++++
 pkgs/by-name/ig/iggy/package.nix |   2 +
 3 files changed, 107 insertions(+)
 create mode 100644 nixos/tests/iggy.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 247bc1c6fdd0..2bfefd21db63 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -799,6 +799,7 @@ in
   ifm = runTest ./ifm.nix;
   ifstate = import ./ifstate { inherit runTest; };
   iftop = runTest ./iftop.nix;
+  iggy = runTest ./iggy.nix;
   image-contents = handleTest ./image-contents.nix { };
   immich = runTest ./web-apps/immich.nix;
   immich-kiosk = runTest ./web-apps/immich-kiosk.nix;
diff --git a/nixos/tests/iggy.nix b/nixos/tests/iggy.nix
new file mode 100644
index 000000000000..9d0871366b98
--- /dev/null
+++ b/nixos/tests/iggy.nix
@@ -0,0 +1,104 @@
+{
+  lib,
+  ...
+}:
+{
+  name = "iggy";
+
+  meta = {
+    maintainers = with lib.maintainers; [ jpds ];
+  };
+
+  nodes = {
+    server =
+      { pkgs, ... }:
+      {
+        services.iggy = {
+          enable = true;
+          settings = {
+            http.address = "[::]:3000";
+            tcp.address = "[::]:8090";
+          };
+          secretsFile = pkgs.writeText "iggy-test-secrets" ''
+            IGGY_ROOT_USERNAME=iggy
+            IGGY_ROOT_PASSWORD=secret
+            IGGY_HTTP_JWT_ENCODING_SECRET=nixos-test-jwt-secret
+            IGGY_HTTP_JWT_DECODING_SECRET=nixos-test-jwt-secret
+          '';
+        };
+
+        environment.systemPackages = [ pkgs.iggy ];
+
+        networking.firewall.allowedTCPPorts = [
+          3000 # HTTP API
+          8090 # TCP
+        ];
+      };
+
+    mcp =
+      { pkgs, ... }:
+      let
+        mcpConfigFile = pkgs.writeText "iggy-mcp.toml" ''
+          transport = "http"
+
+          [http]
+          address = "[::]:8082"
+          path = "/mcp"
+
+          [iggy]
+          address = "server:8090"
+          username = "iggy"
+          password = "secret"
+          consumer = "iggy-mcp"
+
+          [permissions]
+          create = true
+          read = true
+          update = true
+          delete = true
+
+          [telemetry]
+          enabled = false
+          service_name = "iggy-mcp"
+        '';
+      in
+      {
+        systemd.services.iggy-mcp = {
+          description = "Iggy MCP Server";
+          wantedBy = [ "multi-user.target" ];
+          after = [ "network-online.target" ];
+          wants = [ "network-online.target" ];
+          environment.IGGY_MCP_CONFIG_PATH = "${mcpConfigFile}";
+          serviceConfig = {
+            ExecStart = lib.getExe' pkgs.iggy "iggy-mcp";
+            Restart = "on-failure";
+          };
+        };
+      };
+  };
+
+  testScript = ''
+    server.start()
+    server.wait_for_unit("iggy-server.service")
+    server.wait_for_open_port(3000)
+    server.wait_for_open_port(8090)
+
+    with subtest("create stream"):
+        server.succeed("IGGY_USERNAME=iggy IGGY_PASSWORD=secret iggy stream create teststream")
+
+    with subtest("create topic"):
+        server.succeed("IGGY_USERNAME=iggy IGGY_PASSWORD=secret iggy topic create teststream testtopic 1 none")
+
+    with subtest("send message"):
+        server.succeed("IGGY_USERNAME=iggy IGGY_PASSWORD=secret iggy message send teststream testtopic 'hello iggy'")
+
+    with subtest("poll message"):
+        server.succeed("IGGY_USERNAME=iggy IGGY_PASSWORD=secret iggy message poll --offset 0 teststream testtopic 0 | grep 'hello iggy'")
+
+    with subtest("mcp server check"):
+        mcp.start()
+        mcp.wait_for_unit("iggy-mcp.service")
+        mcp.wait_for_open_port(8082)
+        mcp.succeed("curl -sf http://127.0.0.1:8082/health | grep -q 'healthy'")
+  '';
+}
diff --git a/pkgs/by-name/ig/iggy/package.nix b/pkgs/by-name/ig/iggy/package.nix
index 856c711f8c6c..eb1f0896e486 100644
--- a/pkgs/by-name/ig/iggy/package.nix
+++ b/pkgs/by-name/ig/iggy/package.nix
@@ -6,6 +6,7 @@
   hwloc,
   importNpmLock,
   installShellFiles,
+  nixosTests,
   pkg-config,
   rustPlatform,
   versionCheckHook,
@@ -79,6 +80,7 @@ rustPlatform.buildRustPackage (
     nativeInstallCheckInputs = [ versionCheckHook ];
 
     passthru = {
+      tests = { inherit (nixosTests) iggy; };
       updateScript = nix-update-script {
         extraArgs = [
           "--version-regex"
