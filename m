From: "Johannes Spangenberg" <johannes.spangenberg@hotmail.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/acme: retain certificate after upgrade from NixOS 25.05
Date: Thu, 13 Aug 2026 22:38:44 +0000
Message-ID: <552460.patch.3dca03a8cbcb@nixpkgs.nixlore.dev>
In-Reply-To: <552460@nixpkgs.nixlore.dev>
References: <552460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552460/commits/3dca03a8cbcbd9cad760d7727ee6875a9a0bcae8
X-GitHub-Login: JojOatXGME
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (Claude Opus 5) <noreply@anthropic.com>
---
 nixos/modules/security/acme/default.nix | 13 +++++++++++++
 nixos/tests/acme/webserver.nix          | 21 ++++++++++++++++++---
 2 files changed, 31 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/security/acme/default.nix b/nixos/modules/security/acme/default.nix
index 1a1b0f274cf3..124c81ee6f7b 100644
--- a/nixos/modules/security/acme/default.nix
+++ b/nixos/modules/security/acme/default.nix
@@ -153,6 +153,19 @@ let
     ''
     + (lib.concatStringsSep "\n" (
       lib.mapAttrsToList (cert: data: ''
+        # Compat with NixOS < 25.11, which tracked "a real certificate exists"
+        # with ConditionPathExists on the self-signing unit rather than with an
+        # acme-success marker. Without this, upgrading replaces a perfectly good
+        # CA-issued certificate with a self-signed one until the next successful
+        # order. A certificate that does not verify against our own self-signing
+        # CA came from a real CA, so record that success up front.
+        if [ -e ${lib.escapeShellArg cert}/fullchain.pem ] \
+          && [ ! -e ${lib.escapeShellArg cert}/acme-success ] \
+          && ! ${lib.getExe' pkgs.openssl "openssl"} verify -CAfile .minica/cert.pem \
+               ${lib.escapeShellArg cert}/fullchain.pem >/dev/null 2>&1; then
+          touch ${lib.escapeShellArg cert}/acme-success
+        fi
+
         for fixpath in ${lib.escapeShellArg cert} .lego/${lib.escapeShellArg cert}; do
           if [ -d "$fixpath" ]; then
             chmod -R u=rwX,g=rX,o= "$fixpath"
diff --git a/nixos/tests/acme/webserver.nix b/nixos/tests/acme/webserver.nix
index 9454a56e0fd9..4ade29a08d6d 100644
--- a/nixos/tests/acme/webserver.nix
+++ b/nixos/tests/acme/webserver.nix
@@ -173,6 +173,21 @@
         check_issuer(webserver, fqdn, "pebble")
         check_connection(webserver, fqdn)
 
+      with subtest("Retain certificate from a layout that predates the acme-success marker"):
+          # Such a system must not have its CA-issued certificate discarded and
+          # replaced by a self-signed one on the first rebuild.
+          webserver.succeed(f"rm /var/lib/acme/{fqdn}/acme-success")
+          webserver.succeed("systemctl restart acme-setup.service")
+          webserver.succeed(f"test -e /var/lib/acme/{fqdn}/acme-success")
+          mtime_before = webserver.succeed(f"stat -c %Y /var/lib/acme/{fqdn}/fullchain.pem")
+          webserver.succeed(f"systemctl restart acme-{fqdn}.service")
+          mtime_after = webserver.succeed(f"stat -c %Y /var/lib/acme/{fqdn}/fullchain.pem")
+          t.assertEqual(
+              mtime_before, mtime_after, "a CA-issued certificate was rewritten"
+          )
+          check_issuer(webserver, fqdn, "pebble")
+          check_keypair(webserver, fqdn)
+
       with subtest("security.acme changes reflect on web server part 1"):
           check_connection(webserver, f"certchange.{domain}", fail=True)
           switch_to(webserver, "certchange")
@@ -244,10 +259,10 @@
 
       # Kept last: shutting the CA down leaves acme-order-renew failed, which
       # would make the is-system-running checks in switch_to report degraded.
-      with subtest("Upgrading from a layout that predates the acme-success marker"):
+      with subtest("Self-signing on top of an already installed certificate without acme-success marker"):
           # Once a real certificate is installed, cert.pem has been symlinked to fullchain.pem.
-          # Regenerating the self-signed certificate over that layout must result in working certificate.
-          acme.shutdown()  # Prevent the ordering service from overwriting the output .
+          # Regenerating the self-signed certificate over that layout must result in a working certificate.
+          acme.shutdown()  # Prevent the ordering service from overwriting the output.
           webserver.succeed(f"test -L /var/lib/acme/{fqdn}/cert.pem")
           webserver.succeed(f"rm /var/lib/acme/{fqdn}/acme-success")
           webserver.succeed(f"systemctl restart acme-{fqdn}.service")
