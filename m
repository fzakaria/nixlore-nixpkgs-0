From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/parsedmarc: fixup for new dovecot module
Date: Thu, 16 Apr 2026 10:12:26 +0000
Message-ID: <510546.patch.224f892fc2d2@nixpkgs.nixlore.dev>
In-Reply-To: <510546@nixpkgs.nixlore.dev>
References: <510546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/510546/commits/224f892fc2d27c4c98c284753df74abc91eb3249
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../services/monitoring/parsedmarc.nix        | 35 +++++++++++++++++--
 nixos/tests/parsedmarc/default.nix            | 21 +++++++----
 2 files changed, 47 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/services/monitoring/parsedmarc.nix b/nixos/modules/services/monitoring/parsedmarc.nix
index 4e52894b6425..342d8f2b3e93 100644
--- a/nixos/modules/services/monitoring/parsedmarc.nix
+++ b/nixos/modules/services/monitoring/parsedmarc.nix
@@ -37,6 +37,7 @@ let
     typeOf
     hashString
     ;
+  inherit (lib) mkDefault;
 in
 {
   options.services.parsedmarc = {
@@ -422,7 +423,37 @@ in
 
     services.dovecot2 = lib.mkIf cfg.provision.localMail.enable {
       enable = true;
-      protocols = [ "imap" ];
+      enablePAM = mkDefault true;
+      settings =
+        let
+          toplevelConfig = config;
+        in
+        { config, ... }:
+        {
+          options = {
+            ssl_server_cert_file = lib.mkOption {
+              type = lib.types.nullOr lib.types.str;
+              default = null;
+            };
+
+            # If STARTTLS is enabled, parsedmarc really wants to use it. However,
+            # if we don't have any certs set, then Dovecot will advertise STARTTLS
+            # but kick the client out if it does try to use it. Therefore, default
+            # this to whether ssl_server_cert_file is set.
+            ssl = lib.mkOption {
+              type = lib.types.nullOr lib.types.bool;
+              default = config.ssl_server_cert_file != null;
+            };
+          };
+
+          config = {
+            dovecot_config_version = mkDefault "2.4.3";
+            dovecot_storage_version = mkDefault "2.4.3";
+            protocols.imap = true;
+            mail_driver = mkDefault "maildir";
+            mail_path = mkDefault "${toplevelConfig.services.postfix.settings.main.mail_spool_directory}/%{user}";
+          };
+        };
     };
 
     services.postfix = lib.mkIf cfg.provision.localMail.enable {
@@ -535,7 +566,7 @@ in
         wantedBy = [ "multi-user.target" ];
         after = [
           "postfix.service"
-          "dovecot2.service"
+          "dovecot.service"
           "elasticsearch.service"
         ];
         path = with pkgs; [
diff --git a/nixos/tests/parsedmarc/default.nix b/nixos/tests/parsedmarc/default.nix
index 6018e2eef172..7dfcc5ffc0e2 100644
--- a/nixos/tests/parsedmarc/default.nix
+++ b/nixos/tests/parsedmarc/default.nix
@@ -99,7 +99,7 @@ in
       ''
         parsedmarc.start()
         parsedmarc.wait_for_unit("postfix.service")
-        parsedmarc.wait_for_unit("dovecot2.service")
+        parsedmarc.wait_for_unit("dovecot.service")
         parsedmarc.wait_for_unit("parsedmarc.service")
         parsedmarc.wait_until_succeeds(
             "curl -sS -f http://localhost:${esPort}"
@@ -164,7 +164,7 @@ in
           };
 
         mail =
-          { nodes, ... }:
+          { config, nodes, ... }:
           {
             imports = [ ../common/user-account.nix ];
 
@@ -175,10 +175,17 @@ in
 
             services.dovecot2 = {
               enable = true;
-              protocols = [ "imap" ];
-              sslCACert = "${certs.ca.cert}";
-              sslServerCert = "${certs.${mailDomain}.cert}";
-              sslServerKey = "${certs.${mailDomain}.key}";
+              enablePAM = true;
+              settings = {
+                dovecot_config_version = "2.4.3";
+                dovecot_storage_version = config.services.dovecot2.package.version;
+                protocols.imap = true;
+                mail_driver = "maildir";
+                mail_path = "${config.services.postfix.settings.main.mail_spool_directory}/%{user}";
+                ssl_server_ca_file = "${certs.ca.cert}";
+                ssl_server_cert_file = "${certs.${mailDomain}.cert}";
+                ssl_server_key_file = "${certs.${mailDomain}.key}";
+              };
             };
 
             services.postfix = {
@@ -210,7 +217,7 @@ in
         ''
           mail.start()
           mail.wait_for_unit("postfix.service")
-          mail.wait_for_unit("dovecot2.service")
+          mail.wait_for_unit("dovecot.service")
 
           parsedmarc.start()
           parsedmarc.wait_for_unit("parsedmarc.service")
