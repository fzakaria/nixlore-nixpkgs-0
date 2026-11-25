From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/tests/ghostunnel{,-modular}: move into directories
Date: Wed, 25 Nov 2026 18:29:26 +0000
Message-ID: <593212.patch.3e141ac57d70@nixpkgs.nixlore.dev>
In-Reply-To: <593212@nixpkgs.nixlore.dev>
References: <593212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593212/commits/3e141ac57d700f4799ffb6a2699c367819a1cb83
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5.5)
Signed-off-by: Robert Hensing <robert@roberthensing.nl>
---
 nixos/tests/all-tests.nix                  |   4 +-
 nixos/tests/ghostunnel-modular.nix         | 127 ---------------------
 nixos/tests/ghostunnel-modular/default.nix | 127 +++++++++++++++++++++
 nixos/tests/ghostunnel.nix                 | 121 --------------------
 nixos/tests/ghostunnel/default.nix         | 121 ++++++++++++++++++++
 5 files changed, 250 insertions(+), 250 deletions(-)
 delete mode 100644 nixos/tests/ghostunnel-modular.nix
 create mode 100644 nixos/tests/ghostunnel-modular/default.nix
 delete mode 100644 nixos/tests/ghostunnel.nix
 create mode 100644 nixos/tests/ghostunnel/default.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index efc2fc11548c..e4214d2252d0 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -751,8 +751,8 @@ in
   getaddrinfo = runTest ./getaddrinfo.nix;
   geth = runTest ./geth.nix;
   ghostfolio = runTest ./ghostfolio.nix;
