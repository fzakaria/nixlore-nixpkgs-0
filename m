From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] nixos/discourse: update postfix config
Date: Thu, 29 Oct 2026 17:51:21 +0000
Message-ID: <580608.patch.2b389ba7284d@nixpkgs.nixlore.dev>
In-Reply-To: <580608@nixpkgs.nixlore.dev>
References: <580608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/580608/commits/2b389ba7284d11383a52570502031e66ee7806c6
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The compat level was limited to the Postfix 2.0, for which I cannot find a
good reason in the history of this package.

Then origin is gone and myorigin is the replacment, but that already
defaults to myhostname, so this is most likely redundant.

>  /etc/postfix/main.cf: unused parameter: origin=client.fake.domain

The default banner is "$myhostname ESMTP $mail_name", which is fine.
---
 nixos/modules/services/web-apps/discourse.nix | 3 ---
 nixos/tests/discourse.nix                     | 3 ---
 2 files changed, 6 deletions(-)

diff --git a/nixos/modules/services/web-apps/discourse.nix b/nixos/modules/services/web-apps/discourse.nix
index e1532fdfbef0..80fa2964b2af 100644
--- a/nixos/modules/services/web-apps/discourse.nix
+++ b/nixos/modules/services/web-apps/discourse.nix
@@ -1120,9 +1120,7 @@ in
       settings.main = {
         smtpd_recipient_restrictions = "check_policy_service unix:private/discourse-policy";
         append_dot_mydomain = lib.mkDefault false;
-        compatibility_level = "2";
         smtputf8_enable = false;
-        smtpd_banner = lib.mkDefault "ESMTP server";
         smtpd_tls_chain_files =
           lib.optionals (cfg.sslCertificate != null && cfg.sslCertificateKey != null)
             [
@@ -1131,7 +1129,6 @@ in
             ];
         myhostname = lib.mkDefault cfg.hostname;
         mydestination = lib.mkDefault "localhost";
-        myorigin = cfg.hostname;
         relay_domains = [ cfg.hostname ];
       };
       transport = ''
diff --git a/nixos/tests/discourse.nix b/nixos/tests/discourse.nix
index 149ef755c0fa..0869822d80a4 100644
--- a/nixos/tests/discourse.nix
+++ b/nixos/tests/discourse.nix
@@ -113,10 +113,7 @@ in
       services.postfix = {
         enable = true;
         settings.main = {
-          compatibility_level = "2";
-          mydestination = [ clientDomain ];
           myhostname = clientDomain;
-          origin = clientDomain;
           relay_domains = [ clientDomain ];
           smtpd_banner = "ESMTP server";
         };
