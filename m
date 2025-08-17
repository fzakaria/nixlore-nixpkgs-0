From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/tests/matrix-synapse: resolve deprecation warning
Date: Sun, 17 Aug 2025 01:00:41 +0000
Message-ID: <434352.patch.8d97843ae2c7@nixpkgs.nixlore.dev>
In-Reply-To: <434352@nixpkgs.nixlore.dev>
References: <434352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/434352/commits/8d97843ae2c7d7b318ff701259b916e21ca589fd
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/matrix/synapse.nix | 66 ++++++++++++++++------------------
 1 file changed, 31 insertions(+), 35 deletions(-)

diff --git a/nixos/tests/matrix/synapse.nix b/nixos/tests/matrix/synapse.nix
index 1f67f158fd56..7827705ffe21 100644
--- a/nixos/tests/matrix/synapse.nix
+++ b/nixos/tests/matrix/synapse.nix
@@ -67,7 +67,7 @@ in
         ...
       }:
       let
-        mailserverIP = nodes.mailserver.config.networking.primaryIPAddress;
+        mailserverIP = nodes.mailserver.networking.primaryIPAddress;
       in
       {
         services.matrix-synapse = {
@@ -169,44 +169,40 @@ in
       };
 
     # test mail delivery
-    mailserver =
-      args:
-      let
-      in
-      {
-        security.pki.certificateFiles = [
-          mailerCerts.ca.cert
-        ];
+    mailserver = args: {
+      security.pki.certificateFiles = [
+        mailerCerts.ca.cert
+      ];
 
-        networking.firewall.enable = false;
+      networking.firewall.enable = false;
 
-        services.postfix = {
-          enable = true;
-          enableSubmission = true;
-
-          # blackhole transport
-          transport = "example.com discard:silently";
-
-          settings.main = {
-            myhostname = "${mailerDomain}";
-            # open relay for subnet
-            mynetworks_style = "subnet";
-            debug_peer_level = "10";
-            smtpd_relay_restrictions = [
-              "permit_mynetworks"
-              "reject_unauth_destination"
-            ];
-
-            # disable obsolete protocols, something old versions of twisted are still using
-            smtpd_tls_protocols = "TLSv1.3, TLSv1.2, !TLSv1.1, !TLSv1, !SSLv2, !SSLv3";
-            smtpd_tls_mandatory_protocols = "TLSv1.3, TLSv1.2, !TLSv1.1, !TLSv1, !SSLv2, !SSLv3";
-            smtpd_tls_chain_files = [
-              "${mailerCerts.${mailerDomain}.key}"
-              "${mailerCerts.${mailerDomain}.cert}"
-            ];
-          };
+      services.postfix = {
+        enable = true;
+        enableSubmission = true;
+
+        # blackhole transport
+        transport = "example.com discard:silently";
+
+        settings.main = {
+          myhostname = "${mailerDomain}";
+          # open relay for subnet
+          mynetworks_style = "subnet";
+          debug_peer_level = "10";
+          smtpd_relay_restrictions = [
+            "permit_mynetworks"
+            "reject_unauth_destination"
+          ];
+
+          # disable obsolete protocols, something old versions of twisted are still using
+          smtpd_tls_protocols = "TLSv1.3, TLSv1.2, !TLSv1.1, !TLSv1, !SSLv2, !SSLv3";
+          smtpd_tls_mandatory_protocols = "TLSv1.3, TLSv1.2, !TLSv1.1, !TLSv1, !SSLv2, !SSLv3";
+          smtpd_tls_chain_files = [
+            "${mailerCerts.${mailerDomain}.key}"
+            "${mailerCerts.${mailerDomain}.cert}"
+          ];
         };
       };
+    };
 
     serversqlite = args: {
       services.matrix-synapse = {
