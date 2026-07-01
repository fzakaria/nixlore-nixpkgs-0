From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 15:26:19 +0000
Message-ID: <537162.rc3507157326@nixpkgs.nixlore.dev>
In-Reply-To: <537162.rc3506794985@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.rc3506794985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3507157326
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/nix-remote-build.nix b/nixos/modules/config/nix-remote-build.nix
> @@ -242,6 +242,12 @@ in
> [...]
>            + (concatStringsSep "\n      " (map (m: m.hostName) (filter badMachine cfg.buildMachines)));
>          }
> +        {
> +          assertion = cfg.buildMachines != [ ] -> config.lix.buildMachines.machines == { };
> +          message = ''
> +            mix-matching between lix and nix build machines is not supported.
> +          '';
> +        }

> to then get an error message from the lix code instead of the nix code they just added

This makes the assumption the newly added code throws first. You don't have control over which side actually throws the error, at least not trivially.
