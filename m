From: "lschuermann" <lschuermann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos-containers: allow hard-coding container veth MAC address & add IPv6 SLAAC test case
Date: Tue, 18 Nov 2025 18:53:09 +0000
Message-ID: <462775.rc2539322898@nixpkgs.nixlore.dev>
In-Reply-To: <462775.rc2537946206@nixpkgs.nixlore.dev>
References: <462775@nixpkgs.nixlore.dev> <462775.rc2537946206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/462775#discussion_r2539322898
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/nixos-containers.nix b/nixos/modules/virtualisation/nixos-containers.nix
> @@ -487,6 +494,18 @@ let
>        '';
>      };
>  
> +    macAddress = mkOption {
> +      type = types.nullOr types.str;

Done! I think it might be worth adding MAC addresses as a special pseudo-type to `lib.types`, but that should probably be its own PR?
