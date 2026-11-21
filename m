From: "savyajha" <savyajha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] odhcpd: init at 0-unstable-2026-11-08
Date: Sat, 21 Nov 2026 05:55:11 +0000
Message-ID: <586551.rc4650968715@nixpkgs.nixlore.dev>
In-Reply-To: <586551.rc4648205270@nixpkgs.nixlore.dev>
References: <586551@nixpkgs.nixlore.dev> <586551.rc4648205270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/586551#discussion_r4650968715
X-GitHub-Login: savyajha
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

The latest branch doesn't really have a per-interface ignore option. However, you're right that we should only act on interfaces which `odhcpd` serves. In the current `odhcpd` master, every interface starts out ignored and a section only becomes active if `ra`, `dhcpv4`, `dhcpv6` or `ndp` is set to something other than disabled. I've edited the module to build the interface list from interfaces which pass this test.