-  ghostunnel = runTest ./ghostunnel.nix;
-  ghostunnel-modular = runTest ./ghostunnel-modular.nix;
+  ghostunnel = runTest ./ghostunnel;
+  ghostunnel-modular = runTest ./ghostunnel-modular;
   git-pages-modular = runTest ./git-pages.nix;
   gitdaemon = runTest ./gitdaemon.nix;
   gitea = import ./gitea.nix {
diff --git a/nixos/tests/ghostunnel-modular.nix b/nixos/tests/ghostunnel-modular.nix
deleted file mode 100644
index 92df955ef884..000000000000
--- a/nixos/tests/ghostunnel-modular.nix
+++ /dev/null
@@ -1,127 +0,0 @@
-{ hostPkgs, lib, ... }:
-{
-  _class = "nixosTest";
-  name = "ghostunnel";
-  nodes = {
-    backend =
-      { pkgs, ... }:
-      {
-        services.nginx.enable = true;
-        services.nginx.virtualHosts."backend".root = pkgs.runCommand "webroot" { } ''
-          mkdir $out
-          echo hi >$out/hi.txt
-        '';
-        networking.firewall.allowedTCPPorts = [ 80 ];
-      };
-    service =
-      { pkgs, ... }:
-      {
-        system.services."ghostunnel-plain-old" = {
-          imports = [ pkgs.ghostunnel.services.default ];
-          ghostunnel = {
-            listen = "0.0.0.0:443";
-            cert = "/root/service-cert.pem";
-            key = "/root/service-key.pem";
-            disableAuthentication = true;
-            target = "backend:80";
-            unsafeTarget = true;
-          };
-        };
-        system.services."ghostunnel-client-cert" = {
-          imports = [ pkgs.ghostunnel.services.default ];
-          ghostunnel = {
-            listen = "0.0.0.0:1443";
-            cert = "/root/service-cert.pem";
-            key = "/root/service-key.pem";
-            cacert = "/root/ca.pem";
-            target = "backend:80";
-            allowCN = [ "client" ];
-            unsafeTarget = true;
-          };
-        };
-        networking.firewall.allowedTCPPorts = [
-          443
-          1443
-        ];
-      };
-    client =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = [
-          pkgs.curl
-        ];
-      };
-  };
-
-  testScript = ''
-    import subprocess
-
-    # prepare certificates
-
-    def cmd(command):
-      print(f"+{command}")
-      r = subprocess.run(command, shell=True).returncode
-      if r != 0:
-        raise Exception(f"Command {command} failed with exit code {r}")
-
-    # Create CA
-    cmd("${hostPkgs.openssl}/bin/openssl genrsa -out ca-key.pem 4096")
-    cmd("${hostPkgs.openssl}/bin/openssl req -new -x509 -days 365 -key ca-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca.pem")
-
-    # Create service
-    cmd("${hostPkgs.openssl}/bin/openssl genrsa -out service-key.pem 4096")
-    cmd("${hostPkgs.openssl}/bin/openssl req -subj '/CN=service' -sha256 -new -key service-key.pem -out service.csr")
-    cmd("echo subjectAltName = DNS:service,IP:127.0.0.1 >> extfile.cnf")
-    cmd("echo extendedKeyUsage = serverAuth >> extfile.cnf")
-    cmd("${hostPkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in service.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out service-cert.pem -extfile extfile.cnf")
-
-    # Create client
-    cmd("${hostPkgs.openssl}/bin/openssl genrsa -out client-key.pem 4096")
-    cmd("${hostPkgs.openssl}/bin/openssl req -subj '/CN=client' -new -key client-key.pem -out client.csr")
-    cmd("echo extendedKeyUsage = clientAuth > extfile-client.cnf")
-    cmd("${hostPkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in client.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out client-cert.pem -extfile extfile-client.cnf")
-
-    cmd("ls -al")
-
-    start_all()
-
-    # Configuration
-    service.copy_from_host("ca.pem", "/root/ca.pem")
-    service.copy_from_host("service-cert.pem", "/root/service-cert.pem")
-    service.copy_from_host("service-key.pem", "/root/service-key.pem")
-    client.copy_from_host("ca.pem", "/root/ca.pem")
-    client.copy_from_host("service-cert.pem", "/root/service-cert.pem")
-    client.copy_from_host("client-cert.pem", "/root/client-cert.pem")
-    client.copy_from_host("client-key.pem", "/root/client-key.pem")
-
-    backend.wait_for_unit("nginx.service")
-    service.wait_for_unit("multi-user.target")
-    service.wait_for_unit("multi-user.target")
-    client.wait_for_unit("multi-user.target")
-
-    # The servers start before the certificates are copied, and retry only
-    # every 5 seconds. Restart them now that the files exist.
-    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-plain-old ghostunnel-client-cert")
-    service.wait_for_open_port(443)
-    service.wait_for_open_port(1443)
-
-    # Check assumptions before the real test
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
-
-    # Plain old simple TLS can connect, ignoring cert
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --insecure https://service/hi.txt) <(echo hi)'")
-
-    # Plain old simple TLS provides correct signature with its cert
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service/hi.txt) <(echo hi)'")
-
-    # Client can authenticate with certificate
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cert /root/client-cert.pem --key /root/client-key.pem --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
-
-    # Client must authenticate with certificate
-    client.fail("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
-  '';
-
-  meta.maintainers = with lib.maintainers; [
-    roberth
-  ];
-}
diff --git a/nixos/tests/ghostunnel-modular/default.nix b/nixos/tests/ghostunnel-modular/default.nix
new file mode 100644
index 000000000000..92df955ef884
--- /dev/null
+++ b/nixos/tests/ghostunnel-modular/default.nix
@@ -0,0 +1,127 @@
+{ hostPkgs, lib, ... }:
+{
+  _class = "nixosTest";
+  name = "ghostunnel";
+  nodes = {
+    backend =
+      { pkgs, ... }:
+      {
+        services.nginx.enable = true;
+        services.nginx.virtualHosts."backend".root = pkgs.runCommand "webroot" { } ''
+          mkdir $out
+          echo hi >$out/hi.txt
+        '';
+        networking.firewall.allowedTCPPorts = [ 80 ];
+      };
+    service =
+      { pkgs, ... }:
+      {
+        system.services."ghostunnel-plain-old" = {
+          imports = [ pkgs.ghostunnel.services.default ];
+          ghostunnel = {
+            listen = "0.0.0.0:443";
+            cert = "/root/service-cert.pem";
+            key = "/root/service-key.pem";
+            disableAuthentication = true;
+            target = "backend:80";
+            unsafeTarget = true;
+          };
+        };
+        system.services."ghostunnel-client-cert" = {
+          imports = [ pkgs.ghostunnel.services.default ];
+          ghostunnel = {
+            listen = "0.0.0.0:1443";
+            cert = "/root/service-cert.pem";
+            key = "/root/service-key.pem";
+            cacert = "/root/ca.pem";
+            target = "backend:80";
+            allowCN = [ "client" ];
+            unsafeTarget = true;
+          };
+        };
+        networking.firewall.allowedTCPPorts = [
+          443
+          1443
+        ];
+      };
+    client =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          pkgs.curl
+        ];
+      };
+  };
+
+  testScript = ''
+    import subprocess
+
+    # prepare certificates
+
+    def cmd(command):
+      print(f"+{command}")
+      r = subprocess.run(command, shell=True).returncode
+      if r != 0:
+        raise Exception(f"Command {command} failed with exit code {r}")
+
+    # Create CA
+    cmd("${hostPkgs.openssl}/bin/openssl genrsa -out ca-key.pem 4096")
+    cmd("${hostPkgs.openssl}/bin/openssl req -new -x509 -days 365 -key ca-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca.pem")
+
+    # Create service
+    cmd("${hostPkgs.openssl}/bin/openssl genrsa -out service-key.pem 4096")
+    cmd("${hostPkgs.openssl}/bin/openssl req -subj '/CN=service' -sha256 -new -key service-key.pem -out service.csr")
+    cmd("echo subjectAltName = DNS:service,IP:127.0.0.1 >> extfile.cnf")
+    cmd("echo extendedKeyUsage = serverAuth >> extfile.cnf")
+    cmd("${hostPkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in service.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out service-cert.pem -extfile extfile.cnf")
+
+    # Create client
+    cmd("${hostPkgs.openssl}/bin/openssl genrsa -out client-key.pem 4096")
+    cmd("${hostPkgs.openssl}/bin/openssl req -subj '/CN=client' -new -key client-key.pem -out client.csr")
+    cmd("echo extendedKeyUsage = clientAuth > extfile-client.cnf")
+    cmd("${hostPkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in client.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out client-cert.pem -extfile extfile-client.cnf")
+
+    cmd("ls -al")
+
+    start_all()
+
+    # Configuration
+    service.copy_from_host("ca.pem", "/root/ca.pem")
+    service.copy_from_host("service-cert.pem", "/root/service-cert.pem")
+    service.copy_from_host("service-key.pem", "/root/service-key.pem")
+    client.copy_from_host("ca.pem", "/root/ca.pem")
+    client.copy_from_host("service-cert.pem", "/root/service-cert.pem")
+    client.copy_from_host("client-cert.pem", "/root/client-cert.pem")
+    client.copy_from_host("client-key.pem", "/root/client-key.pem")
+
+    backend.wait_for_unit("nginx.service")
+    service.wait_for_unit("multi-user.target")
+    service.wait_for_unit("multi-user.target")
+    client.wait_for_unit("multi-user.target")
+
+    # The servers start before the certificates are copied, and retry only
+    # every 5 seconds. Restart them now that the files exist.
+    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-plain-old ghostunnel-client-cert")
+    service.wait_for_open_port(443)
+    service.wait_for_open_port(1443)
+
+    # Check assumptions before the real test
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
+
+    # Plain old simple TLS can connect, ignoring cert
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --insecure https://service/hi.txt) <(echo hi)'")
+
+    # Plain old simple TLS provides correct signature with its cert
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service/hi.txt) <(echo hi)'")
+
+    # Client can authenticate with certificate
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cert /root/client-cert.pem --key /root/client-key.pem --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
+
+    # Client must authenticate with certificate
+    client.fail("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
+  '';
+
+  meta.maintainers = with lib.maintainers; [
+    roberth
+  ];
+}
diff --git a/nixos/tests/ghostunnel.nix b/nixos/tests/ghostunnel.nix
deleted file mode 100644
index 74ad584b312b..000000000000
--- a/nixos/tests/ghostunnel.nix
+++ /dev/null
@@ -1,121 +0,0 @@
-{ pkgs, ... }:
-{
-  name = "ghostunnel";
-  nodes = {
-    backend =
-      { pkgs, ... }:
-      {
-        services.nginx.enable = true;
-        services.nginx.virtualHosts."backend".root = pkgs.runCommand "webroot" { } ''
-          mkdir $out
-          echo hi >$out/hi.txt
-        '';
-        networking.firewall.allowedTCPPorts = [ 80 ];
-      };
-    service =
-      { ... }:
-      {
-        services.ghostunnel.enable = true;
-        services.ghostunnel.servers."plain-old" = {
-          listen = "0.0.0.0:443";
-          cert = "/root/service-cert.pem";
-          key = "/root/service-key.pem";
-          disableAuthentication = true;
-          target = "backend:80";
-          unsafeTarget = true;
-        };
-        services.ghostunnel.servers."client-cert" = {
-          listen = "0.0.0.0:1443";
-          cert = "/root/service-cert.pem";
-          key = "/root/service-key.pem";
-          cacert = "/root/ca.pem";
-          target = "backend:80";
-          allowCN = [ "client" ];
-          unsafeTarget = true;
-        };
-        networking.firewall.allowedTCPPorts = [
-          443
-          1443
-        ];
-      };
-    client =
-      { pkgs, ... }:
-      {
-        environment.systemPackages = [
-          pkgs.curl
-        ];
-      };
-  };
-
-  testScript = ''
-    import subprocess
-
-    # prepare certificates
-
-    def cmd(command):
-      print(f"+{command}")
-      r = subprocess.run(command, shell=True).returncode
-      if r != 0:
-        raise Exception(f"Command {command} failed with exit code {r}")
-
-    # Create CA
-    cmd("${pkgs.openssl}/bin/openssl genrsa -out ca-key.pem 4096")
-    cmd("${pkgs.openssl}/bin/openssl req -new -x509 -days 365 -key ca-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca.pem")
-
-    # Create service
-    cmd("${pkgs.openssl}/bin/openssl genrsa -out service-key.pem 4096")
-    cmd("${pkgs.openssl}/bin/openssl req -subj '/CN=service' -sha256 -new -key service-key.pem -out service.csr")
-    cmd("echo subjectAltName = DNS:service,IP:127.0.0.1 >> extfile.cnf")
-    cmd("echo extendedKeyUsage = serverAuth >> extfile.cnf")
-    cmd("${pkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in service.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out service-cert.pem -extfile extfile.cnf")
-
-    # Create client
-    cmd("${pkgs.openssl}/bin/openssl genrsa -out client-key.pem 4096")
-    cmd("${pkgs.openssl}/bin/openssl req -subj '/CN=client' -new -key client-key.pem -out client.csr")
-    cmd("echo extendedKeyUsage = clientAuth > extfile-client.cnf")
-    cmd("${pkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in client.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out client-cert.pem -extfile extfile-client.cnf")
-
-    cmd("ls -al")
-
-    start_all()
-
-    # Configuration
-    service.copy_from_host("ca.pem", "/root/ca.pem")
-    service.copy_from_host("service-cert.pem", "/root/service-cert.pem")
-    service.copy_from_host("service-key.pem", "/root/service-key.pem")
-    client.copy_from_host("ca.pem", "/root/ca.pem")
-    client.copy_from_host("service-cert.pem", "/root/service-cert.pem")
-    client.copy_from_host("client-cert.pem", "/root/client-cert.pem")
-    client.copy_from_host("client-key.pem", "/root/client-key.pem")
-
-    backend.wait_for_unit("nginx.service")
-    service.wait_for_unit("multi-user.target")
-    service.wait_for_unit("multi-user.target")
-    client.wait_for_unit("multi-user.target")
-
-    # The servers start before the certificates are copied, and can reach
-    # systemd's start limit before then. Restart them now that the files exist.
-    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-plain-old ghostunnel-server-client-cert")
-    service.wait_for_open_port(443)
-    service.wait_for_open_port(1443)
-
-    # Check assumptions before the real test
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
-
-    # Plain old simple TLS can connect, ignoring cert
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --insecure https://service/hi.txt) <(echo hi)'")
-
-    # Plain old simple TLS provides correct signature with its cert
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service/hi.txt) <(echo hi)'")
-
-    # Client can authenticate with certificate
-    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cert /root/client-cert.pem --key /root/client-key.pem --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
-
-    # Client must authenticate with certificate
-    client.fail("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
-  '';
-
-  meta.maintainers = with pkgs.lib.maintainers; [
-    roberth
-  ];
-}
diff --git a/nixos/tests/ghostunnel/default.nix b/nixos/tests/ghostunnel/default.nix
new file mode 100644
index 000000000000..74ad584b312b
--- /dev/null
+++ b/nixos/tests/ghostunnel/default.nix
@@ -0,0 +1,121 @@
+{ pkgs, ... }:
+{
+  name = "ghostunnel";
+  nodes = {
+    backend =
+      { pkgs, ... }:
+      {
+        services.nginx.enable = true;
+        services.nginx.virtualHosts."backend".root = pkgs.runCommand "webroot" { } ''
+          mkdir $out
+          echo hi >$out/hi.txt
+        '';
+        networking.firewall.allowedTCPPorts = [ 80 ];
+      };
+    service =
+      { ... }:
+      {
+        services.ghostunnel.enable = true;
+        services.ghostunnel.servers."plain-old" = {
+          listen = "0.0.0.0:443";
+          cert = "/root/service-cert.pem";
+          key = "/root/service-key.pem";
+          disableAuthentication = true;
+          target = "backend:80";
+          unsafeTarget = true;
+        };
+        services.ghostunnel.servers."client-cert" = {
+          listen = "0.0.0.0:1443";
+          cert = "/root/service-cert.pem";
+          key = "/root/service-key.pem";
+          cacert = "/root/ca.pem";
+          target = "backend:80";
+          allowCN = [ "client" ];
+          unsafeTarget = true;
+        };
+        networking.firewall.allowedTCPPorts = [
+          443
+          1443
+        ];
+      };
+    client =
+      { pkgs, ... }:
+      {
+        environment.systemPackages = [
+          pkgs.curl
+        ];
+      };
+  };
+
+  testScript = ''
+    import subprocess
+
+    # prepare certificates
+
+    def cmd(command):
+      print(f"+{command}")
+      r = subprocess.run(command, shell=True).returncode
+      if r != 0:
+        raise Exception(f"Command {command} failed with exit code {r}")
+
+    # Create CA
+    cmd("${pkgs.openssl}/bin/openssl genrsa -out ca-key.pem 4096")
+    cmd("${pkgs.openssl}/bin/openssl req -new -x509 -days 365 -key ca-key.pem -sha256 -subj '/C=NL/ST=Zuid-Holland/L=The Hague/O=Stevige Balken en Planken B.V./OU=OpSec/CN=Certificate Authority' -out ca.pem")
+
+    # Create service
+    cmd("${pkgs.openssl}/bin/openssl genrsa -out service-key.pem 4096")
+    cmd("${pkgs.openssl}/bin/openssl req -subj '/CN=service' -sha256 -new -key service-key.pem -out service.csr")
+    cmd("echo subjectAltName = DNS:service,IP:127.0.0.1 >> extfile.cnf")
+    cmd("echo extendedKeyUsage = serverAuth >> extfile.cnf")
+    cmd("${pkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in service.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out service-cert.pem -extfile extfile.cnf")
+
+    # Create client
+    cmd("${pkgs.openssl}/bin/openssl genrsa -out client-key.pem 4096")
+    cmd("${pkgs.openssl}/bin/openssl req -subj '/CN=client' -new -key client-key.pem -out client.csr")
+    cmd("echo extendedKeyUsage = clientAuth > extfile-client.cnf")
+    cmd("${pkgs.openssl}/bin/openssl x509 -req -days 365 -sha256 -in client.csr -CA ca.pem -CAkey ca-key.pem -CAcreateserial -out client-cert.pem -extfile extfile-client.cnf")
+
+    cmd("ls -al")
+
+    start_all()
+
+    # Configuration
+    service.copy_from_host("ca.pem", "/root/ca.pem")
+    service.copy_from_host("service-cert.pem", "/root/service-cert.pem")
+    service.copy_from_host("service-key.pem", "/root/service-key.pem")
+    client.copy_from_host("ca.pem", "/root/ca.pem")
+    client.copy_from_host("service-cert.pem", "/root/service-cert.pem")
+    client.copy_from_host("client-cert.pem", "/root/client-cert.pem")
+    client.copy_from_host("client-key.pem", "/root/client-key.pem")
+
+    backend.wait_for_unit("nginx.service")
+    service.wait_for_unit("multi-user.target")
+    service.wait_for_unit("multi-user.target")
+    client.wait_for_unit("multi-user.target")
+
+    # The servers start before the certificates are copied, and can reach
+    # systemd's start limit before then. Restart them now that the files exist.
+    service.succeed("systemctl reset-failed && systemctl restart ghostunnel-server-plain-old ghostunnel-server-client-cert")
+    service.wait_for_open_port(443)
+    service.wait_for_open_port(1443)
+
+    # Check assumptions before the real test
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter http://backend/hi.txt) <(echo hi)'")
+
+    # Plain old simple TLS can connect, ignoring cert
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --insecure https://service/hi.txt) <(echo hi)'")
+
+    # Plain old simple TLS provides correct signature with its cert
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service/hi.txt) <(echo hi)'")
+
+    # Client can authenticate with certificate
+    client.succeed("bash -c 'diff <(curl -v --no-progress-meter --cert /root/client-cert.pem --key /root/client-key.pem --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
+
+    # Client must authenticate with certificate
+    client.fail("bash -c 'diff <(curl -v --no-progress-meter --cacert /root/ca.pem https://service:1443/hi.txt) <(echo hi)'")
+  '';
+
+  meta.maintainers = with pkgs.lib.maintainers; [
+    roberth
+  ];
+}
