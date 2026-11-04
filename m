From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ffmpeg-headless: enable rubberband filter
Date: Wed, 04 Nov 2026 06:57:42 +0000
Message-ID: <582261.c6624708723@nixpkgs.nixlore.dev>
In-Reply-To: <582261@nixpkgs.nixlore.dev>
References: <582261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582261#issuecomment-6624708723
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bisect says this broke `pkgsi686Linux.pipewire` eval in `staging`. On my sysem it gets pulled in via `services.pipewire.alsa.support32Bit = true;` (for `wine`).

```
$ nix-instantiate -A pkgsi686Linux.pipewire
error:
       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'pipewire-1.6.11'
         whose name attribute is located at pkgs/stdenv/generic/make-derivation.nix:651:11

       … while evaluating attribute 'buildInputs' of derivation 'pipewire-1.6.11'
         at pkgs/stdenv/generic/make-derivation.nix:722:11:
          721|           depsHostHost = hostHostOutputs;
          722|           buildInputs = hostTargetOutputs;
             |           ^
          723|           depsTargetTarget = targetTargetOutputs;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'temurin-bin-unsupported' in pkgs/development/compilers/temurin-bin/jdk-linux-base.nix:164 because it is not available on the requested hostPlatform:
         hostPlatform.system = "i686-linux"
         package.meta.platforms = [
           "aarch64-linux"
           "powerpc64le-linux"
           "riscv64-linux"
           "x86_64-linux"
         ]
         package.meta.badPlatforms = [ ]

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
```
