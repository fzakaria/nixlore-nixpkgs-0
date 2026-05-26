From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: allow extra table content with nftables
Date: Tue, 26 May 2026 10:40:09 +0000
Message-ID: <524405.rc3303183084@nixpkgs.nixlore.dev>
In-Reply-To: <524405.patch.53c827a7812b@nixpkgs.nixlore.dev>
References: <524405@nixpkgs.nixlore.dev> <524405.patch.53c827a7812b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524405#discussion_r3303183084
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/firewall-nftables.nix b/nixos/modules/services/networking/firewall-nftables.nix
> @@ -56,6 +56,20 @@ in
> [...]
> +        type = lib.types.lines;
> +        default = "";
> +        example = ''
> +          define link_wan = { ppp0 }
> +          define net_home = { 192.168.100.0/24 }
> +        '';
> +        description = ''
> +          Additional definitions prepended to the inet table.

"The inet table" is a bit vague, maybe we should call it by its name, nixos-fw ?
