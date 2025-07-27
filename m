From: "TornaxO7" <TornaxO7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/crowdsec: init module
Date: Sun, 27 Jul 2025 08:47:53 +0000
Message-ID: <426875.rc2233869509@nixpkgs.nixlore.dev>
In-Reply-To: <426875.rc2218159097@nixpkgs.nixlore.dev>
References: <426875@nixpkgs.nixlore.dev> <426875.rc2218159097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/426875#discussion_r2233869509
X-GitHub-Login: TornaxO7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/crowdsec.nix b/nixos/modules/services/security/crowdsec.nix
> @@ -0,0 +1,924 @@
> [...]
> +        name = cfg.user;
> +        description = lib.mkDefault "CrowdSec service user";
> +        isSystemUser = true;
> +        group = cfg.group;
> +        extraGroups = [ "systemd-journal" ];
> +      };
> +
> +      users.groups.${cfg.group} = lib.mapAttrs (name: lib.mkDefault) { };

I found a different opinion from another active NixOS maintainer: https://c3d2.social/@sandro/114922075808595518

@SuperSandro2000 may I ask if your contra-arguments for including `DynamicUser` are significant enough to not use it or not?
