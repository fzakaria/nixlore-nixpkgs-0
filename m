From: "Samuel Meenzen" <samuel@meenzen.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixosTests.zammad: test PGP integration
Date: Wed, 21 Oct 2026 09:55:28 +0000
Message-ID: <576760.patch.db7fbfb9a1e4@nixpkgs.nixlore.dev>
In-Reply-To: <576760@nixpkgs.nixlore.dev>
References: <576760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/576760/commits/db7fbfb9a1e4c2b53f932d67f0e35c3bb0ed4e20
X-GitHub-Login: meenzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Import a passphrase protected secret key in the context of the web
service, then sign, encrypt, decrypt and verify a mail in the context of
the background worker, where outgoing and incoming mails are processed.

Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/tests/zammad.nix | 68 ++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 68 insertions(+)

diff --git a/nixos/tests/zammad.nix b/nixos/tests/zammad.nix
index dcf17135663f..79f35e9aae0f 100644
--- a/nixos/tests/zammad.nix
+++ b/nixos/tests/zammad.nix
@@ -1,5 +1,41 @@
 { lib, pkgs, ... }:
 
+let
+  gpg = lib.getExe' pkgs.gnupg "gpg";
+  gpgconf = lib.getExe' pkgs.gnupg "gpgconf";
+
+  # reads an armored secret key from stdin, mirrors adding it in the admin interface
+  pgpImportKey = pkgs.writeText "pgp-import-key.rb" ''
+    UserInfo.current_user_id = 1
+    Setting.set('pgp_integration', true)
+    raise 'PGP integration is not active' if !SecureMailing::PGP.active?
+
+    PGPKey.create!(key: $stdin.read, passphrase: 'zammad')
+  '';
+
+  # sends a signed and encrypted mail to ourselves and processes it as an incoming mail
+  pgpRoundtrip = pkgs.writeText "pgp-roundtrip.rb" ''
+    raise 'PGP integration is not active' if !SecureMailing::PGP.active?
+
+    body = 'This is a secret message.'
+    mail = Channel::EmailBuild.build(
+      from:         'zammad@example.com',
+      to:           'zammad@example.com',
+      body:         body,
+      content_type: 'text/plain',
+      security:     { type: 'PGP', sign: { success: true }, encryption: { success: true } }
+    ).to_s
+    raise 'outgoing mail is not encrypted' if mail.exclude?('-----BEGIN PGP MESSAGE-----')
+    raise 'outgoing mail contains the plaintext' if mail.include?(body)
+
+    parsed = Channel::EmailParser.new.parse(mail)
+    SecureMailing.incoming(parsed)
+    security = parsed['x-zammad-article-preferences'][:security]
+    raise "decryption failed: #{security}" if !security[:encryption][:success]
+    raise "signature verification failed: #{security}" if !security[:sign][:success]
+    raise 'decrypted body does not match' if parsed[:body].exclude?(body)
+  '';
+in
 {
   name = "zammad";
 
@@ -18,6 +54,18 @@
   };
 
   testScript = ''
+    def rails_runner(unit, script, stdin=""):
+        """Run a rails runner script with the environment of the given zammad unit."""
+        env = machine.succeed(f"systemctl show --property=Environment --value {unit}").split()
+        workdir = machine.succeed(f"systemctl show --property=WorkingDirectory --value {unit}").strip()
+        machine.succeed(
+            f"{stdin} systemd-run --wait --pipe --collect"
+            " --property=User=zammad --property=Group=zammad --property=PrivateTmp=yes"
+            f" --property=WorkingDirectory={workdir}"
+            + "".join(f" --setenv='{e}'" for e in env)
+            + f" {workdir}/bin/rails runner {script}"
+        )
+
     start_all()
     machine.wait_for_unit("zammad-web.service")
     machine.wait_for_open_port(3000)
@@ -27,5 +75,25 @@
         machine.succeed(
             "curl -sSfL http://localhost:3000/ | grep '<title>Zammad Helpdesk</title>'"
         )
+
+    with subtest("PGP key can be imported"):
+        machine.succeed(
+            "mkdir -m 700 /root/gnupg",
+            "${gpg} --homedir /root/gnupg --batch --pinentry-mode loopback --passphrase zammad"
+            " --quick-gen-key 'Zammad <zammad@example.com>' default default never",
+        )
+        rails_runner(
+            "zammad-web",
+            "${pgpImportKey}",
+            stdin="${gpg} --homedir /root/gnupg --batch --pinentry-mode loopback --passphrase zammad"
+            " --armor --export-secret-keys |",
+        )
+        machine.succeed("GNUPGHOME=/root/gnupg ${gpgconf} --kill gpg-agent")
+
+    with subtest("worker can sign, encrypt, decrypt and verify PGP mails"):
+        rails_runner("zammad-worker", "${pgpRoundtrip}")
+        # temporary keyrings are cleaned up and no gpg-agent is left behind
+        machine.fail("pgrep -u zammad gpg-agent")
+        machine.fail("ls /var/lib/zammad/tmp | grep zammad-gnupg-keyring")
   '';
 }
