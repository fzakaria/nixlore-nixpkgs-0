From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nginx: strip Content-Type header on forceSSL redirect
Date: Thu, 09 Apr 2026 19:35:35 +0000
Message-ID: <508411.patch.5bce696090b4@nixpkgs.nixlore.dev>
In-Reply-To: <508411@nixpkgs.nixlore.dev>
References: <508411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/508411/commits/5bce696090b40185e2c07c677b12a38729cf25c6
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

nginx hardcodes Content-Type: text/html on redirect responses from
`return 3xx`. Use `more_clear_headers` to strip it from the forceSSL
redirect server block, since the Content-Type of a redirect response
body is not meaningful to clients.
---
 .../services/web-servers/nginx/default.nix    |  4 +-
 nixos/tests/all-tests.nix                     |  1 +
 nixos/tests/nginx-forcessl.nix                | 52 +++++++++++++++++++
 3 files changed, 56 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/nginx-forcessl.nix

diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
index 6be3703d91da..c63334d4c755 100644
--- a/nixos/modules/services/web-servers/nginx/default.nix
+++ b/nixos/modules/services/web-servers/nginx/default.nix
@@ -460,6 +460,7 @@ let
             server_name ${vhost.serverName} ${concatStringsSep " " vhost.serverAliases};
 
             location / {
+              more_clear_headers "Content-Type";
               return ${toString vhost.redirectCode} https://$host$request_uri;
             }
             ${acmeLocation}
@@ -1437,7 +1438,8 @@ in
 
     services.nginx.additionalModules =
       optional cfg.recommendedBrotliSettings pkgs.nginxModules.brotli
-      ++ lib.optional cfg.experimentalZstdSettings pkgs.nginxModules.zstd;
+      ++ lib.optional cfg.experimentalZstdSettings pkgs.nginxModules.zstd
+      ++ lib.optional (lib.any (vhost: vhost.forceSSL) vhostsConfigs) pkgs.nginxModules.moreheaders;
 
     services.nginx.virtualHosts.localhost = mkIf cfg.statusPage {
       serverAliases = [ "127.0.0.1" ] ++ lib.optional config.networking.enableIPv6 "[::1]";
diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 5dc1b20b0293..4a0dd5a593a0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1073,6 +1073,7 @@ in
   nginx-auth = runTest ./nginx-auth.nix;
   nginx-etag = runTest ./nginx-etag.nix;
   nginx-etag-compression = runTest ./nginx-etag-compression.nix;
+  nginx-forcessl = runTest ./nginx-forcessl.nix;
   nginx-globalredirect = runTest ./nginx-globalredirect.nix;
   nginx-http3 = import ./nginx-http3.nix { inherit pkgs runTest; };
   nginx-mime = runTest ./nginx-mime.nix;
diff --git a/nixos/tests/nginx-forcessl.nix b/nixos/tests/nginx-forcessl.nix
new file mode 100644
index 000000000000..d03cf55459fc
--- /dev/null
+++ b/nixos/tests/nginx-forcessl.nix
@@ -0,0 +1,52 @@
+{ lib, ... }:
+let
+  hosts = "192.168.2.101 acme.test";
+in
+{
+  name = "nginx-forcessl";
+  meta.maintainers = with lib.maintainers; [ kiara ];
+
+  nodes.server =
+    { pkgs, ... }:
+    {
+      networking = {
+        interfaces.eth1.ipv4.addresses = [
+          {
+            address = "192.168.2.101";
+            prefixLength = 24;
+          }
+        ];
+        extraHosts = hosts;
+        firewall.allowedTCPPorts = [
+          80
+          443
+        ];
+      };
+
+      security.pki.certificates = [
+        (builtins.readFile ./common/acme/server/ca.cert.pem)
+      ];
+
+      services.nginx = {
+        enable = true;
+        virtualHosts."acme.test" = {
+          forceSSL = true;
+          sslCertificate = ./common/acme/server/acme.test.cert.pem;
+          sslCertificateKey = ./common/acme/server/acme.test.key.pem;
+          root = pkgs.runCommandLocal "testdir" { } ''
+            mkdir "$out"
+            echo hello > "$out/index.html"
+          '';
+        };
+      };
+    };
+
+  testScript = ''
+    server.wait_for_unit("nginx")
+    server.wait_for_open_port(80)
+
+    # The forceSSL redirect should not set a Content-Type header
+    server.succeed("curl -si http://acme.test/ | grep -i '^HTTP/[0-9.]\\+ 301'")
+    server.fail("curl -si http://acme.test/ | grep -i '^Content-Type:'")
+  '';
+}
