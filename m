From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] fail2ban: use systemd socket activation
Date: Fri, 21 Aug 2026 20:37:13 +0000
Message-ID: <554816.rc3833549595@nixpkgs.nixlore.dev>
In-Reply-To: <554816.rc3833173420@nixpkgs.nixlore.dev>
References: <554816@nixpkgs.nixlore.dev> <554816.rc3833173420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/554816#discussion_r3833549595
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/fail2ban.nix b/nixos/modules/services/security/fail2ban.nix
> @@ -417,6 +413,7 @@ in
>          ProtectControlGroups = true;
>        };
>      };
> +    systemd.sockets.fail2ban.wantedBy = [ "fail2ban.service" ];

I suspect it might be a case of #81138. Adding both is probably fine :)
