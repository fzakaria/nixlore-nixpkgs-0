From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Thu, 25 Dec 2025 15:35:12 +0000
Message-ID: <473479.rc2647123888@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645538330@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645538330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647123888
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

True, you can override it with `cfg.rest.extraEnv`, but that is not the nixos module way of overriding things.
Alternative suggestion: since the service is mostly configured via the environment variables, one could also provide `cfg.rest.environment` instead (similar to RFC settings style) and then declare the options `SLURM_JWT`, etc. with sane default values. I.e., your options definition would schematically look something like this:
```options.services.slurm.rest = {
   enable = ...
   environment = lib.mkOption {
        type = lib.types.submodule {
        freeformType = attrsOf str;
        options = {
             SLURM_JWT = ...
             SLURMRESTD_LISTEN = ...
             SLURMRESTD_DEBUG = ...
       };
    };
   };
   extraOptions = ...
};
```
Advantage: it is now very close to the man page of `slurmrestd`, automatically documented, and you can add whatever is needed.
