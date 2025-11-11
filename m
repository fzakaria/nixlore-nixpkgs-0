From: "6543" <6543@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: Add services.nextcloud.settings.mail_* options
Date: Tue, 11 Nov 2025 03:32:58 +0000
Message-ID: <460529.c3514853621@nixpkgs.nixlore.dev>
In-Reply-To: <460529@nixpkgs.nixlore.dev>
References: <460529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/460529#issuecomment-3514853621
X-GitHub-Login: 6543
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tried to create a test for sendmail based on your test ...
```nix
          environment.systemPackages = [
            pkgs.msmtp
          ];
          environment.etc."msmtprc".text = ''
            defaults
            auth on
            tls on
            tls_starttls on
            account default
            host ${domain}
            port 587
            from alice@${domain}
            user alice
            password foobar
          '';
```
let me send via sendmail inside the test vms from nextcloud to stalward manually ... BUT nextcloud fails to do so :/

   click to expand
```patch
From eb766e6d0af65510f951334598f1ced6e9451e2e Mon Sep 17 00:00:00 2001
From: 6543 <6543@obermui.de>
Date: Tue, 11 Nov 2025 04:31:46 +0100
Subject: [PATCH] nixos/nextcloud: add test for mail config via sendmail

---
 nixos/tests/nextcloud/default.nix       |   1 +
 nixos/tests/nextcloud/with-sendmail.nix | 109 ++++++++++++++++++++++++
 2 files changed, 110 insertions(+)
 create mode 100644 nixos/tests/nextcloud/with-sendmail.nix

diff --git a/nixos/tests/nextcloud/default.nix b/nixos/tests/nextcloud/default.nix
index 72f7a28070b5..e4b71f1d4385 100644
--- a/nixos/tests/nextcloud/default.nix
+++ b/nixos/tests/nextcloud/default.nix
@@ -136,6 +136,7 @@ let
         ./with-postgresql-and-redis.nix
         ./with-objectstore.nix
         ./with-mail.nix
+        ./with-sendmail.nix
       ]
       ++ (pkgs.lib.optional (version >= 32) ./without-admin-user.nix)
     );
diff --git a/nixos/tests/nextcloud/with-sendmail.nix b/nixos/tests/nextcloud/with-sendmail.nix
new file mode 100644
index 000000000000..a41b55f148c1
--- /dev/null
+++ b/nixos/tests/nextcloud/with-sendmail.nix
@@ -0,0 +1,109 @@
+{
+  name,
+  pkgs,
+  testBase,
+  system,
+  ...
+}:
+with import ../../lib/testing-python.nix { inherit system pkgs; };
+runTest (
+  { config, lib, ... }:
+  let
+    certs = import ../common/acme/server/snakeoil-certs.nix;
+    domain = certs.domain;
+  in
+  {
+    inherit name;
+
+    meta.maintainers = lib.teams.nextcloud.members;
+
+    imports = [ testBase ];
+
+    nodes = {
+      nextcloud =
+        {
+          config,
+          pkgs,
+          nodes,
+          ...
+        }:
+        {
+          security.pki.certificateFiles = [ certs.ca.cert ];
+
+          networking.extraHosts = ''
+            ${nodes.stalwart.networking.primaryIPAddress} ${domain}
+          '';
+
+          environment.etc."nextcloud/mail_smtppassword".text = "foobar";
+          environment.systemPackages = [
+            pkgs.msmtp
+          ];
+          environment.etc."msmtprc".text = ''
+            defaults
+            auth on
+            tls on
+            tls_starttls on
+            account default
+            host ${domain}
+            port 587
+            from alice@${domain}
+            user alice
+            password foobar
+          '';
+
+          services.nextcloud.config = {
+            dbtype = "sqlite";
+
+            mail = {
+              from_address = "alice";
+              inherit domain;
+              smtpmode = "sendmail";
+              send_plaintext_only = true;
+            };
+          };
+        };
+
+      stalwart =
+        { pkgs, ... }:
+        {
+          imports = [ ../stalwart/stalwart-mail-config.nix ];
+
+          networking.firewall.allowedTCPPorts = [ 587 ];
+
+          environment.systemPackages = [
+            (pkgs.writers.writePython3Bin "test-imap-read" { } ''
+              from imaplib import IMAP4
+
+              with IMAP4('localhost') as imap:
+                  imap.starttls()
+                  status, [caps] = imap.login('bob', 'foobar')
+                  assert status == 'OK'
+                  imap.select()
+                  status, [ref] = imap.search(None, 'ALL')
+                  assert status == 'OK'
+                  [msgId] = ref.split()
+                  status, msg = imap.fetch(msgId, 'BODY[TEXT]')
+                  assert status == 'OK'
+                  assert (msg[0][1].strip()
+                          == (b'Well done, ${config.adminuser}!\r\n\r\n'
+                              b'If you received this email, the email configuration '
+                              b's=\r\neems to be correct.\r\n\r\n\r\n--=20\r\n'
+                              b'Nextcloud - a safe home for all your data=\r\n\r\n'
+                              b'This is an automatically sent email, please do not reply.'))
+            '')
+          ];
+        };
+    };
+
+    test-helpers.init = ''
+      stalwart.wait_for_unit("multi-user.target")
+      stalwart.wait_until_succeeds("nc -vzw 2 localhost 587")
+
+      nextcloud.succeed("nc -vzw 2 ${domain} 587")
+      nextcloud.succeed("curl -sS --fail-with-body -u ${config.adminuser}:${config.adminpass} -H 'OCS-APIRequest: true' -X PUT http://nextcloud/ocs/v2.php/cloud/users/${config.adminuser} -H 'Content-Type: application/json' --data-raw '{\"key\":\"email\",\"value\":\"bob@${domain}\"}'")
+      nextcloud.succeed("curl -sS --fail-with-body -u ${config.adminuser}:${config.adminpass} -H 'OCS-APIRequest: true' -X POST http://nextcloud/settings/admin/mailtest")
+
+      stalwart.succeed("test-imap-read")
+    '';
+  }
+)
-- 
2.50.1
```
