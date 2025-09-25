From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/ipa: fix path to ldap.conf
Date: Thu, 25 Sep 2025 15:58:48 +0000
Message-ID: <446072.patch.932ef5e18d42@nixpkgs.nixlore.dev>
In-Reply-To: <446072@nixpkgs.nixlore.dev>
References: <446072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446072/commits/932ef5e18d42b47d46d235a1b35ae1133adea447
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't know when this changed, but the openldap client looks for
/etc/ldap.conf now, not /etc/openldap/ldap.conf.

(cherry picked from commit 579ef71b96532b080810158db64b7f75138c50b0)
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
