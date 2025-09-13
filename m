From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sat, 13 Sep 2025 10:54:28 +0000
Message-ID: <442485.rc2346371108@nixpkgs.nixlore.dev>
In-Reply-To: <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2346371108
X-GitHub-Login: ThanePatrol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
> @@ -0,0 +1,52 @@
> [...]
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    programs.openvpn3.enable = true; # eduVPN won't function without an OpenVPN client

These comments are confusing. 
Line 44 indicates eduVPN won't function without an OpenVPN client. 
Line 45 mentions Wireguard VPNs not working without checkReversePath

If we always require an openVPN client, is it possible for wireguard to be the only VPN installed?
