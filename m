From: "Jappie3" <jappie3+git@jappie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tests/: fix various tests after #500271's dovecot changes
Date: Mon, 13 Apr 2026 09:48:59 +0000
Message-ID: <509499.patch.3229f309e40c@nixpkgs.nixlore.dev>
In-Reply-To: <509499@nixpkgs.nixlore.dev>
References: <509499@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/509499/commits/3229f309e40cfef9f6f10f12afe739d58c59ff45
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/alps.nix               | 13 +++++++++----
 nixos/tests/discourse.nix          |  7 ++++++-
 nixos/tests/gitlab/gitlab.nix      |  7 ++++++-
 nixos/tests/opensmtpd-rspamd.nix   | 10 +++++++---
 nixos/tests/opensmtpd.nix          | 10 +++++++---
 nixos/tests/parsedmarc/default.nix | 13 +++++++++----
 nixos/tests/rss2email.nix          | 10 +++++++---
 7 files changed, 51 insertions(+), 19 deletions(-)

diff --git a/nixos/tests/alps.nix b/nixos/tests/alps.nix
index 55adcb9f3a19..b5772bee514d 100644
--- a/nixos/tests/alps.nix
+++ b/nixos/tests/alps.nix
@@ -38,10 +38,15 @@ in
       };
       services.dovecot2 = {
         enable = true;
-        enableImap = true;
-        sslCACert = "${certs.ca.cert}";
-        sslServerCert = "${certs.${domain}.cert}";
-        sslServerKey = "${certs.${domain}.key}";
+        enablePAM = true;
+        settings = {
+          dovecot_config_version = "2.4.3";
+          dovecot_storage_version = "2.4.3";
+          protocols = [ "imap" ];
+          ssl_server_ca_file = "${certs.ca.cert}";
+          ssl_server_cert_file = "${certs.${domain}.cert}";
+          ssl_server_key_file = "${certs.${domain}.key}";
+        };
       };
     };
 
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index 33b02a3ffe2a..9eafc48f4c1a 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -100,7 +100,12 @@ in
 
       services.dovecot2 = {
         enable = true;
-        protocols = [ "imap" ];
+        enablePAM = true;
+        settings = {
+          dovecot_config_version = "2.4.3";
+          dovecot_storage_version = "2.4.3";
+          protocols = [ "imap" ];
+        };
       };
 
       services.postfix = {
diff --git a/nixos/tests/gitlab/gitlab.nix b/nixos/tests/gitlab/gitlab.nix
index 762d0a572854..7f84d406fbb8 100644
--- a/nixos/tests/gitlab/gitlab.nix
+++ b/nixos/tests/gitlab/gitlab.nix
@@ -75,7 +75,12 @@ in
 
         services.dovecot2 = {
           enable = true;
-          enableImap = true;
+          enablePAM = true;
+          settings = {
+            dovecot_config_version = "2.4.3";
+            dovecot_storage_version = "2.4.3";
+            protocols.imap = true;
+          };
         };
 
         systemd.services.gitlab-backup.environment.BACKUP = "dump";
diff --git a/nixos/tests/opensmtpd-rspamd.nix b/nixos/tests/opensmtpd-rspamd.nix
index 20f530f99b94..2d8f7321abba 100644
--- a/nixos/tests/opensmtpd-rspamd.nix
+++ b/nixos/tests/opensmtpd-rspamd.nix
@@ -35,9 +35,13 @@ import ./make-test-python.nix {
         };
         services.dovecot2 = {
           enable = true;
-          enableImap = true;
-          mailLocation = "maildir:~/mail";
-          protocols = [ "imap" ];
+          enablePAM = true;
+          settings = {
+            dovecot_config_version = "2.4.3";
+            dovecot_storage_version = "2.4.3";
+            mail_path = "~/mail";
+            protocols = [ "imap" ];
+          };
         };
       };
 
diff --git a/nixos/tests/opensmtpd.nix b/nixos/tests/opensmtpd.nix
index f613c7241134..c98390758b10 100644
--- a/nixos/tests/opensmtpd.nix
+++ b/nixos/tests/opensmtpd.nix
@@ -77,9 +77,13 @@ import ./make-test-python.nix {
         };
         services.dovecot2 = {
           enable = true;
-          enableImap = true;
-          mailLocation = "maildir:~/mail";
-          protocols = [ "imap" ];
+          enablePAM = true;
+          settings = {
+            dovecot_config_version = "2.4.3";
+            dovecot_storage_version = "2.4.3";
+            mail_path = "~/mail";
+            protocols = [ "imap" ];
+          };
         };
       };
 
diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
index 6018e2eef172..0f1514845a48 100644
--- a/nixos/tests/parsedmarc/default.nix
+++ b/nixos/tests/parsedmarc/default.nix
@@ -175,10 +175,15 @@ in
 
             services.dovecot2 = {
               enable = true;
-              protocols = [ "imap" ];
-              sslCACert = "${certs.ca.cert}";
-              sslServerCert = "${certs.${mailDomain}.cert}";
-              sslServerKey = "${certs.${mailDomain}.key}";
+              enablePAM = true;
+              settings = {
+                dovecot_config_version = "2.4.3";
+                dovecot_storage_version = "2.4.3";
+                protocols = [ "imap" ];
+                ssl_server_ca_file = "${certs.ca.cert}";
+                ssl_server_cert_file = "${certs.${mailDomain}.cert}";
+                ssl_server_key_file = "${certs.${mailDomain}.key}";
+              };
             };
 
             services.postfix = {
diff --git a/nixos/tests/rss2email.nix b/nixos/tests/rss2email.nix
index 490d08943734..0c5f685ca822 100644
--- a/nixos/tests/rss2email.nix
+++ b/nixos/tests/rss2email.nix
@@ -33,9 +33,13 @@ import ./make-test-python.nix {
         };
         services.dovecot2 = {
           enable = true;
-          enableImap = true;
-          mailLocation = "maildir:~/mail";
-          protocols = [ "imap" ];
+          enablePAM = true;
+          settings = {
+            dovecot_config_version = "2.4.3";
+            dovecot_storage_version = "2.4.3";
+            mail_path = "~/mail";
+            protocols = [ "imap" ];
+          };
         };
         environment.systemPackages =
           let
