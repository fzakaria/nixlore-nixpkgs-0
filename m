From: "tommens" <tommens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: swh
Date: Tue, 10 Mar 2026 20:41:08 +0000
Message-ID: <498613.c4034341743@nixpkgs.nixlore.dev>
In-Reply-To: <498613@nixpkgs.nixlore.dev>
References: <498613@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/498613#issuecomment-4034341743
X-GitHub-Login: tommens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the build failure output when running the command on a MacBook M2 Pro with MacOS 14.8.4:

````
~ nix run nixpkgs#swh

error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'swh'
         whose name attribute is located at «github:NixOS/nixpkgs/608d0cadfed240589a7eea422407a547ad626a14»/pkgs/stdenv/generic/make-derivation.nix:536:13

       … while evaluating attribute 'text' of derivation 'swh'
         at «github:NixOS/nixpkgs/608d0cadfed240589a7eea422407a547ad626a14»/pkgs/build-support/trivial-builders/default.nix:130:13:
          129|           inherit
          130|             text
             |             ^
          131|             executable

       … while calculating requiredPythonModules for python3.13-swh-auth-0.10.0:

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'postgresql-test-hook' in /nix/store/nbylyyw8k98a0an6p6nz0hvk5psygwb8-source/pkgs/by-name/po/postgresqlTestHook/package.nix:8 because it is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [ ]
         package.meta.badPlatforms = [
           "x86_64-darwin"
           "aarch64-darwin"
         ]

       a) To temporarily allow packages that are unsupported for this system, you can use an environment variable
          for a single invocation of the nix tools.

            $ export NIXPKGS_ALLOW_UNSUPPORTED_SYSTEM=1

          Note: When using `nix shell`, `nix build`, `nix develop`, etc with a flake,
                then pass `--impure` in order to allow use of environment variables.

       b) For `nixos-rebuild` you can set
         { nixpkgs.config.allowUnsupportedSystem = true; }
       in configuration.nix to override this.

       c) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
         { allowUnsupportedSystem = true; }
       to ~/.config/nixpkgs/config.nix.
````
