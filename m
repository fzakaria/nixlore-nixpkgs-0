From: "nyanloutre" <paul@nyanlout.re>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixosTests.nginx-acme: init
Date: Thu, 14 Aug 2025 13:50:37 +0000
Message-ID: <433676.patch.c72d5cf5f1e1@nixpkgs.nixlore.dev>
In-Reply-To: <433676@nixpkgs.nixlore.dev>
References: <433676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/433676/commits/c72d5cf5f1e1e2ba2fa0145558f5356a3416d8e1
X-GitHub-Login: nyanloutre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/all-tests.nix  |   1 +
 nixos/tests/nginx-acme.nix | 120 +++++++++++++++++++++++++++++++++++++
 2 files changed, 121 insertions(+)
 create mode 100644 nixos/tests/nginx-acme.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 9eac63329dff..362ed24aca37 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1153,6 +1153,7 @@ in
   nfs4 = handleTest ./nfs { version = 4; };
   nghttpx = runTest ./nghttpx.nix;
   nginx = runTest ./nginx.nix;
+  nginx-acme = runTest ./nginx-acme.nix;
   nginx-auth = runTest ./nginx-auth.nix;
   nginx-etag = runTest ./nginx-etag.nix;
   nginx-etag-compression = runTest ./nginx-etag-compression.nix;
diff --git a/nixos/tests/nginx-acme.nix b/nixos/tests/nginx-acme.nix
new file mode 100644
index 000000000000..235ce976ab29
--- /dev/null
+++ b/nixos/tests/nginx-acme.nix
@@ -0,0 +1,120 @@
+{ ... }:
+let
+  domain = "example.test";
+  makeNginxConfig =
+    challenge:
+    {
+      nodes,
+      config,
+      lib,
+      pkgs,
+      ...
+    }:
+    let
+      fqdn = config.networking.fqdn;
+      httpChallenge = challenge == "http";
+    in
+    {
+      security.pki.certificateFiles = [ nodes.acme.test-support.acme.caCert ];
+      services.resolved.enable = true;
+      networking.firewall.allowedTCPPorts = [
+        443
+      ]
+      ++ lib.optionals httpChallenge [ 80 ];
+      networking.domain = domain;
+      environment.systemPackages = [ pkgs.openssl ];
+      services.nginx = {
+        enable = true;
+        additionalModules = [ pkgs.nginxModules.acme ];
+        resolver.addresses = [ "127.0.0.53:53" ];
+        appendHttpConfig = ''
+          acme_issuer default {
+            uri         https://${nodes.acme.test-support.acme.caDomain}/dir;
+            state_path  /var/lib/nginx/acme;
+            accept_terms_of_service;
+            challenge ${challenge};
+          }
+          acme_shared_zone zone=ngx_acme_shared:1M;
+        ''
+        + lib.optionalString httpChallenge ''
+          server {
+            server_name ${fqdn};
+            # listener on port 80 is required to process ACME HTTP-01 challenges
+            listen 0.0.0.0:80;
+            listen [::0]:80;
+
+            location / {
+              return 404;
+            }
+          }
+        '';
+        virtualHosts."${fqdn}" =
+          let
+            testroot = pkgs.writeText "index.html" ''
+              <html><body>Hello World!</body></html>
+            '';
+          in
+          {
+            listen = [
+              {
+                addr = "0.0.0.0";
+                port = 443;
+                ssl = true;
+              }
+              {
+                addr = "[::0]";
+                port = 443;
+                ssl = true;
+              }
+            ];
+            root = testroot;
+            extraConfig = ''
+              acme_certificate default;
+
+              ssl_certificate $acme_certificate;
+              ssl_certificate_key $acme_certificate_key;
+            '';
+          };
+      };
+      systemd.services.nginx.serviceConfig.StateDirectory = "nginx";
+    };
+in
+{
+  name = "nginx-acme";
+
+  nodes = {
+    acme =
+      { ... }:
+      {
+        imports = [ ./common/acme/server ];
+      };
+
+    webserverhttpchallenge = makeNginxConfig "http";
+
+    webservertlschallenge = makeNginxConfig "tls-alpn";
+  };
+  testScript =
+    { nodes, ... }:
+    ''
+      ${(import acme/utils.nix).pythonUtils}
+
+      ca_domain = "${nodes.acme.test-support.acme.caDomain}"
+      fqdn_http_challenge = "${nodes.webserverhttpchallenge.networking.fqdn}"
+      fqdn_tls_challenge = "${nodes.webservertlschallenge.networking.fqdn}"
+
+      acme.start()
+      wait_for_running(acme)
+      acme.wait_for_open_port(443)
+
+      webserverhttpchallenge.start()
+      webservertlschallenge.start()
+
+      webserverhttpchallenge.wait_for_unit("nginx")
+      download_ca_certs(webserverhttpchallenge, ca_domain)
+      check_connection(webserverhttpchallenge, fqdn_http_challenge)
+
+      webservertlschallenge.wait_for_unit("nginx")
+      download_ca_certs(webservertlschallenge, ca_domain)
+      check_connection(webservertlschallenge, fqdn_tls_challenge)
+    '';
+}
