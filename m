From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.discourse: make imap polling quieter
Date: Tue, 19 May 2026 01:31:51 +0000
Message-ID: <521781.patch.3d96bf34f970@nixpkgs.nixlore.dev>
In-Reply-To: <521781@nixpkgs.nixlore.dev>
References: <521781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521781/commits/3d96bf34f9705950877a9d9e74e4c2814f9e56e2
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/discourse.nix | 90 +++++++++++++++++++++------------------
 1 file changed, 49 insertions(+), 41 deletions(-)

diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index 89a139e254f7..1dd40801dfaa 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -124,47 +124,55 @@ in
 
       environment.systemPackages =
         let
-          replyToEmail = pkgs.writeScriptBin "reply-to-email" ''
-            #!${pkgs.python3.interpreter}
-            import imaplib
-            import smtplib
-            import ssl
-            import email.header
-            from email import message_from_bytes
-            from email.message import EmailMessage
-
-            with imaplib.IMAP4('localhost') as imap:
-                imap.login('alice', 'foobar')
-                imap.select()
-                status, data = imap.search(None, 'ALL')
-                assert status == 'OK'
-
-                nums = data[0].split()
-                assert len(nums) == 1
-
-                status, msg_data = imap.fetch(nums[0], '(RFC822)')
-                assert status == 'OK'
-
-            msg = email.message_from_bytes(msg_data[0][1])
-            subject = str(email.header.make_header(email.header.decode_header(msg['Subject'])))
-            reply_to = email.header.decode_header(msg['Reply-To'])[0][0]
-            message_id = email.header.decode_header(msg['Message-ID'])[0][0]
-            date = email.header.decode_header(msg['Date'])[0][0]
-
-            ctx = ssl.create_default_context()
-            with smtplib.SMTP_SSL(host='${discourseDomain}', context=ctx) as smtp:
-                reply = EmailMessage()
-                reply['Subject'] = 'Re: ' + subject
-                reply['To'] = reply_to
-                reply['From'] = 'alice@${clientDomain}'
-                reply['In-Reply-To'] = message_id
-                reply['References'] = message_id
-                reply['Date'] = date
-                reply.set_content("Test reply.")
-
-                smtp.send_message(reply)
-                smtp.quit()
-          '';
+          replyToEmail =
+            pkgs.writeScriptBin "reply-to-email"
+              # python
+              ''
+                #!${pkgs.python3.interpreter}
+                import imaplib
+                import smtplib
+                import ssl
+                import email.header
+                import sys
+                from email import message_from_bytes
+                from email.message import EmailMessage
+
+                with imaplib.IMAP4('localhost') as imap:
+                    imap.login('alice', 'foobar')
+                    imap.select()
+                    status, data = imap.search(None, 'ALL')
+                    assert status == 'OK'
+
+                    nums = data[0].split()
+                    try:
+                      assert len(nums) == 1
+                    except AssertionError:
+                      print("No mail in IMAP mailbox yet...", file=sys.stderr)
+                      sys.exit(1)
+
+                    status, msg_data = imap.fetch(nums[0], '(RFC822)')
+                    assert status == 'OK'
+
+                msg = email.message_from_bytes(msg_data[0][1])
+                subject = str(email.header.make_header(email.header.decode_header(msg['Subject'])))
+                reply_to = email.header.decode_header(msg['Reply-To'])[0][0]
+                message_id = email.header.decode_header(msg['Message-ID'])[0][0]
+                date = email.header.decode_header(msg['Date'])[0][0]
+
+                ctx = ssl.create_default_context()
+                with smtplib.SMTP_SSL(host='${discourseDomain}', context=ctx) as smtp:
+                    reply = EmailMessage()
+                    reply['Subject'] = 'Re: ' + subject
+                    reply['To'] = reply_to
+                    reply['From'] = 'alice@${clientDomain}'
+                    reply['In-Reply-To'] = message_id
+                    reply['References'] = message_id
+                    reply['Date'] = date
+                    reply.set_content("Test reply.")
+
+                    smtp.send_message(reply)
+                    smtp.quit()
+              '';
         in
         [ replyToEmail ];
 
