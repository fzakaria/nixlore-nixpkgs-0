From: "pluiedev" <pluiedev@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scx-loader: init at 1.1.1, add nixos module and test
Date: Sun, 24 May 2026 12:32:58 +0000
Message-ID: <523462.rc3294503917@nixpkgs.nixlore.dev>
In-Reply-To: <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
References: <523462@nixpkgs.nixlore.dev> <523462.patch.472e7bfd454d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523462#discussion_r3294503917
X-GitHub-Login: pluiedev
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/scheduling/scx-loader.nix b/nixos/modules/services/scheduling/scx-loader.nix
> @@ -0,0 +1,132 @@
> [...]
> +      type = settingsFormat.type;
> +      default = { };
> +      description = ''
> +        Configuration for `scx_loader`.
> +
> +        See <https://github.com/sched-ext/scx-loader/blob/main/crates/scx_loader/configuration.md> for the full list of options.
> +      '';
> +    };

```suggestion

    config = lib.mkOption {
      type = lib.types.submodule {
        freeformType = settingsFormat.type;
        
        options = {
          default_sched = lib.mkOption {
            type = lib.types.nullOr lib.types.str;
      	    default = null;
            example = "scx_bpfland";
            description = ''
              Default scheduler that will be started automatically when `scx_loader` starts.
              If not set or set to an empty string, `scx_loader` will not start any scheduler by default.
            '';
          };
          default_mode = lib.mkOption {
            type = lib.types.nullOr (lib.types.enum modes);
            default = null;
            description = ''
              Default scheduler mode that will be used when starting a scheduler.
            '';
          };
        };
      };
      default = { };
      description = ''
        Configuration for `scx_loader`.

        See <https://github.com/sched-ext/scx-loader/blob/main/crates/scx_loader/configuration.md> for the full list of options.
      '';
    };
```
