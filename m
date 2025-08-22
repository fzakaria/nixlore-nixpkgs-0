From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/logind: migrate to settings option
Date: Fri, 22 Aug 2025 07:04:01 +0000
Message-ID: <435407.rc2292894212@nixpkgs.nixlore.dev>
In-Reply-To: <435407.patch.89526e117150@nixpkgs.nixlore.dev>
References: <435407@nixpkgs.nixlore.dev> <435407.patch.89526e117150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435407#discussion_r2292894212
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/systemd/logind.nix b/nixos/modules/system/boot/systemd/logind.nix
> @@ -6,166 +6,58 @@
> [...]
> +        See {manpage}`logind.conf(5)` for available options.
>        '';
> +      type = lib.types.submodule {
> +        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
> +      };
> +      default = {
> +        KillUserProcesses = false;
> +      };

This is broken. As soon as someone will set `services.logind.settings.Login = { ... };`, this default won't apply anymore. This is because `lib.mkOptionDefault { ... }` will be completely overridden by `{ ... }` even if the attributes inside don't conflict at all.

There is two ways to fix this:
```suggestion
      type = lib.types.submodule {
        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
      };
      default = { };
      defaultText = lib.literalExpression ''
        {
          KillUserProcesses = false;
        }
      '';
```
and then later `services.logind.settings.Login.KillUserProcesses = lib.mkDefault false;` in the config.

Or, alterantively:
```suggestion
      type = lib.types.submodule {
        freeformType = lib.types.attrsOf utils.systemdUtils.unitOptions.unitOption;
        options.KillUserProcesses = lib.mkOption {
          default = false;
          type = lib.types.bool;
          description = ''
            Specifies whether the processes of a user should be killed
            when the user logs out.  If true, the scope unit corresponding
            to the session and all processes inside that scope will be
            terminated.  If false, the scope is "abandoned"
            (see {manpage}`systemd.scope(5)`),
            and processes are not killed.

            See {manpage}`logind.conf(5)`
            for more details.

            Defaulted to false in nixpkgs because < insert reason ... >
          '';
        };
      };
      default = { };
```
Both variants document the default that is deviating from upstream default behavior, with the special option giving more opportunity to document why. Our attribute merging logic here is not great, so this is the best we have afaik.
