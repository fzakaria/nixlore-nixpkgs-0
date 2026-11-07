From: "Skyb0rg007" <Skyb0rg007@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 01:22:19 +0000
Message-ID: <584225.rc4499333329@nixpkgs.nixlore.dev>
In-Reply-To: <584225.patch.0576064362c2@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev> <584225.patch.0576064362c2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#discussion_r4499333329
X-GitHub-Login: Skyb0rg007
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -164,10 +164,16 @@ in
> [...]
> +    };
> +    users.groups.tayga = { };
> +
>      networking.interfaces."${cfg.tunDevice}" = {
>        virtual = true;
>        virtualType = "tun";
> -      virtualOwner = null;
> +      virtualOwner = config.users.users.tayga.name;

I think it could make sense to add a [`virtualGroup`](https://www.freedesktop.org/software/systemd/man/latest/systemd.netdev.html#Group=1) option, and use that. That way you could use `SupplementaryGroups=` and keep the service's user completely dynamic.
