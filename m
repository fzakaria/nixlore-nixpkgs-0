From: "Katalin Rebhan" <me@dblsaiko.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/dovecot: rename dhparams to restore service dependency
Date: Mon, 16 Mar 2026 01:31:00 +0000
Message-ID: <500265.patch.41f95374f90c@nixpkgs.nixlore.dev>
In-Reply-To: <500265@nixpkgs.nixlore.dev>
References: <500265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500265/commits/41f95374f90c8ab79b26d5f340a48c8c21a279d0
X-GitHub-Login: dblsaiko
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

security.dhparams sets up a dependency between the service that
generates the DH parameters file and the consuming service. However,
in order to do this correctly, it assumes that the dependent service
is named the same as the entry under security.dhparams.params.
Since dovecot2.service was renamed to dovecot.service in 6403717045e1
and the alias removed in e323a8264448, this is no longer the case,
and dovecot.service will try to start before the DH params generation
is done. This change restores this dependency by also renaming the
DH params.
---
 nixos/modules/services/mail/dovecot.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
index af91440c6a3f..9ce60c87c6b1 100644
--- a/nixos/modules/services/mail/dovecot.nix
+++ b/nixos/modules/services/mail/dovecot.nix
@@ -134,7 +134,7 @@ let
           ssl_cert = <${cfg.sslServerCert}
           ssl_key = <${cfg.sslServerKey}
           ${optionalString (cfg.sslCACert != null) ("ssl_ca = <" + cfg.sslCACert)}
-          ${optionalString cfg.enableDHE "ssl_dh = <${config.security.dhparams.params.dovecot2.path}"}
+          ${optionalString cfg.enableDHE "ssl_dh = <${config.security.dhparams.params.dovecot.path}"}
           disable_plaintext_auth = yes
         ''
     )
@@ -626,7 +626,7 @@ in
 
     security.dhparams = mkIf (cfg.sslServerCert != null && cfg.enableDHE) {
       enable = true;
-      params.dovecot2 = { };
+      params.dovecot = { };
     };
 
     services.dovecot2 = {
