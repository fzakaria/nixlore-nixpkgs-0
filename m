From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Fri, 26 Dec 2025 00:27:06 +0000
Message-ID: <473479.rc2647336879@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645538330@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645538330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647336879
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/computing/slurm/slurm.nix b/nixos/modules/services/computing/slurm/slurm.nix
> @@ -359,131 +385,179 @@ in
> [...]
> +            User = "slurmrestd";
> +            Group = "slurmrestd";
>            };
> -        };
>  
> -    };
> +          environment = {
> +            SLURM_JWT = "daemon";

> ... I get the error error: The option 'nodes.rest.services.slurm.rest.environment' was accessed but has no value defined. Try setting the option.

The option needs a default to work without any explicit settings:
```
 type = lib.types.submodule {
            default = {};
            freeformType = with lib.types; attrsOf str;
            ...
```
