From: "ThanePatrol" <ThanePatrol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sun, 14 Sep 2025 03:21:58 +0000
Message-ID: <442485.rc2347096830@nixpkgs.nixlore.dev>
In-Reply-To: <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.patch.b1119a99aa1e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2347096830
X-GitHub-Login: ThanePatrol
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

It might be worth mentioning that networkmanager is a hard requirement. It is possible (albeit unlikely) that someone has a custom networking setup that network manager could break. 

Where to inform users is hard because I don't think it really belongs in the description and many of the people not using networkmanager would likely be able to consult source code and find the comment but I'll leave that up to you :)
