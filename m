From: "Matt McHenry" <github@matt.mchenryfamily.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/tests/postfix: use writePython3Bin in tests
Date: Sun, 07 Sep 2025 19:34:19 +0000
Message-ID: <441019.patch.a771b27d218d@nixpkgs.nixlore.dev>
In-Reply-To: <441019@nixpkgs.nixlore.dev>
References: <441019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441019/commits/a771b27d218d4be3c1dcae2a7981d155a75c6d5f
X-GitHub-Login: jerith666
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

and fix resulting linting errors
---
 nixos/tests/postfix.nix | 30 +++++++++++++++---------------
 1 file changed, 15 insertions(+), 15 deletions(-)

diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
index 9a64c768417c..8bd4afe1ba8b 100644
--- a/nixos/tests/postfix.nix
+++ b/nixos/tests/postfix.nix
@@ -37,40 +37,40 @@ import ./make-test-python.nix {
 
       environment.systemPackages =
         let
-          sendTestMail = pkgs.writeScriptBin "send-testmail" ''
-            #!${pkgs.python3.interpreter}
+          sendTestMail = pkgs.writers.writePython3Bin "send-testmail" { } ''
             import smtplib
 
             with smtplib.SMTP('${domain}') as smtp:
-              smtp.sendmail('root@localhost', 'alice@localhost', 'Subject: Test\n\nTest data.')
-              smtp.quit()
+                smtp.sendmail('root@localhost', 'alice@localhost',
+                              'Subject: Test\n\nTest data.')
+                smtp.quit()
           '';
 
-          sendTestMailStarttls = pkgs.writeScriptBin "send-testmail-starttls" ''
-            #!${pkgs.python3.interpreter}
+          sendTestMailStarttls = pkgs.writers.writePython3Bin "send-testmail-starttls" { } ''
             import smtplib
             import ssl
 
             ctx = ssl.create_default_context()
 
             with smtplib.SMTP('${domain}') as smtp:
-              smtp.ehlo()
-              smtp.starttls(context=ctx)
-              smtp.ehlo()
-              smtp.sendmail('root@localhost', 'alice@localhost', 'Subject: Test STARTTLS\n\nTest data.')
-              smtp.quit()
+                smtp.ehlo()
+                smtp.starttls(context=ctx)
+                smtp.ehlo()
+                smtp.sendmail('root@localhost', 'alice@localhost',
+                              'Subject: Test STARTTLS\n\nTest data.')
+                smtp.quit()
           '';
 
-          sendTestMailSmtps = pkgs.writeScriptBin "send-testmail-smtps" ''
-            #!${pkgs.python3.interpreter}
+          sendTestMailSmtps = pkgs.writers.writePython3Bin "send-testmail-smtps" { } ''
             import smtplib
             import ssl
 
             ctx = ssl.create_default_context()
 
             with smtplib.SMTP_SSL(host='${domain}', context=ctx) as smtp:
-              smtp.sendmail('root@localhost', 'alice@localhost', 'Subject: Test SMTPS\n\nTest data.')
-              smtp.quit()
+                smtp.sendmail('root@localhost', 'alice@localhost',
+                              'Subject: Test SMTPS\n\nTest data.')
+                smtp.quit()
           '';
         in
         [
