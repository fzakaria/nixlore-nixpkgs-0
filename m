From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sat, 13 Sep 2025 10:55:19 +0000
Message-ID: <442485.rc2346372278@nixpkgs.nixlore.dev>
In-Reply-To: <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2346372278
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
> @@ -0,0 +1,52 @@
> [...]
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    programs.openvpn3.enable = true; # eduVPN won't function without an OpenVPN client
> +    networking.firewall.checkReversePath = false; # otherwise Wiregaurd VPNs won't work (eduVPN has multiple types of VPNs)

nit: Remove the otherwise
Maybe consider rewording to: "Wireguard VPNs require this setting" ?
