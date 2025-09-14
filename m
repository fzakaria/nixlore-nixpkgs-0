From: "bartoostveen" <bartoostveen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/eduvpn: init
Date: Sun, 14 Sep 2025 18:56:02 +0000
Message-ID: <442485.rc2347508158@nixpkgs.nixlore.dev>
In-Reply-To: <442485.rc2347096830@nixpkgs.nixlore.dev>
References: <442485@nixpkgs.nixlore.dev> <442485.rc2347096830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/442485#discussion_r2347508158
X-GitHub-Login: bartoostveen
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

I considered adding it to the description but I think it's fine this way. I think most NixOS users use NetworkManager anyway.
