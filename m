From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/tests/alps: migrate to new configurations option
Date: Mon, 21 Jul 2025 17:30:09 +0000
Message-ID: <427207.patch.7474d2fd5ce7@nixpkgs.nixlore.dev>
In-Reply-To: <427207@nixpkgs.nixlore.dev>
References: <427207@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427207/commits/7474d2fd5ce724a9d4fb0fe4d0480d2f438df013
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows us to access alps configurations through:
nixosTests.alps.config.configurations.server

And it can be imported by downstream users of Nixpkgs (like NGIpkgs).

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix        |   2 +-
 nixos/tests/alps.nix             | 119 -------------------------------
 nixos/tests/alps/alps-client.nix |  26 +++++++
 nixos/tests/alps/alps-server.nix |  37 ++++++++++
 nixos/tests/alps/alps.nix        |  75 +++++++++++++++++++
 5 files changed, 139 insertions(+), 120 deletions(-)
 delete mode 100644 nixos/tests/alps.nix
 create mode 100644 nixos/tests/alps/alps-client.nix
 create mode 100644 nixos/tests/alps/alps-server.nix
 create mode 100644 nixos/tests/alps/alps.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 652e0fd503e9..48351e7c976c 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -203,7 +203,7 @@ in
   alice-lg = runTest ./alice-lg.nix;
   alloy = runTest ./alloy.nix;
   allTerminfo = runTest ./all-terminfo.nix;
-  alps = runTest ./alps.nix;
+  alps = runTest ./alps/alps.nix;
   amazon-cloudwatch-agent = runTest ./amazon-cloudwatch-agent.nix;
   amazon-init-shell = runTest ./amazon-init-shell.nix;
   amazon-ssm-agent = runTest ./amazon-ssm-agent.nix;
diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
deleted file mode 100644
index 0ea9ea46e5ac..000000000000
--- a/nixos/tests/alps.nix
+++ /dev/null
@@ -1,119 +0,0 @@
-let
-  certs = import ./common/acme/server/snakeoil-certs.nix;
-  domain = certs.domain;
-in
-{ pkgs, ... }:
-{
-  name = "alps";
-  meta = with pkgs.lib.maintainers; {
-    maintainers = [ hmenke ];
-  };
-
-  nodes = {
-    server = {
-      imports = [ ./common/user-account.nix ];
-      security.pki.certificateFiles = [
-        certs.ca.cert
-      ];
-      networking.extraHosts = ''
-        127.0.0.1 ${domain}
-      '';
-      networking.firewall.allowedTCPPorts = [
-        25
-        465
-        993
-      ];
-      services.postfix = {
-        enable = true;
-        enableSubmission = true;
-        enableSubmissions = true;
-        tlsTrustedAuthorities = "${certs.ca.cert}";
-        config.smtpd_tls_chain_files = [
-          "${certs.${domain}.key}"
-          "${certs.${domain}.cert}"
-        ];
-      };
-      services.dovecot2 = {
-        enable = true;
-        enableImap = true;
-        sslCACert = "${certs.ca.cert}";
-        sslServerCert = "${certs.${domain}.cert}";
-        sslServerKey = "${certs.${domain}.key}";
-      };
-    };
-
-    client =
-      { nodes, config, ... }:
-      {
-        security.pki.certificateFiles = [
-          certs.ca.cert
-        ];
-        networking.extraHosts = ''
-          ${nodes.server.config.networking.primaryIPAddress} ${domain}
-        '';
-        services.alps = {
-          enable = true;
-          theme = "alps";
-          imaps = {
-            host = domain;
-            port = 993;
-          };
-          smtps = {
-            host = domain;
-            port = 465;
-          };
-        };
-        environment.systemPackages = [
-          (pkgs.writers.writePython3Bin "test-alps-login" { } ''
-            from urllib.request import build_opener, HTTPCookieProcessor, Request
-            from urllib.parse import urlencode, urljoin
-            from http.cookiejar import CookieJar
-
-            baseurl = "http://localhost:${toString config.services.alps.port}"
-            username = "alice"
-            password = "${nodes.server.config.users.users.alice.password}"
-            cookiejar = CookieJar()
-            cookieprocessor = HTTPCookieProcessor(cookiejar)
-            opener = build_opener(cookieprocessor)
-
-            data = urlencode({"username": username, "password": password}).encode()
-            req = Request(urljoin(baseurl, "login"), data=data, method="POST")
-            with opener.open(req) as ret:
-                # Check that the alps_session cookie is set
-                print(cookiejar)
-                assert any(cookie.name == "alps_session" for cookie in cookiejar)
-
-            req = Request(baseurl)
-            with opener.open(req) as ret:
-                # Check that the alps_session cookie is still there...
-                print(cookiejar)
-                assert any(cookie.name == "alps_session" for cookie in cookiejar)
-                # ...and that we have not been redirected back to the login page
-                print(ret.url)
-                assert ret.url == urljoin(baseurl, "mailbox/INBOX")
-
-            req = Request(urljoin(baseurl, "logout"))
-            with opener.open(req) as ret:
-                # Check that the alps_session cookie is now gone
-                print(cookiejar)
-                assert all(cookie.name != "alps_session" for cookie in cookiejar)
-          '')
-        ];
-      };
-  };
-
-  testScript =
-    { nodes, ... }:
-    ''
-      server.start()
-      server.wait_for_unit("postfix.service")
-      server.wait_for_unit("dovecot2.service")
-      server.wait_for_open_port(465)
-      server.wait_for_open_port(993)
-
-      client.start()
-      client.wait_for_unit("alps.service")
-      client.wait_for_open_port(${toString nodes.client.config.services.alps.port})
-      client.succeed("test-alps-login")
-    '';
-}
diff --git a/nixos/tests/alps/alps-client.nix b/nixos/tests/alps/alps-client.nix
new file mode 100644
index 000000000000..1e0f06bf4ca5
--- /dev/null
+++ b/nixos/tests/alps/alps-client.nix
@@ -0,0 +1,26 @@
+{ nodes, config, ... }:
+
+let
+  certs = import ../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  security.pki.certificateFiles = [
+    certs.ca.cert
+  ];
+  networking.extraHosts = ''
+    ${nodes.server.networking.primaryIPAddress} ${domain}
+  '';
+  services.alps = {
+    enable = true;
+    theme = "alps";
+    imaps = {
+      host = domain;
+      port = 993;
+    };
+    smtps = {
+      host = domain;
+      port = 465;
+    };
+  };
+}
diff --git a/nixos/tests/alps/alps-server.nix b/nixos/tests/alps/alps-server.nix
new file mode 100644
index 000000000000..8e6030179d73
--- /dev/null
+++ b/nixos/tests/alps/alps-server.nix
@@ -0,0 +1,37 @@
+{ pkgs, ... }:
+
+let
+  certs = import ../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  imports = [ ../common/user-account.nix ];
+  security.pki.certificateFiles = [
+    certs.ca.cert
+  ];
+  networking.extraHosts = ''
+    127.0.0.1 ${domain}
+  '';
+  networking.firewall.allowedTCPPorts = [
+    25
+    465
+    993
+  ];
+  services.postfix = {
+    enable = true;
+    enableSubmission = true;
+    enableSubmissions = true;
+    tlsTrustedAuthorities = "${certs.ca.cert}";
+    config.smtpd_tls_chain_files = [
+      "${certs.${domain}.key}"
+      "${certs.${domain}.cert}"
+    ];
+  };
+  services.dovecot2 = {
+    enable = true;
+    enableImap = true;
+    sslCACert = "${certs.ca.cert}";
+    sslServerCert = "${certs.${domain}.cert}";
+    sslServerKey = "${certs.${domain}.key}";
+  };
+}
diff --git a/nixos/tests/alps/alps.nix b/nixos/tests/alps/alps.nix
new file mode 100644
index 000000000000..86f8bf81f1f4
--- /dev/null
+++ b/nixos/tests/alps/alps.nix
@@ -0,0 +1,75 @@
+{ pkgs, ... }:
+{
+  name = "alps";
+  meta = with pkgs.lib.maintainers; {
+    maintainers = [ hmenke ];
+  };
+
+  configurations = {
+    server = ./alps-server.nix;
+    client = ./alps-client.nix;
+  };
+
+  nodes = {
+    server = {
+      # empty because node needs to be defined but has
+      # no test components
+    };
+
+    client =
+      { nodes, config, ... }:
+      {
+        environment.systemPackages = [
+          (pkgs.writers.writePython3Bin "test-alps-login" { } ''
+            from urllib.request import build_opener, HTTPCookieProcessor, Request
+            from urllib.parse import urlencode, urljoin
+            from http.cookiejar import CookieJar
+
+            baseurl = "http://localhost:${toString config.services.alps.port}"
+            username = "alice"
+            password = "${nodes.server.users.users.alice.password}"
+            cookiejar = CookieJar()
+            cookieprocessor = HTTPCookieProcessor(cookiejar)
+            opener = build_opener(cookieprocessor)
+
+            data = urlencode({"username": username, "password": password}).encode()
+            req = Request(urljoin(baseurl, "login"), data=data, method="POST")
+            with opener.open(req) as ret:
+                # Check that the alps_session cookie is set
+                print(cookiejar)
+                assert any(cookie.name == "alps_session" for cookie in cookiejar)
+
+            req = Request(baseurl)
+            with opener.open(req) as ret:
+                # Check that the alps_session cookie is still there...
+                print(cookiejar)
+                assert any(cookie.name == "alps_session" for cookie in cookiejar)
+                # ...and that we have not been redirected back to the login page
+                print(ret.url)
+                assert ret.url == urljoin(baseurl, "mailbox/INBOX")
+
+            req = Request(urljoin(baseurl, "logout"))
+            with opener.open(req) as ret:
+                # Check that the alps_session cookie is now gone
+                print(cookiejar)
+                assert all(cookie.name != "alps_session" for cookie in cookiejar)
+          '')
+        ];
+      };
+  };
+
+  testScript =
+    { nodes, ... }:
+    ''
+      server.start()
+      server.wait_for_unit("postfix.service")
+      server.wait_for_unit("dovecot2.service")
+      server.wait_for_open_port(465)
+      server.wait_for_open_port(993)
+
+      client.start()
+      client.wait_for_unit("alps.service")
+      client.wait_for_open_port(${toString nodes.client.services.alps.port})
+      client.succeed("test-alps-login")
+    '';
+}
