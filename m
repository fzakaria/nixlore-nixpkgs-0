From: "glyph" <mail@apophenic.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 56/56] nixos/fluxer: tests
Date: Wed, 14 Oct 2026 17:11:24 +0000
Message-ID: <574069.patch.6c7f2ba5d373@nixpkgs.nixlore.dev>
In-Reply-To: <574069@nixpkgs.nixlore.dev>
References: <574069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574069/commits/6c7f2ba5d373caf690a0395547f56ae9a360a70c
X-GitHub-Login: strangeglyph
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/web-apps/fluxer/default.nix      |  2 +-
 nixos/tests/all-tests.nix                     |  2 +
 nixos/tests/web-apps/fluxer/client.nix        | 25 ++++++++
 nixos/tests/web-apps/fluxer/script.nix        | 57 +++++++++++++++++++
 nixos/tests/web-apps/fluxer/server.nix        | 46 +++++++++++++++
 .../web-apps/fluxer/single-node-caddy.nix     | 50 ++++++++++++++++
 .../web-apps/fluxer/single-node-nginx.nix     | 54 ++++++++++++++++++
 7 files changed, 235 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/web-apps/fluxer/client.nix
 create mode 100644 nixos/tests/web-apps/fluxer/script.nix
 create mode 100644 nixos/tests/web-apps/fluxer/server.nix
 create mode 100644 nixos/tests/web-apps/fluxer/single-node-caddy.nix
 create mode 100644 nixos/tests/web-apps/fluxer/single-node-nginx.nix

