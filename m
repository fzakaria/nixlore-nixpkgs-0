From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/tayga: fix for Linux >= 7.3.3
Date: Sat, 07 Nov 2026 08:10:07 +0000
Message-ID: <584225.rc4500826294@nixpkgs.nixlore.dev>
In-Reply-To: <584225.rc4499333329@nixpkgs.nixlore.dev>
References: <584225@nixpkgs.nixlore.dev> <584225.rc4499333329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/584225#discussion_r4500826294
X-GitHub-Login: r-vdp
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

Yeah that makes sense, I'll give it a try!
