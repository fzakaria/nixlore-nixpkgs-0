From: "kfiz" <kfiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] dovecot: add missing dependency libxcrypt, set strictDeps to true, fix broken test
Date: Tue, 10 Mar 2026 00:03:20 +0000
Message-ID: <491890.c4027716637@nixpkgs.nixlore.dev>
In-Reply-To: <491890@nixpkgs.nixlore.dev>
References: <491890@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/491890#issuecomment-4027716637
X-GitHub-Login: kfiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Maybe this is a good opportunity to set `strictDeps = true;` as well?
> 
> Agreed. I have added a separate commit implementing this.
> 
> My native and cross-compiled builds still work.

@magicquark this breaks builds with `withMySQL` set to true and looking at the error log would also at least affect `withLDAP`:
```
       last 25 log lines:
       > checking security/pam_appl.h usability... yes
       > checking security/pam_appl.h presence... yes
       > checking for security/pam_appl.h... yes
       > checking pam/pam_appl.h usability... no
       > checking pam/pam_appl.h presence... no
       > checking for pam/pam_appl.h... no
       > checking for pam_setcred in -lpam... yes
       > checking for auth_userokay... no
       > checking for ldap_init in -lldap... yes
       > checking ldap.h usability... yes
       > checking ldap.h presence... yes
       > checking for ldap.h... yes
       > checking for ldap_initialize in -lldap... yes
       > checking for ldap_start_tls_s in -lldap... yes
       > checking for ber_free in -lldap... no
       > checking for ber_free in -llber... yes
       > checking sasl.h usability... no
       > checking sasl.h presence... no
       > checking for sasl.h... no
       > checking sasl/sasl.h usability... yes
       > checking sasl/sasl.h presence... yes
       > checking for sasl/sasl.h... yes
       > checking for mysql_config... NO
       > checking for mysql_init in -lmysqlclient... no
       > configure: error: Can't build with MySQL support: libmysqlclient not found
       For full logs, run 'nix log /nix/store/w9gqq79sicl43kkz5a832957alb85cnx-dovecot-2.3.21.1.drv'.
 ```
