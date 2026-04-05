From: "Jappie3" <Jappie3@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/dovecot: add settings option (RFC42), redux
Date: Sun, 05 Apr 2026 11:13:57 +0000
Message-ID: <500271.rc3036734725@nixpkgs.nixlore.dev>
In-Reply-To: <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
References: <500271@nixpkgs.nixlore.dev> <500271.patch.400aecc29b90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/500271#discussion_r3036734725
X-GitHub-Login: Jappie3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/dovecot.nix b/nixos/modules/services/mail/dovecot.nix
> @@ -69,236 +85,656 @@ let
> [...]
> +                  };
> +                });
> +              };
> +
> +              # 2.3-only options
> +
> +              mail_location = mkOption {
> +                default = if isPre24 then "maildir:/var/spool/mail/%u" else null;

for 2.3, this module previously used `maildir:~/mail:INBOX=/var/spool/mail/%u`

Changing that to `maildir:/var/spool/mail/%u` (leaving out `~/mail`) is a breaking change & user will need to manually move their mailbox one level up (if they stay on 2.3). Should we instead leave this on the old default for 2.3?

If people running 2.3 upgrade to 2.4, they'll have `mail_path = /var/spool/mail/%{user}` set by default - which I think would also be a breaking change (but this would only surface on a major version update of Dovecot, so not really an issue I think).
