From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Sun, 05 Apr 2026 11:25:20 +0000
Message-ID: <500271.rc3036744777@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3036744777
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,656 @@ let
> [...]
> +
> +                  See <https://doc.dovecot.org/latest/core/config/mail_location.html#mail_driver>.
> +                '';
> +                type = nullOr str;
> +              };
> +
> +              mail_path = mkOption {
> +                default = if isPre24 then null else "/var/spool/mail/%{user}";

as far as I can tell, upstream recommends something like the following:

```
mail_driver = maildir
mail_home = /var/vmail/%{user | domain}/%{user | username}
mail_path = ~/mail
```

https://doc.dovecot.org/2.4.0/core/summaries/settings.html#mail_home
https://doc.dovecot.org/2.4.3/core/config/auth/users/virtual.html#ways-to-setup-home-directory

`/var/spool` & `/var/vmail` aside, should we opt for `mail_path = ~/mail` & `mail_home = /var/spool/mail/%{user}` as well?

(mainly bringing this up because changing this default in the future would be really annoying)
