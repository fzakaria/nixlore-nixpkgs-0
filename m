From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos: convert boot.postBootCommands that load the nix DB to systemd services
Date: Thu, 05 Mar 2026 17:49:10 +0000
Message-ID: <496852.rc2891394726@nixpkgs.nixlore.dev>
In-Reply-To: <496852.rc2890693599@nixpkgs.nixlore.dev>
References: <496852@nixpkgs.nixlore.dev> <496852.rc2890693599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496852#discussion_r2891394726
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/lxc-container.nix b/nixos/modules/virtualisation/lxc-container.nix
> @@ -31,17 +31,34 @@
> [...]
>            rm /nix-path-registration
> -        fi
> 
> -        # nixos-rebuild also requires a "system" profile
> -        ${config.nix.package.out}/bin/nix-env -p /nix/var/nix/profiles/system --set /run/current-system
> -      '';
> +          # nixos-rebuild also requires a "system" profile
> +          ${lib.getExe' config.nix.package.out "nix-env"} -p /nix/var/nix/profiles/system --set /run/current-system

To clarify I like `getExe` as well. I don't like `getExe'` (prime). As I said, not blocking, no need to modify for this. Thanks.
