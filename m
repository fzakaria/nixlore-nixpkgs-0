From: "hsjobeki" <hsjobeki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] nixos/facter: add debug reporting for generated config
Date: Fri, 12 Jun 2026 11:59:26 +0000
Message-ID: <530006.rc3403171465@nixpkgs.nixlore.dev>
In-Reply-To: <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
References: <530006@nixpkgs.nixlore.dev> <530006.patch.12b1c7c2866f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/530006#discussion_r3403171465
X-GitHub-Login: hsjobeki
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

I would say `nvd` is still valuable to keep. Its captures derivation level diff which has different guarantees.

nix-diff shows emited option definitions; *But* only given that everyone strictly used `mkFacterAssignment` 
If someone forgot to use it nix-diff would not capture that. nvd would still catch it, even though it might be not trivially readable. Also there might be a benefit in observing store-paths. Which are not observable from nix-diff
