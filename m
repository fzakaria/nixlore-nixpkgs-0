From: "cinereal" <cinereal@riseup.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/tests/postfix: compile a map whose source root does not own
Date: Sun, 22 Nov 2026 09:34:47 +0000
Message-ID: <591665.patch.bbbcce04350a@nixpkgs.nixlore.dev>
In-Reply-To: <591665@nixpkgs.nixlore.dev>
References: <591665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591665/commits/bbbcce04350a379806eec33a6160f5bf001ed926
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The setup links each `mapFiles` source into `/var/lib/postfix/conf` and then runs `postmap`. The test gives a map source that `nobody` owns, as the store is on a guest that shares the store of its host without an idmap shift, and queries the compiled map.

Assisted-by: Claude:claude-fable-5-2
---
 nixos/tests/postfix.nix | 12 ++++++++++++
 1 file changed, 12 insertions(+)

diff --git a/nixos/tests/postfix.nix b/nixos/tests/postfix.nix
index 4a20a99b28f6..246a916d789a 100644
--- a/nixos/tests/postfix.nix
+++ b/nixos/tests/postfix.nix
@@ -13,6 +13,7 @@ import ./make-test-python.nix {
         enable = true;
         enableSubmission = true;
         enableSubmissions = true;
+        mapFiles.not-root-owned = "/etc/postfix-not-root-owned";
         settings.main = {
           smtp_tls_CAfile = "${certs.ca.cert}";
           smtpd_tls_chain_files = [
@@ -41,6 +42,16 @@ import ./make-test-python.nix {
       };
       services.saslauthd.enable = true;
 
+      # for checking how postmap handles a source not owned by root, which
+      # occurs say when run from a guest that gets the nix store shared from a
+      # host without idmap shift.
+      environment.etc.postfix-not-root-owned = {
+        text = "probe@localhost OK\n";
+        user = "nobody";
+        group = "nogroup";
+        mode = "0644";
+      };
+
       security.pki.certificateFiles = [
         certs.ca.cert
       ];
@@ -140,6 +151,7 @@ import ./make-test-python.nix {
 
   testScript = ''
     machine.wait_for_unit("postfix.service")
+    machine.succeed("postmap -q probe@localhost /var/lib/postfix/conf/not-root-owned | grep -x OK")
     machine.succeed("send-testmail")
     machine.succeed("send-testmail-starttls")
     machine.succeed("send-testmail-smtps")
