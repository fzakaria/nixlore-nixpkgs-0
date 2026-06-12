From: "badele" <badele@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Fri, 12 Jun 2026 14:15:21 +0000
Message-ID: <530006.rc3403978504@nixpkgs.nixlore.dev>
In-Reply-To: <530006.rc3403171465@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.rc3403171465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3403978504
X-GitHub-Login: badele
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/facter/debug.nix b/nixos/modules/hardware/facter/debug.nix
> @@ -29,53 +29,65 @@
> [...]
> +          nvd diff \
> +            ${config.system.build.noFacter.config.system.build.toplevel} \
> +            ${config.system.build.toplevel} \
> +            "$@"
> +        '';
> +      };
>  
> -    nvd = pkgs.writeShellApplication {

Unless I'm mistaken or I've misunderstood the comment, I haven't removed `nvd`, as you can see in the screenshot.

https://github.com/user-attachments/assets/16181da0-3bd5-429c-9c27-a7d9bd71bdda

and `dvd` work correctly

with `nix run .#nixosConfigurations.airlock.config.hardware.facter.debug.nvd`

https://github.com/user-attachments/assets/77879128-293e-4557-8af3-94f54418a1b6