diff --git a/nixos/modules/services/web-apps/fluxer/default.nix b/nixos/modules/services/web-apps/fluxer/default.nix
index 4128bd0fd12e..d900a0c2cfa7 100644
--- a/nixos/modules/services/web-apps/fluxer/default.nix
+++ b/nixos/modules/services/web-apps/fluxer/default.nix
@@ -643,7 +643,7 @@ in
         '';
         recommendedTuningOptions = lib.mkOption {
           description = ''
-            Set the tuning options recommended by fluxer upstream. 
+            Set the tuning options recommended by fluxer upstream.
             Note that this changes these settings globally.
           '';
           type = types.bool;
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 418d7e9e964a..2b17313777c2 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -707,6 +707,8 @@ in
   fluent-bit = runTest ./fluent-bit.nix;
   fluentd = runTest ./fluentd.nix;
   fluidd = runTest ./fluidd.nix;
+  fluxer-single-node-caddy = runTest ./web-apps/fluxer/single-node-caddy.nix;
+  fluxer-single-node-nginx = runTest ./web-apps/fluxer/single-node-nginx.nix;
   fontconfig-bitmap-fonts = runTest ./fontconfig-bitmap-fonts.nix;
   fontconfig-default-fonts = runTest ./fontconfig-default-fonts.nix;
   forgejo = import ./forgejo.nix {
diff --git a/nixos/tests/web-apps/fluxer/client.nix b/nixos/tests/web-apps/fluxer/client.nix
new file mode 100644
index 000000000000..3b836d5e44fc
--- /dev/null
+++ b/nixos/tests/web-apps/fluxer/client.nix
@@ -0,0 +1,25 @@
+{ cert }:
+{ pkgs, ... }:
+{
+  environment.systemPackages = [
+    pkgs.curl
+    pkgs.jq
+  ];
+  networking = {
+    interfaces.eth1 = {
+      ipv4.addresses = [
+        {
+          address = "192.168.2.102";
+          prefixLength = 24;
+        }
+      ];
+    };
+    extraHosts = ''
+      192.168.2.101 fluxer.local
+    '';
+  };
+
+  security = {
+    pki.certificateFiles = [ "${cert}/cert.pem" ];
+  };
+}
diff --git a/nixos/tests/web-apps/fluxer/script.nix b/nixos/tests/web-apps/fluxer/script.nix
new file mode 100644
index 000000000000..1d772358550c
--- /dev/null
+++ b/nixos/tests/web-apps/fluxer/script.nix
@@ -0,0 +1,57 @@
+{
+  pkgs,
+  extraInit ? "",
+  extraShutdown ? "",
+}:
+
+''
+  start_all()
+
+  ${extraInit}
+
+  server.wait_for_unit("nats.service")
+  server.wait_for_unit("seaweedfs.service")
+  server.wait_for_unit("meilisearch.service")
+  server.wait_for_unit("postgresql.service")
+  server.wait_for_unit("redis-fluxer.service")
+  server.wait_for_unit("fluxer.target")
+
+  for port in range(10000, 10006):
+    server.wait_for_open_port(port)
+
+  for port in range(10010, 10020):
+    server.wait_for_open_port(port)
+
+  # Health checks
+  client.succeed("curl --fail https://fluxer.local/_health")
+  client.succeed("curl --fail https://fluxer.local/avatars/0.png --output /dev/null")
+
+  # api
+  server.succeed("curl --fail http://localhost:10000/_health")
+
+  # api-worker
+  server.succeed("find /tmp/ -name fluxer-worker-heartbeat -newermt '-30 seconds' | grep -q .")
+
+  # admin
+  server.succeed("curl --fail http://localhost:10001/_health")
+
+  # gateway
+  server.succeed("curl --fail http://localhost:10002/_health/ready")
+
+  # media-proxy
+  server.succeed("FLUXER_MEDIA_PROXY_PORT=10003 ${pkgs.fluxer-server}/bin/fluxer-media-proxy healthcheck")
+
+  # push
+  server.succeed("FLUXER_PUSH_SERVICE_PORT=10005 ${pkgs.fluxer-server}/bin/fluxer-push healthcheck")
+
+  # app-proxy
+  server.succeed("curl --fail http://localhost:10004/_health")
+
+  for port in range(10010, 10020):
+    server.succeed(f"curl --fail http://localhost:{port}/_health")
+
+  server.shutdown()
+  client.shutdown()
+
+  ${extraShutdown}
+''
diff --git a/nixos/tests/web-apps/fluxer/server.nix b/nixos/tests/web-apps/fluxer/server.nix
new file mode 100644
index 000000000000..7fce14aac7b8
--- /dev/null
+++ b/nixos/tests/web-apps/fluxer/server.nix
@@ -0,0 +1,46 @@
+{ cert }:
+{ pkgs, ... }:
+{
+  networking = {
+    interfaces.eth1 = {
+      ipv4.addresses = [
+        {
+          address = "192.168.2.101";
+          prefixLength = 24;
+        }
+      ];
+    };
+    extraHosts = ''
+      192.168.2.101 fluxer.local
+    '';
+    firewall.allowedTCPPorts = [
+      80
+      443
+    ];
+  };
+
+  security = {
+    pki.certificateFiles = [ "${cert}/cert.pem" ];
+  };
+
+  services.fluxer = {
+    enable = true;
+    settings = {
+      domain = "fluxer.local";
+      vapid.email = "admin@fluxer.local";
+      nats = {
+        auth_token.file = pkgs.writeText "nats-token" "qn-QniCiH&K95fXhp@9U7O";
+        auth_token_bcrypt = "$2a$11$bYlXslI5BORV8gDApIWx3.jf7uASWwVjfDsg2WCDVikdAvVkQSBOK";
+      };
+    };
+    aux = {
+      nats.enable = true;
+      pgsql.enable = true;
+      pgsql.recommendedTuningOptions = true;
+      valkey.enable = true;
+      meilisearch.enable = true;
+      seaweedfs.enable = true;
+      livekit.enable = false;
+    };
+  };
+}
diff --git a/nixos/tests/web-apps/fluxer/single-node-caddy.nix b/nixos/tests/web-apps/fluxer/single-node-caddy.nix
new file mode 100644
index 000000000000..f58e5db1bb66
--- /dev/null
+++ b/nixos/tests/web-apps/fluxer/single-node-caddy.nix
@@ -0,0 +1,50 @@
+{ pkgs, ... }:
+let
+  cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
+    openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=fluxer.local' -days 36500
+    mkdir -p $out
+    cp key.pem cert.pem $out
+  '';
+in
+{
+  name = "fluxer-single-node-caddy";
+
+  meta.maintainers = with pkgs.lib.maintainers; [
+    strangeglyph
+  ];
+
+  containers = {
+    server =
+      { ... }:
+      {
+        imports = [
+          (import ./server.nix { inherit cert; })
+        ];
+
+        services.fluxer.aux.caddy = {
+          enable = true;
+          virtualHost = {
+            extraConfig = ''
+              tls "${cert}/cert.pem" "${cert}/key.pem"
+            '';
+          };
+        };
+      };
+
+    client =
+      { ... }:
+      {
+        imports = [
+          (import ./client.nix { inherit cert; })
+        ];
+      };
+  };
+
+  testScript = import ./script.nix {
+    inherit pkgs;
+    extraInit = ''
+      server.wait_for_unit("caddy.service")
+      server.wait_for_open_port(443)
+    '';
+  };
+}
diff --git a/nixos/tests/web-apps/fluxer/single-node-nginx.nix b/nixos/tests/web-apps/fluxer/single-node-nginx.nix
new file mode 100644
index 000000000000..602fbc5bbe00
--- /dev/null
+++ b/nixos/tests/web-apps/fluxer/single-node-nginx.nix
@@ -0,0 +1,54 @@
+{ pkgs, ... }:
+let
+  cert = pkgs.runCommand "selfSignedCerts" { buildInputs = [ pkgs.openssl ]; } ''
+    openssl req -x509 -newkey rsa:4096 -keyout key.pem -out cert.pem -nodes -subj '/CN=fluxer.local' -days 36500
+    mkdir -p $out
+    cp key.pem cert.pem $out
+  '';
+in
+{
+  name = "fluxer-single-node-nginx";
+
+  meta.maintainers = with pkgs.lib.maintainers; [
+    strangeglyph
+  ];
+
+  enableDebugHook = true;
+  sshBackdoor.enable = true;
+
+  containers = {
+    server =
+      { pkgs, ... }:
+      {
+        imports = [
+          (import ./server.nix { inherit cert; })
+        ];
+
+        services.fluxer.aux.nginx = {
+          enable = true;
+          virtualHost = {
+            enableACME = pkgs.lib.mkForce false;
+            forceSSL = true;
+            sslCertificate = "${cert}/cert.pem";
+            sslCertificateKey = "${cert}/key.pem";
+          };
+        };
+      };
+
+    client =
+      { ... }:
+      {
+        imports = [
+          (import ./client.nix { inherit cert; })
+        ];
+      };
+  };
+
+  testScript = import ./script.nix {
+    inherit pkgs;
+    extraInit = ''
+      server.wait_for_unit("nginx.service")
+      server.wait_for_open_port(443)
+    '';
+  };
+}
