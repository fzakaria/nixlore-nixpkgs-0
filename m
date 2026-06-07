From: "n0099" <git@n0099.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/dovecot: `ssl_ca` has been split to `ssl_server_ca_file` and `ssl_client_ca_file` in Dovecot 2.4
Date: Sun, 07 Jun 2026 13:59:28 +0000
Message-ID: <529144.patch.ebc55eb5645c@nixpkgs.nixlore.dev>
In-Reply-To: <529144@nixpkgs.nixlore.dev>
References: <529144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529144/commits/ebc55eb5645cd4a322baed8d57a412b66fdd11bf
X-GitHub-Login: n0099
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://doc.dovecot.org/2.4.4/installation/upgrade/2.3-to-2.4.html#default-settings
https://doc.dovecot.org/2.4.4/core/summaries/settings.html#ssl_server_ca_file
https://doc.dovecot.org/2.4.4/core/summaries/settings.html#ssl_client_ca_file
---
 nixos/modules/services/mail/dovecot.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index b0b550619288..0dde6975bb3f 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -222,7 +222,7 @@ in
         "dovecot2"
         "sslCACert"
       ]
-      ''Use `settings.ssl_ca = "</path"` for Dovecot 2.3, `settings.ssl_server_ca_file = "/path"` for 2.4.''
+      ''Use `settings.ssl_ca = "</path"` for Dovecot 2.3, `settings.ssl_server_ca_file = "/path"` for incoming connections in 2.4, `settings.ssl_client_ca_file = "/path"` for outgoing connections in 2.4.''
     )
     (mkRemovedOptionModule [
       "services"
