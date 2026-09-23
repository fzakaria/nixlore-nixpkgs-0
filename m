From: "talyz" <kim.lindberger@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/8] nixos/parsedmarc: Update for new dovecot module compatibility
Date: Wed, 23 Sep 2026 18:14:34 +0000
Message-ID: <566282.patch.d053a061dcd8@nixpkgs.nixlore.dev>
In-Reply-To: <566282@nixpkgs.nixlore.dev>
References: <566282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566282/commits/d053a061dcd82c5a5bbedc93a719b6428c0292ea
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix breakage caused by https://github.com/NixOS/nixpkgs/pull/500271
and update dovecot settings for version 2.4.
---
 .../services/monitoring/parsedmarc.nix        | 29 ++++++++++++++++++-
 nixos/tests/parsedmarc/default.nix            | 21 +++++++++-----
 2 files changed, 42 insertions(+), 8 deletions(-)

diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index 2479a7cb70b4..1a60ecb88ef8 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -408,6 +408,25 @@ in
       in
       map deprecationWarning (builtins.filter hasImapOpt movedOptions);
 
+    assertions = [
+      {
+        assertion =
+          cfg.provision.localMail.enable -> lib.versionAtLeast config.services.dovecot2.package.version "2.4";
+        message = ''
+          The `services.parsedmarc.provision.localMail.enable' option
+          relies on dovecot 2.4 or newer, but you're using ${config.services.dovecot2.package.version}.
+
+          If you haven't configured dovecot manually, setting
+
+            services.dovecot2.package = pkgs.dovecot;
+
+          should suffice. If you have, you should also check out
+          https://doc.dovecot.org/latest/installation/upgrade/2.3-to-2.4.html
+          for upgrade instructions.
+        '';
+      }
+    ];
+
     services.opensearch.enable = lib.mkDefault cfg.provision.opensearch;
 
     services.geoipupdate = lib.mkIf cfg.provision.geoIp {
@@ -424,7 +443,15 @@ in
 
     services.dovecot2 = lib.mkIf cfg.provision.localMail.enable {
       enable = true;
-      protocols = [ "imap" ];
+      enablePAM = true;
+      settings = {
+        dovecot_config_version = lib.mkDefault "2.4.3";
+        dovecot_storage_version = lib.mkDefault "2.4.3";
+        protocols.imap = true;
+        mail_driver = lib.mkDefault "maildir";
+        mail_path = lib.mkDefault "${config.services.postfix.settings.main.mail_spool_directory}/%{user}";
+        "local localhost".ssl = false;
+      };
     };
 
     services.postfix = lib.mkIf cfg.provision.localMail.enable {
diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
index 7b67dac0afba..bd2127e80227 100644
--- a/nixos/tests/parsedmarc/default.nix
+++ b/nixos/tests/parsedmarc/default.nix
@@ -98,7 +98,7 @@ in
       ''
         parsedmarc.start()
         parsedmarc.wait_for_unit("postfix.service")
-        parsedmarc.wait_for_unit("dovecot2.service")
+        parsedmarc.wait_for_unit("dovecot.service")
         parsedmarc.wait_for_unit("parsedmarc.service")
         parsedmarc.wait_until_succeeds(
             "curl -sS -f http://localhost:${osPort}"
@@ -174,18 +174,25 @@ in
 
             services.dovecot2 = {
               enable = true;
-              protocols = [ "imap" ];
-              sslCACert = "${certs.ca.cert}";
-              sslServerCert = "${certs.${mailDomain}.cert}";
-              sslServerKey = "${certs.${mailDomain}.key}";
+              enablePAM = true;
+              settings = {
+                dovecot_config_version = lib.mkDefault "2.4.3";
+                dovecot_storage_version = lib.mkDefault "2.4.3";
+                protocols.imap = true;
+                mail_driver = lib.mkDefault "maildir";
+                mail_path = lib.mkDefault "${nodes.mail.services.postfix.settings.main.mail_spool_directory}/%{user}";
+                ssl_server_ca_file = certs.ca.cert;
+                ssl_server_cert_file = certs.${mailDomain}.cert;
+                ssl_server_key_file = certs.${mailDomain}.key;
+              };
             };
 
             services.postfix = {
               enable = true;
-              origin = mailDomain;
               settings.main = {
                 myhostname = mailDomain;
                 mydestination = mailDomain;
+                myorigin = mailDomain;
               };
               enableSubmission = true;
               enableSubmissions = true;
@@ -208,7 +215,7 @@ in
         ''
           mail.start()
           mail.wait_for_unit("postfix.service")
-          mail.wait_for_unit("dovecot2.service")
+          mail.wait_for_unit("dovecot.service")
 
           parsedmarc.start()
           parsedmarc.wait_for_unit("parsedmarc.service")
