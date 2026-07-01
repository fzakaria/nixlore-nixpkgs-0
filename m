From: "CommentatorForAll" <CommentatorForAll@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/lix: init buildMachines
Date: Wed, 01 Jul 2026 14:53:55 +0000
Message-ID: <537162.rc3506910536@nixpkgs.nixlore.dev>
In-Reply-To: <537162.rc3506794985@nixpkgs.nixlore.dev>
References: <537162@nixpkgs.nixlore.dev> <537162.rc3506794985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/537162#discussion_r3506910536
X-GitHub-Login: CommentatorForAll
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

i did consider that too, but this way makes it more clear on both sides that they are incompatible with each other. consider the case where someone adds nix remote builders to an existing config (which somewhere uses lix remote builders) to then get an error message from the lix code instead of the nix code they just added. yes, this is kindof code duplication, but it is easier to follow where it came from instead of a seemingly unrelated place
