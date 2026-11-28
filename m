From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/stalwart: update module for 0.16/1.0+
Date: Sat, 28 Nov 2026 15:24:12 +0000
Message-ID: <552103.rc4727651731@nixpkgs.nixlore.dev>
In-Reply-To: <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
References: <552103@nixpkgs.nixlore.dev> <552103.patch.8e63d639109e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/552103#discussion_r4727651731
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/stalwart/default.nix b/nixos/modules/services/mail/stalwart/default.nix
> @@ -0,0 +1,455 @@
> [...]
> +          inherit (cfg) group;
> +        };
> +      };
> +    };
> +
> +    systemd.tmpfiles.rules = [
> +      "d '${cfg.dataDir}' - '${cfg.user}' '${cfg.group}' - -"
> +    ];

If I remember that correctly it's better to use [`systemd.tmpfiles.settings`](https://search.nixos.org/options?channel=26.05&query=systemd.tmpfiles.settings&type=options#show=option%253Asystemd.tmpfiles.settings) instead of `systemd.tmpfiles.rules` because any rule which you remove here won't "get cleaned" up.
