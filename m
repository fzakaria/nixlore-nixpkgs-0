From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/firewall: allow extra table content with nftables
Date: Tue, 26 May 2026 10:41:32 +0000
Message-ID: <524405.rc3303191535@nixpkgs.nixlore.dev>
In-Reply-To: <524405.rc3303183084@nixpkgs.nixlore.dev>
References: <524405@nixpkgs.nixlore.dev> <524405.rc3303183084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/524405#discussion_r3303191535
X-GitHub-Login: mweinelt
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

I think mentioning that it is an inet table is important to manage expectations for IP based definitions. I can add `nixos-fw`, though that probably means less to endusers than inet does.
