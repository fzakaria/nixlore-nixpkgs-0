From: "dhupee" <dhupee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Multiple packages are pinned to a vulnerable version of pnpm
Date: Sat, 04 Jul 2026 07:18:23 +0000
Message-ID: <536623.c4881112870@nixpkgs.nixlore.dev>
In-Reply-To: <536623@nixpkgs.nixlore.dev>
References: <536623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/536623#issuecomment-4881112870
X-GitHub-Login: dhupee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```sh
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'home-manager-generation'
         whose name attribute is located at «github:NixOS/nixpkgs/95ca1e203c0750115fd4a6f17d5a245dfe6b1edd?narHash=sha256-JC9PjqKYG9ve5U8aDOLQipp3%2BKLANBHUvGdLZlxzdKI%3D»/pkgs/stdenv/generic/make-derivation.nix:647:11

       … while evaluating attribute 'buildCommand' of derivation 'home-manager-generation'
         at «github:NixOS/nixpkgs/95ca1e203c0750115fd4a6f17d5a245dfe6b1edd?narHash=sha256-JC9PjqKYG9ve5U8aDOLQipp3%2BKLANBHUvGdLZlxzdKI%3D»/pkgs/build-support/trivial-builders/default.nix:81:17:
           80|         enableParallelBuilding = true;
           81|         inherit buildCommand name;
             |                 ^
           82|         passAsFile = [ "buildCommand" ] ++ (derivationArgs.passAsFile or [ ]);

       … while evaluating the option `home.activation.installPackages.data':

       … while evaluating definitions from `/nix/store/y4pzgz1i3483mhdayphhand2qsx8m6di-source/modules/home-environment.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'pnpm-10.34.0' in /nix/store/wlk9a5827bc2pdqisypjkgcv5j72xia8-source/pkgs/development/tools/pnpm/generic.nix:164 because it is marked as insecure

       Known issues:
        - CVE-2026-55487
        - CVE-2026-55698
        - CVE-2026-55180
        - CVE-2026-55697

       You can install it anyway by allowing this package, using the
       following methods:

       a) To temporarily allow all insecure packages, you can use an environment
          variable for a single invocation of the nix tools:

            $ export NIXPKGS_ALLOW_INSECURE=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) for `nixos-rebuild` you can add ‘pnpm-10.34.0’ to
          `nixpkgs.config.permittedInsecurePackages` in the configuration.nix,
          like so:

            {
              nixpkgs.config.permittedInsecurePackages = [
                "pnpm-10.34.0"
              ];
            }

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
          ‘pnpm-10.34.0’ to `permittedInsecurePackages` in
          ~/.config/nixpkgs/config.nix, like so:

            {
              permittedInsecurePackages = [
                "pnpm-10.34.0"
              ];
            }
```

goes as far as `pnpm-10.34` too, not only from `10.29.2`
