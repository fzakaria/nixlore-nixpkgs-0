From: "lisanna-dettwyler" <lisanna-dettwyler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/slurm: add rest options
Date: Thu, 25 Dec 2025 20:17:08 +0000
Message-ID: <473479.rc2647248065@nixpkgs.nixlore.dev>
In-Reply-To: <473479.rc2645538330@nixpkgs.nixlore.dev>
References: <473479@nixpkgs.nixlore.dev> <473479.rc2645538330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473479#discussion_r2647248065
X-GitHub-Login: lisanna-dettwyler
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

That makes a lot of sense, but when I try to do it that way I get the error `error: The option 'nodes.rest.services.slurm.rest.environment' was accessed but has no value defined. Try setting the option.` Here's how I've defined it:

```nix
        environment = lib.mkOption {
          type = lib.types.submodule {
            freeformType = with lib.types; attrsOf str;
            options = {
              SLURM_JWT = lib.mkOption {
                type = lib.types.str;
                default = "daemon";
                description = "This variable must be set to use JWT token authentication.";
              };
              SLURMRESTD_LISTEN = lib.mkOption {
                type = lib.types.str;
                default = ":6820";
                description = "Comma-delimited list of host:port pairs or unix sockets to listen on.";
              };
              SLURMRESTD_DEBUG = lib.mkOption {
                type = lib.types.str;
                default = "info";
                description = ''
                  Set debug level explicitly. Valid values are 0-9, or the same
                  string values as the debug options such as SlurmctldDebug in
                  slurm.conf(5).
                '';
              };
            };
          };
        };
      };

...

          serviceConfig = {
            Type = "simple";
            ExecStart = "${wrappedSlurm}/bin/slurmrestd ${cfg.rest.options}";
            PIDFile = "/run/slurmrestd.pid";
            ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
            LimitMEMLOCK = "infinity";
            User = "slurmrestd";
            Group = "slurmrestd";
          };

          environment = cfg.rest.environment;
```
