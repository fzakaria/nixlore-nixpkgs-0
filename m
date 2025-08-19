From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: fix path to ldap.conf
Date: Tue, 19 Aug 2025 17:28:56 +0000
Message-ID: <435054.patch.579ef71b9653@nixpkgs.nixlore.dev>
In-Reply-To: <435054@nixpkgs.nixlore.dev>
References: <435054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435054/commits/579ef71b96532b080810158db64b7f75138c50b0
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know when this changed, but the openldap client looks for
/etc/ldap.conf now, not /etc/openldap/ldap.conf.
---
 nixos/modules/security/ipa.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/security/ipa.nix b/nixos/modules/security/ipa.nix
index 8de656367a0b..6ac406d12971 100644
--- a/nixos/modules/security/ipa.nix
+++ b/nixos/modules/security/ipa.nix
@@ -190,7 +190,7 @@ in
           }
       '';
 
-      "openldap/ldap.conf".source = ldapConf;
+      "ldap.conf".source = ldapConf;
     };
 
     environment.etc."chromium/policies/managed/freeipa.json" = mkIf cfg.chromiumSupport {
