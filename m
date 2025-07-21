From: "Ethan Carter Edwards" <ethan@ethancedwards.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/stalwart: split config into separate file
Date: Mon, 21 Jul 2025 03:49:31 +0000
Message-ID: <427050.patch.e7db3c950fb2@nixpkgs.nixlore.dev>
In-Reply-To: <427050@nixpkgs.nixlore.dev>
References: <427050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/427050/commits/e7db3c950fb2902fc31ef4fd7573993713dffc80
X-GitHub-Login: ethancedwards8
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NGIpkgs (ngi-nix) is interested in reusing some of the stalwart test's
config. Split it into a separate file.

Signed-off-by: Ethan Carter Edwards <ethan@ethancedwards.com>
---
 nixos/tests/all-tests.nix                     |   2 +-
 nixos/tests/stalwart-mail.nix                 | 155 ------------------
 nixos/tests/stalwart/stalwart-mail-config.nix |  81 +++++++++
 nixos/tests/stalwart/stalwart-mail.nix        |  85 ++++++++++
 4 files changed, 167 insertions(+), 156 deletions(-)
 delete mode 100644 nixos/tests/stalwart-mail.nix
 create mode 100644 nixos/tests/stalwart/stalwart-mail-config.nix
 create mode 100644 nixos/tests/stalwart/stalwart-mail.nix

diff --git a/nixos/tests/all-tests.nix b/nixos/tests/all-tests.nix
index 166dbbdca2e5..fd7caf0bacf6 100644
--- a/nixos/tests/all-tests.nix
+++ b/nixos/tests/all-tests.nix
@@ -1331,7 +1331,7 @@ in
   ssh-audit = runTest ./ssh-audit.nix;
   sssd = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd.nix { };
   sssd-ldap = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./sssd-ldap.nix { };
-  stalwart-mail = runTest ./stalwart-mail.nix;
+  stalwart-mail = runTest ./stalwart/stalwart-mail.nix;
   stargazer = runTest ./web-servers/stargazer.nix;
   starship = runTest ./starship.nix;
   stash = handleTestOn [ "x86_64-linux" "aarch64-linux" ] ./stash.nix { };
