From: "Izorkin" <izorkin@elven.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/tlsrpt: add organization name to sender address
Date: Fri, 24 Apr 2026 08:12:41 +0000
Message-ID: <513018.patch.00cd69e6e94d@nixpkgs.nixlore.dev>
In-Reply-To: <513018@nixpkgs.nixlore.dev>
References: <513018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513018/commits/00cd69e6e94d512233941240bd36982c8f672cff
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/mail/tlsrpt.nix              |  4 ++--
 pkgs/by-name/tl/tlsrpt-reporter/package.nix         |  2 ++
 .../tl/tlsrpt-reporter/update_from_header.patch     | 13 +++++++++++++
 3 files changed, 17 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/by-name/tl/tlsrpt-reporter/update_from_header.patch

diff --git a/nixos/modules/services/mail/tlsrpt.nix b/nixos/modules/services/mail/tlsrpt.nix
index 76ba800ee6c3..bf9dbbb1eba2 100644
--- a/nixos/modules/services/mail/tlsrpt.nix
+++ b/nixos/modules/services/mail/tlsrpt.nix
@@ -244,12 +244,12 @@ in
               type = with types; nullOr str;
               default =
                 if config.services.postfix.enable && config.services.postfix.setSendmail then
-                  "/run/wrappers/bin/sendmail -i -t -f ${cfg.reportd.settings.sender_address}"
+                  "/run/wrappers/bin/sendmail -i -t -r '${cfg.reportd.settings.sender_address}'"
                 else
                   null;
               defaultText = lib.literalExpression ''
                 if config.services.postfix.enable && config.services.postfix.setSendmail then
-                  "/run/wrappers/bin/sendmail -i -t -f $${cfg.reportd.settings.sender_address}"
+                  "/run/wrappers/bin/sendmail -i -t -r '$${cfg.reportd.settings.sender_address}'"
                 else
                   null
               '';
diff --git a/pkgs/by-name/tl/tlsrpt-reporter/package.nix b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
index ad67d0e61a70..4d28337b20ee 100644
--- a/pkgs/by-name/tl/tlsrpt-reporter/package.nix
+++ b/pkgs/by-name/tl/tlsrpt-reporter/package.nix
@@ -34,6 +34,8 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     })
     # https://github.com/sys4/tlsrpt-reporter/pull/48
     ./logging.patch
+    # Update 'From' header
+    ./update_from_header.patch
   ];
 
   nativeBuildInputs = [
diff --git a/pkgs/by-name/tl/tlsrpt-reporter/update_from_header.patch b/pkgs/by-name/tl/tlsrpt-reporter/update_from_header.patch
new file mode 100644
index 000000000000..971a3a7e0da3
--- /dev/null
+++ b/pkgs/by-name/tl/tlsrpt-reporter/update_from_header.patch
@@ -0,0 +1,13 @@
+diff --git a/tlsrpt_reporter/tlsrpt.py b/tlsrpt_reporter/tlsrpt.py
+index b438650..dbcfaf2 100644
+--- a/tlsrpt_reporter/tlsrpt.py
++++ b/tlsrpt_reporter/tlsrpt.py
+@@ -1226,7 +1226,7 @@ class TLSRPTReportd(VersionedSQLite):
+         # Call send script
+         msg = EmailReport()
+         msg['Subject'] = self.create_email_subject(dom, self.report_id(day, uniqid, dom))
+-        msg['From'] = self.cfg.sender_address
++        msg['From'] = f'"{self.cfg.organization_name}" <{self.cfg.sender_address}>'
+         msg['To'] = dest
+         msg.add_header("Message-ID", email.utils.make_msgid(domain=msg["From"].groups[0].addresses[0].domain))
+         msg.add_header("TLS-Report-Domain", dom)
