From: "Johannes Spangenberg" <johannes.spangenberg@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos/acme: fix migration path from NixOS 25.05
Date: Thu, 13 Aug 2026 22:38:43 +0000
Message-ID: <552460.patch.08da46af4d86@nixpkgs.nixlore.dev>
In-Reply-To: <552460@nixpkgs.nixlore.dev>
References: <552460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552460/commits/08da46af4d8616be1dd267022449d0ffaf3bcf31
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When upgrading from NixOS 25.05, the Apache HTTP Server (httpd) failed
to start with the following log message:

> [ssl:emerg] [...] AH02565: Certificate and private key ***:443:0 from /var/lib/acme/default/fullchain.pem and /var/lib/acme/default/key.pem do not match

This is caused by a silent overwrite of `cert.pem` discarding its
content. Since `cert.pem` is a symlink to `fullchain.pem` for the "real"
certificate obtained via ACME, the following line truncates the content
of `cert.pem` before reading it:

  cat out/cert.pem ca/cert.pem > out/fullchain.pem

Note that the previous `cp -vp cert.pem ../out/cert.pem` follows the
symlink instead of replacing it.

As a result, `cert.pem` and `fullchain.pem` only contain the issuer
certificate (`chain.pem`), but not the actual certificate for our key.
The line in question is executed because NixOS 25.05 is not creating the
`acme-success` marker.

Assisted-by: Claude Code (Claude Opus 5) <noreply@anthropic.com>
---
 nixos/modules/security/acme/default.nix | 22 ++++++++++++++--------
 nixos/tests/acme/python-utils.py        | 10 ++++++++++
 nixos/tests/acme/webserver.nix          | 17 ++++++++++++++++-
 3 files changed, 40 insertions(+), 9 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 7bce714b2a0b..1a1b0f274cf3 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -420,14 +420,20 @@ let
             }
           }
 
-          # Create files to match directory layout for real certificates
-          (
-            cd '${keyName}'
-            cp -vp cert.pem ../out/cert.pem
-            cp -vp key.pem ../out/key.pem
-          )
-          cat out/cert.pem ca/cert.pem > out/fullchain.pem
-          cp ca/cert.pem out/chain.pem
+          # Create files to match directory layout for real certificates.
+          #
+          # orderRenewService installs cert.pem as a symlink to fullchain.pem,
+          # so these outputs may already alias one another. Both cp(1) and >
+          # follow a symlinked destination and write through it, which would
+          # make `cat out/cert.pem ... > out/fullchain.pem` truncate its own
+          # input and leave fullchain.pem holding nothing but the CA
+          # certificate. Unlink first, then write each output exactly once.
+          rm -f out/cert.pem out/key.pem out/chain.pem out/fullchain.pem out/full.pem
+
+          cp -vp '${keyName}/cert.pem' out/cert.pem
+          cp -vp '${keyName}/key.pem' out/key.pem
+          cp -vp ca/cert.pem out/chain.pem
+          cat out/cert.pem out/chain.pem > out/fullchain.pem
           cat out/key.pem out/fullchain.pem > out/full.pem
 
           # Fix up the output files to adhere to the group and
diff --git a/nixos/tests/acme/python-utils.py b/nixos/tests/acme/python-utils.py
index 304e4f2e3a68..7267ef6ca6c3 100644
--- a/nixos/tests/acme/python-utils.py
+++ b/nixos/tests/acme/python-utils.py
@@ -131,6 +131,16 @@ def check_fullchain(node, cert_name):
 
     assert False
 
+# Ensures the installed certificate and private key are the same keypair.
+# Webservers may reject a mismatched pair at startup.
+def check_keypair(node, cert_name):
+    certdir = f"/var/lib/acme/{cert_name}"
+    from_cert = node.succeed(f"openssl x509 -noout -pubkey -in {certdir}/fullchain.pem")
+    from_key = node.succeed(f"openssl pkey -pubout -in {certdir}/key.pem")
+    assert (
+        from_cert == from_key
+    ), f"{certdir}/fullchain.pem does not match {certdir}/key.pem"
+
 # Checks the permissions in the cert directories are as expected
 def check_permissions(node, cert_name, group):
     stat = "stat -L -c '%a %U %G' "
diff --git a/nixos/tests/acme/webserver.nix b/nixos/tests/acme/webserver.nix
index 17fe915245d1..9454a56e0fd9 100644
--- a/nixos/tests/acme/webserver.nix
+++ b/nixos/tests/acme/webserver.nix
@@ -239,5 +239,20 @@
               webserver.wait_for_unit("renew-triggered.target")
               output = webserver.succeed("journalctl --cursor-file=/tmp/cursor")
               t.assertNotIn("Stopping Nginx Web Server...", output)
-        '';
+        ''
+    + ''
+
+      # Kept last: shutting the CA down leaves acme-order-renew failed, which
+      # would make the is-system-running checks in switch_to report degraded.
+      with subtest("Upgrading from a layout that predates the acme-success marker"):
+          # Once a real certificate is installed, cert.pem has been symlinked to fullchain.pem.
+          # Regenerating the self-signed certificate over that layout must result in working certificate.
+          acme.shutdown()  # Prevent the ordering service from overwriting the output .
+          webserver.succeed(f"test -L /var/lib/acme/{fqdn}/cert.pem")
+          webserver.succeed(f"rm /var/lib/acme/{fqdn}/acme-success")
+          webserver.succeed(f"systemctl restart acme-{fqdn}.service")
+          check_fullchain(webserver, fqdn)
+          check_keypair(webserver, fqdn)
+          check_issuer(webserver, fqdn, "minica")
+    '';
 }
