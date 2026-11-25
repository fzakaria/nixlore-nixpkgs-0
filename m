From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tayga: introduce RFC42 settings option
Date: Wed, 25 Nov 2026 13:48:22 +0000
Message-ID: <591242.rc4695833454@nixpkgs.nixlore.dev>
In-Reply-To: <591242.rc4691686989@nixpkgs.nixlore.dev>
References: <591242@nixpkgs.nixlore.dev> <591242.rc4691686989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591242#discussion_r4695833454
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/tayga.nix b/nixos/modules/services/networking/tayga.nix
> @@ -12,24 +12,26 @@ let
> [...]
> -    ${optionalString (cfg.ipv6.address != null) "ipv6-addr ${cfg.ipv6.address}"}
> -
> -    prefix ${strAddr cfg.ipv6.pool}
> -    dynamic-pool ${strAddr cfg.ipv4.pool}
> -    data-dir ${cfg.dataDir}
> -
> -    ${concatStringsSep "\n" (mapAttrsToList (ipv4: ipv6: "map " + ipv4 + " " + ipv6) cfg.mappings)}
> +  renderValue =

Done, thanks!
