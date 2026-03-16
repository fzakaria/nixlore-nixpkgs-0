From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] nixos/dovecot: remove defaults for PAM and mail driver/path
Date: Mon, 16 Mar 2026 02:04:26 +0000
Message-ID: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
In-Reply-To: <500271@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271/commits/400aecc29b905b717b4a608bd37406451b74de99
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/dovecot.nix | 59 +++----------------------
 nixos/tests/dovecot.nix                 |  3 ++
 2 files changed, 8 insertions(+), 54 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index 9de696b3045b..a9dd9531fadf 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -520,23 +520,6 @@ in
 
               # 2.3-only options
 
-              mail_location = mkOption {
-                default = if isPre24 then "maildir:/var/spool/mail/%u" else null;
-                defaultText = literalExpression ''
-                  if isPre24
-                  then "maildir:/var/spool/mail/%u"
-                  else null
-                '';
-                description = ''
-                  This setting indicates the location for users’ mailboxes.
-
-                  This option is exclusive to Dovecot 2.3.
-
-                  See <https://doc.dovecot.org/2.3/settings/core/#core_setting-mail_location>.
-                '';
-                type = nullOr str;
-              };
-
               plugin = mkOption {
                 default = null;
                 description = "Plugin settings. This option is exclusive to Dovecot 2.3.";
@@ -595,40 +578,6 @@ in
 
               # 2.4-only options
 
-              mail_driver = mkOption {
-                default = if isPre24 then null else "maildir";
-                defaultText = literalExpression ''
-                  if isPre24
-                  then null
-                  else "maildir"
-                '';
-                description = ''
-                  One of the mailbox formats described at [Mailbox Formats](https://doc.dovecot.org/latest/core/config/mailbox_formats/overview.html#mailbox-formats).
-
-                  This option is exclusive to Dovecot 2.4.
-
-                  See <https://doc.dovecot.org/latest/core/config/mail_location.html#mail_driver>.
-                '';
-                type = nullOr str;
-              };
-
-              mail_path = mkOption {
-                default = if isPre24 then null else "/var/spool/mail/%{user}";
-                defaultText = literalExpression ''
-                  if isPre24
-                  then null
-                  else "/var/spool/mail/%{user}"
-                '';
-                description = ''
-                  Path to a directory where the mail is stored.
-
-                  This option is exclusive to Dovecot 2.4.
-
-                  See <https://doc.dovecot.org/latest/core/config/mail_location.html#mail_path>.
-                '';
-                type = nullOr str;
-              };
-
               sieve_script_bin_path = mkOption {
                 default = if isPre24 then null else "/tmp/dovecot-%{user|username|lower}";
                 defaultText = literalExpression ''
@@ -703,7 +652,11 @@ in
           submission = true;
           lmtp = true;
         };
+
         mail_driver = "maildir";
+        mail_home = "/var/vmail/%{user | domain}/%{user | username}";
+        mail_path = "~/mail";
+
         "namespace inbox" = {
           inbox = true;
           separator = "/";
@@ -808,9 +761,7 @@ in
         default = true;
       };
 
-    enablePAM = mkEnableOption "creating a own Dovecot PAM service and configure PAM user logins" // {
-      default = true;
-    };
+    enablePAM = mkEnableOption "creating a own Dovecot PAM service and configure PAM user logins";
 
     showPAMFailure = mkEnableOption "showing the PAM failure message on authentication error (useful for OTPW)";
 
diff --git a/nixos/tests/dovecot.nix b/nixos/tests/dovecot.nix
index e85512602f20..ddc8b6632acc 100644
--- a/nixos/tests/dovecot.nix
+++ b/nixos/tests/dovecot.nix
@@ -11,9 +11,12 @@
       services.postfix.enable = true;
       services.dovecot2 = {
         enable = true;
+        enablePAM = true;
         settings = {
           dovecot_config_version = dovecot.version;
           dovecot_storage_version = dovecot.version;
+          mail_driver = "maildir";
+          mail_path = "${config.services.postfix.settings.main.mail_spool_directory}/%{user}";
           protocols = [
             "imap"
             "pop3"
