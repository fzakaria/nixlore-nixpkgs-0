From: "rldp" <rldp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 07:38:22 +0000
Message-ID: <456928.c3466477895@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3466477895
X-GitHub-Login: rldp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"nixos-rebuild switch --upgrade" run by the systemd nixos-upgrade.service produced a similar error this morning:
```
unpacking 1 channels...
building the system configuration...
error:
       … while calling the 'head' builtin
         at /nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/lib/attrsets.nix:1696:13:
         1695|           if length values == 1 || pred here (elemAt values 1) (head values) then
         1696|             head values
             |             ^
         1697|           else
       … while evaluating the attribute 'value'
         at /nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/lib/modules.nix:1118:7:
         1117|     // {
         1118|       value = addErrorContext "while evaluating the option `${showOption loc}':" value;
             |       ^
         1119|       inherit (res.defsFinal') highestPrio;
       … while evaluating the option `system.build.toplevel':
       … while evaluating definitions from `/nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/nixos/modules/system/activation/top-level.nix':
       … while evaluating the option `system.systemBuilderArgs':
       … while evaluating definitions from `/nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/nixos/modules/system/activation/activatable-system.nix':
       … while evaluating the option `system.activationScripts.etc.text':
       … while evaluating definitions from `/nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/nixos/modules/system/etc/etc-activation.nix':
       … while evaluating definitions from `/nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/nixos/modules/system/etc/etc.nix':
       … while evaluating the option `environment.etc.dbus-1.source':
       (stack trace truncated; use '--show-trace' to show the full, detailed trace)
       error: Package ‘cuda12.8-cuda_cuobjdump-12.8.90’ in /nix/store/726rmj7j1cfrrif394yqg3qwp5z3hy4k-nixos/nixos/pkgs/development/cuda-modules/packages/cuda_cuobjdump.nix:8 is marked as broken, refusing to evaluate.
       a) To temporarily allow broken packages, you can use an environment variable
          for a single invocation of the nix tools.
            $ export NIXPKGS_ALLOW_BROKEN=1
          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.
       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowBroken = true; }
       in configuration.nix to override this.
       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowBroken = true; }
       to ~/.config/nixpkgs/config.nix.
Command 'nix-build '<nixpkgs/nixos>' --attr config.system.build.toplevel --no-build-output --no-out-link' returned non-zero exit status 1.

```
