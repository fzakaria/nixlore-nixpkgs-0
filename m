From: "blokyk" <blokyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 14:37:07 +0000
Message-ID: <537162.rc3506794985@nixpkgs.nixlore.dev>
In-Reply-To: <537162.r4609213052@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.r4609213052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3506794985
X-GitHub-Login: blokyk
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

you could have just one assertion for this in `lix-remote-build.nix`, which just checks both, instead of having two assertions with the same message but mirrored implications.
