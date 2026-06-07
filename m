From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/dovecot: denote a `<` before file path is required for 2.3 in the eval warn of removed option `ssl{Server{Cert,Key},CACert}`
Date: Sun, 07 Jun 2026 13:59:27 +0000
Message-ID: <529144.patch.392fd15cd416@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144/commits/392fd15cd416e4b00411229a7ba477663ebead37
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://doc.dovecot.org/2.4.4/core/summaries/settings.html#ssl_server_cert_file
https://doc.dovecot.org/2.3/settings/core/#core_setting-ssl_cert
https://serverfault.com/questions/1135780/dovecot-cant-load-ssl-certificate-ssl-cert-setting-there-is-no-valid-pem-cer/1135787#1135787
https://dovecot.org/mailman3/archives/list/dovecot@dovecot.org/thread/KURSCMXZWIPHQM467CKNTCITQDP6GXBD/#ZSUC2G7OXRLEYR5IQNUS2OY5SORSBYAU
---
 nixos/modules/services/mail/dovecot.nix | 39 +++++++++++++++----------
 1 file changed, 24 insertions(+), 15 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index e3091305c5c4..b0b550619288 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -200,21 +200,30 @@ in
       ]
       ''Use `services.dovecot2.settings.protocols = "lmtp"` for Dovecot 2.3, `services.dovecot2.settings.protocols.lmtp` for Dovecot 2.4.''
     )
-    (mkRemovedOptionModule [
-      "services"
-      "dovecot2"
-      "sslServerCert"
-    ] "Use `settings.ssl_cert` for Dovecot 2.3, `settings.ssl_server_cert_file` for 2.4.")
-    (mkRemovedOptionModule [
-      "services"
-      "dovecot2"
-      "sslServerKey"
-    ] "Use `settings.ssl_key` for Dovecot 2.3, `settings.ssl_server_key_file` for 2.4.")
-    (mkRemovedOptionModule [
-      "services"
-      "dovecot2"
-      "sslCACert"
-    ] "Use `settings.ssl_ca` for Dovecot 2.3, `settings.ssl_server_ca_file` for 2.4.")
+    (mkRemovedOptionModule
+      [
+        "services"
+        "dovecot2"
+        "sslServerCert"
+      ]
+      ''Use `settings.ssl_cert = "</path"` for Dovecot 2.3, `settings.ssl_server_cert_file = "/path"` for 2.4.''
+    )
+    (mkRemovedOptionModule
+      [
+        "services"
+        "dovecot2"
+        "sslServerKey"
+      ]
+      ''Use `settings.ssl_key = "</path"` for Dovecot 2.3, `settings.ssl_server_key_file = "/path"` for 2.4.''
+    )
+    (mkRemovedOptionModule
+      [
+        "services"
+        "dovecot2"
+        "sslCACert"
+      ]
+      ''Use `settings.ssl_ca = "</path"` for Dovecot 2.3, `settings.ssl_server_ca_file = "/path"` for 2.4.''
+    )
     (mkRemovedOptionModule [
       "services"
       "dovecot2"