diff --git a/nixos/tests/stalwart-mail.nix b/nixos/tests/stalwart-mail.nix
deleted file mode 100644
index 4eef33e63e81..000000000000
--- a/nixos/tests/stalwart-mail.nix
+++ /dev/null
@@ -1,155 +0,0 @@
-# Rudimentary test checking that the Stalwart email server can:
-# - receive some message through SMTP submission, then
-# - serve this message through IMAP.
-
-let
-  certs = import ./common/acme/server/snakeoil-certs.nix;
-  domain = certs.domain;
-
-in
-{ lib, ... }:
-{
-  name = "stalwart-mail";
-
-  nodes.main =
-    { pkgs, ... }:
-    {
-      security.pki.certificateFiles = [ certs.ca.cert ];
-
-      services.stalwart-mail = {
-        enable = true;
-        settings = {
-          server.hostname = domain;
-
-          certificate."snakeoil" = {
-            cert = "%{file:${certs.${domain}.cert}}%";
-            private-key = "%{file:${certs.${domain}.key}}%";
-          };
-
-          server.tls = {
-            certificate = "snakeoil";
-            enable = true;
-            implicit = false;
-          };
-
-          server.listener = {
-            "smtp-submission" = {
-              bind = [ "[::]:587" ];
-              protocol = "smtp";
-            };
-
-            "imap" = {
-              bind = [ "[::]:143" ];
-              protocol = "imap";
-            };
-
-            "http" = {
-              bind = [ "[::]:80" ];
-              protocol = "http";
-            };
-          };
-
-          session.auth.mechanisms = "[plain]";
-          session.auth.directory = "'in-memory'";
-          storage.directory = "in-memory";
-
-          storage.data = "rocksdb";
-          storage.fts = "rocksdb";
-          storage.blob = "rocksdb";
-          storage.lookup = "rocksdb";
-
-          session.rcpt.directory = "'in-memory'";
-          queue.outbound.next-hop = "'local'";
-
-          store."rocksdb" = {
-            type = "rocksdb";
-            path = "/var/lib/stalwart-mail/data";
-            compression = "lz4";
-          };
-
-          directory."in-memory" = {
-            type = "memory";
-            principals = [
-              {
-                class = "individual";
-                name = "alice";
-                secret = "foobar";
-                email = [ "alice@${domain}" ];
-              }
-              {
-                class = "individual";
-                name = "bob";
-                secret = "foobar";
-                email = [ "bob@${domain}" ];
-              }
-            ];
-          };
-        };
-      };
-
-      environment.systemPackages = [
-        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
-          from smtplib import SMTP
-
-          with SMTP('localhost', 587) as smtp:
-              smtp.starttls()
-              smtp.login('alice', 'foobar')
-              smtp.sendmail(
-                  'alice@${domain}',
-                  'bob@${domain}',
-                  """
-                      From: alice@${domain}
-                      To: bob@${domain}
-                      Subject: Some test message
-
-                      This is a test message.
-                  """.strip()
-              )
-        '')
-
-        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
-          from imaplib import IMAP4
-
-          with IMAP4('localhost') as imap:
-              imap.starttls()
-              status, [caps] = imap.login('bob', 'foobar')
-              assert status == 'OK'
-              imap.select()
-              status, [ref] = imap.search(None, 'ALL')
-              assert status == 'OK'
-              [msgId] = ref.split()
-              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
-              assert status == 'OK'
-              assert msg[0][1].strip() == b'This is a test message.'
-        '')
-      ];
-    };
-
-  testScript = # python
-    ''
-      main.wait_for_unit("stalwart-mail.service")
-      main.wait_for_open_port(587)
-      main.wait_for_open_port(143)
-      main.wait_for_open_port(80)
-
-      main.succeed("test-smtp-submission")
-
-      # restart stalwart to test rocksdb compaction of existing database
-      main.succeed("systemctl restart stalwart-mail.service")
-      main.wait_for_open_port(587)
-      main.wait_for_open_port(143)
-
-      main.succeed("test-imap-read")
-
-      main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN")
-      main.succeed("curl --fail http://localhost")
-    '';
-
-  meta = {
-    maintainers = with lib.maintainers; [
-      happysalada
-      euxane
-      onny
-    ];
-  };
-}
diff --git a/nixos/tests/stalwart/stalwart-mail-config.nix b/nixos/tests/stalwart/stalwart-mail-config.nix
new file mode 100644
index 000000000000..800090ab5949
--- /dev/null
+++ b/nixos/tests/stalwart/stalwart-mail-config.nix
@@ -0,0 +1,81 @@
+{ pkgs, lib, ... }:
+
+let
+  certs = import ../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{
+  security.pki.certificateFiles = [ certs.ca.cert ];
+
+  services.stalwart-mail = {
+    enable = true;
+    settings = {
+      server.hostname = domain;
+
+      certificate."snakeoil" = {
+        cert = "%{file:${certs.${domain}.cert}}%";
+        private-key = "%{file:${certs.${domain}.key}}%";
+      };
+
+      server.tls = {
+        certificate = "snakeoil";
+        enable = true;
+        implicit = false;
+      };
+
+      server.listener = {
+        "smtp-submission" = {
+          bind = [ "[::]:587" ];
+          protocol = "smtp";
+        };
+
+        "imap" = {
+          bind = [ "[::]:143" ];
+          protocol = "imap";
+        };
+
+        "http" = {
+          bind = [ "[::]:80" ];
+          protocol = "http";
+        };
+      };
+
+      session.auth.mechanisms = "[plain]";
+      session.auth.directory = "'in-memory'";
+      storage.directory = "in-memory";
+
+      storage.data = "rocksdb";
+      storage.fts = "rocksdb";
+      storage.blob = "rocksdb";
+      storage.lookup = "rocksdb";
+
+      session.rcpt.directory = "'in-memory'";
+      queue.outbound.next-hop = "'local'";
+
+      store."rocksdb" = {
+        type = "rocksdb";
+        path = "/var/lib/stalwart-mail/data";
+        compression = "lz4";
+      };
+
+      directory."in-memory" = {
+        type = "memory";
+        principals = [
+          {
+            class = "individual";
+            name = "alice";
+            secret = "foobar";
+            email = [ "alice@${domain}" ];
+          }
+          {
+            class = "individual";
+            name = "bob";
+            secret = "foobar";
+            email = [ "bob@${domain}" ];
+          }
+        ];
+      };
+    };
+  };
+
+}
diff --git a/nixos/tests/stalwart/stalwart-mail.nix b/nixos/tests/stalwart/stalwart-mail.nix
new file mode 100644
index 000000000000..f7b733f7f658
--- /dev/null
+++ b/nixos/tests/stalwart/stalwart-mail.nix
@@ -0,0 +1,85 @@
+# Rudimentary test checking that the Stalwart email server can:
+# - receive some message through SMTP submission, then
+# - serve this message through IMAP.
+
+let
+  certs = import ../common/acme/server/snakeoil-certs.nix;
+  domain = certs.domain;
+in
+{ lib, ... }:
+{
+  name = "stalwart-mail";
+
+  nodes.main =
+    { pkgs, ... }:
+    {
+      imports = [
+        ./stalwart-mail-config.nix
+      ];
+
+      environment.systemPackages = [
+        (pkgs.writers.writePython3Bin "test-smtp-submission" { } ''
+          from smtplib import SMTP
+
+          with SMTP('localhost', 587) as smtp:
+              smtp.starttls()
+              smtp.login('alice', 'foobar')
+              smtp.sendmail(
+                  'alice@${domain}',
+                  'bob@${domain}',
+                  """
+                      From: alice@${domain}
+                      To: bob@${domain}
+                      Subject: Some test message
+
+                      This is a test message.
+                  """.strip()
+              )
+        '')
+
+        (pkgs.writers.writePython3Bin "test-imap-read" { } ''
+          from imaplib import IMAP4
+
+          with IMAP4('localhost') as imap:
+              imap.starttls()
+              status, [caps] = imap.login('bob', 'foobar')
+              assert status == 'OK'
+              imap.select()
+              status, [ref] = imap.search(None, 'ALL')
+              assert status == 'OK'
+              [msgId] = ref.split()
+              status, msg = imap.fetch(msgId, 'BODY[TEXT]')
+              assert status == 'OK'
+              assert msg[0][1].strip() == b'This is a test message.'
+        '')
+      ];
+    };
+
+  testScript = # python
+    ''
+      main.wait_for_unit("stalwart-mail.service")
+      main.wait_for_open_port(587)
+      main.wait_for_open_port(143)
+      main.wait_for_open_port(80)
+
+      main.succeed("test-smtp-submission")
+
+      # restart stalwart to test rocksdb compaction of existing database
+      main.succeed("systemctl restart stalwart-mail.service")
+      main.wait_for_open_port(587)
+      main.wait_for_open_port(143)
+
+      main.succeed("test-imap-read")
+
+      main.succeed("test -d /var/cache/stalwart-mail/STALWART_WEBADMIN")
+      main.succeed("curl --fail http://localhost")
+    '';
+
+  meta = {
+    maintainers = with lib.maintainers; [
+      happysalada
+      euxane
+      onny
+    ];
+  };
+}
