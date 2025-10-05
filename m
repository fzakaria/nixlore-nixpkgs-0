From: "h7x4" <h7x4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sun, 05 Oct 2025 00:11:10 +0000
Message-ID: <442485.rc2404214925@nixpkgs.nixlore.dev>
In-Reply-To: <442485.rc2347096830@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.rc2347096830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2404214925
X-GitHub-Login: h7x4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/eduvpn.nix b/nixos/modules/programs/eduvpn.nix
> @@ -0,0 +1,56 @@
> [...]
> +        };
> +      };
> +    };
> +  };
> +
> +  config = mkIf cfg.enable {
> +    environment.systemPackages = [ cfg.package ];
> +    networking.networkmanager.enable = true; # eduVPN requires NetworkManager

I wonder if it would be a better solution to just assert that networkmanager is enabled instead? If I'm using raw iwd or systemd-networkd or something alternative, I don't think I would expect eduvpn to just add another network managing tool to my system. With an assertion, such users would get a heads up instead, and those already using network manager wouldn't notice anything.
