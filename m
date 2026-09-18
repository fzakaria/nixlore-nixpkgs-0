From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixosTests.gpauth-tls: init
Date: Fri, 18 Sep 2026 02:58:12 +0000
Message-ID: <564418.patch.69280dc8157c@nixpkgs.nixlore.dev>
In-Reply-To: <564418@nixpkgs.nixlore.dev>
References: <564418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564418/commits/69280dc8157c542545e6705db397b1d61c4fae10
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test utilizes tls gio plugin through embedded webkit.

Related: https://github.com/NixOS/nixpkgs/pull/564159

Assisted-by: Codex, gpt-5.6-sol high
---
 nixos/tests/all-tests.nix          |  1 +
 nixos/tests/gpauth-tls.nix         | 72 ++++++++++++++++++++++++++++++
 pkgs/by-name/gp/gpauth/package.nix |  6 ++-
 3 files changed, 78 insertions(+), 1 deletion(-)
 create mode 100644 nixos/tests/gpauth-tls.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 386dc9914b98..9800f604757a 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -795,6 +795,7 @@ in
   gotify-server = runTest ./gotify-server.nix;
   gotosocial = runTest ./web-apps/gotosocial.nix;
   goupile = runTest ./web-apps/goupile;
+  gpauth-tls = runTest ./gpauth-tls.nix;
   grafana = import ./grafana {
     inherit runTest;
   };
diff --git a/nixos/tests/gpauth-tls.nix b/nixos/tests/gpauth-tls.nix
new file mode 100644
index 000000000000..1fb85dc654cc
--- /dev/null
+++ b/nixos/tests/gpauth-tls.nix
@@ -0,0 +1,72 @@
+{ config, ... }:
+
+{
+  name = "gpauth-tls";
+
+  meta.maintainers = config.node.pkgs.gpauth.meta.maintainers;
+
+  nodes.machine =
+    { pkgs, ... }:
+    let
+      httpsServer = pkgs.writeText "gpauth-test-server.py" ''
+        import ssl
+        from http.server import BaseHTTPRequestHandler, HTTPServer
+
+        class Handler(BaseHTTPRequestHandler):
+            def do_GET(self):
+                body = b"<html><body>authenticated</body></html>"
+                self.send_response(200)
+                self.send_header("Content-Type", "text/html")
+                self.send_header("Content-Length", str(len(body)))
+                self.send_header("saml-auth-status", "1")
+                self.send_header("saml-username", "fixture-user")
+                self.send_header("prelogin-cookie", "fixture-cookie")
+                self.end_headers()
+                self.wfile.write(body)
+
+            def log_message(self, format, *args):
+                pass
+
+        context = ssl.SSLContext(ssl.PROTOCOL_TLS_SERVER)
+        context.load_cert_chain("cert.pem", "key.pem")
+
+        server = HTTPServer(("127.0.0.1", 4443), Handler)
+        server.socket = context.wrap_socket(server.socket, server_side=True)
+        server.serve_forever()
+      '';
+    in
+    {
+      imports = [ ./common/x11.nix ];
+
+      environment.systemPackages = [ pkgs.gpauth ];
+
+      systemd.services.gpauth-test-server = {
+        description = "gpauth test SAML endpoint";
+        wantedBy = [ "multi-user.target" ];
+        preStart = ''
+          ${pkgs.openssl}/bin/openssl req -x509 -newkey rsa:2048 -noenc \
+            -subj /CN=localhost -keyout key.pem -out cert.pem
+        '';
+        serviceConfig = {
+          ExecStart = "${pkgs.python3}/bin/python ${httpsServer}";
+          RuntimeDirectory = "gpauth-test-server";
+          WorkingDirectory = "/run/gpauth-test-server";
+        };
+      };
+    };
+
+  testScript = ''
+    machine.wait_for_x()
+    machine.wait_for_unit("gpauth-test-server.service")
+    machine.wait_for_open_port(4443)
+
+    output = machine.succeed(
+      "DISPLAY=:0 timeout 30s gpauth localhost "
+      "--saml-request https://127.0.0.1:4443/ "
+      # self-signed cert is used
+      "--ignore-tls-errors"
+    )
+    assert "fixture-user" in output
+    assert "fixture-cookie" in output
+  '';
+}
diff --git a/pkgs/by-name/gp/gpauth/package.nix b/pkgs/by-name/gp/gpauth/package.nix
index 108138b85044..63d027b2347e 100644
--- a/pkgs/by-name/gp/gpauth/package.nix
+++ b/pkgs/by-name/gp/gpauth/package.nix
@@ -7,6 +7,7 @@
   perl,
   webkitgtk_4_1,
   stdenv,
+  nixosTests,
   nix-update-script,
 }:
 
@@ -43,7 +44,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "--skip=cli::tests::client_version_arg_sets_profile_client_version"
   ];
 
-  passthru.updateScript = nix-update-script { };
+  passthru = {
+    updateScript = nix-update-script { };
+    tests.runtime-tls = nixosTests.gpauth-tls;
+  };
 
   meta = {
     changelog = "https://github.com/${finalAttrs.src.owner}/${finalAttrs.src.repo}/blob/${finalAttrs.src.rev}/changelog.md";
