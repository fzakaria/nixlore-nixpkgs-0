From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Fri, 20 Nov 2026 22:01:12 +0000
Message-ID: <586551.rc4648205270@nixpkgs.nixlore.dev>
In-Reply-To: <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.patch.71926f50fd5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4648205270
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/odhcpd.nix b/nixos/modules/services/networking/odhcpd.nix
> @@ -0,0 +1,174 @@
> [...]
> +
> +  configDir = pkgs.linkFarm "odhcpd-config" { dhcp = uciFormat.generate "odhcpd-dhcp" cfg.settings; };
> +
> +  interfaces = lib.unique (
> +    lib.mapAttrsToList (_: section: section.ifname or section.networkid) (
> +      lib.filterAttrs (_: section: section ? ifname || section ? networkid) (cfg.settings.dhcp or { })
> +    )
> +  );

I think we should filter out any interfaces with `ignore = true` here?
