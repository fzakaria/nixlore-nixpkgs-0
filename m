From: "fenhl" <fenhl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] portablemc: 4.4.1 -> 5.0.3
Date: Mon, 27 Apr 2026 16:58:00 +0000
Message-ID: <475417.c4328894160@nixpkgs.nixlore.dev>
In-Reply-To: <475417@nixpkgs.nixlore.dev>
References: <475417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/475417#issuecomment-4328894160
X-GitHub-Login: fenhl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building this on aarch64-darwin and got the following:
```
error:
       … while calling the 'derivationStrict' builtin
         at <nix/derivation-internal.nix>:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       … while evaluating derivation 'portablemc-5.0.0'
         whose name attribute is located at /nix/store/qq9vxwqwbg3gsz6ydzvkm2z0niv753jg-source/pkgs/stdenv/generic/make-derivation.nix:541:13

       … while evaluating attribute 'installPhase' of derivation 'portablemc-5.0.0'
         at /nix/store/qq9vxwqwbg3gsz6ydzvkm2z0niv753jg-source/pkgs/by-name/po/portablemc/package.nix:120:3:
          119|
          120|   installPhase = ''
             |   ^
          121|     runHook preInstall

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘alsa-lib-1.2.14’ in /nix/store/qq9vxwqwbg3gsz6ydzvkm2z0niv753jg-source/pkgs/by-name/al/alsa-lib/package.nix:49 is not available on the requested hostPlatform:
         hostPlatform.system = "aarch64-darwin"
         package.meta.platforms = [
           "aarch64-linux"
           "armv5tel-linux"
           "armv6l-linux"
           "armv7a-linux"
           "armv7l-linux"
           "i686-linux"
           "loongarch64-linux"
           "m68k-linux"
           "microblaze-linux"
           "microblazeel-linux"
           "mips-linux"
           "mips64-linux"
           "mips64el-linux"
           "mipsel-linux"
           "powerpc-linux"
           "powerpc64-linux"
           "powerpc64le-linux"
           "riscv32-linux"
           "riscv64-linux"
           "s390-linux"
           "s390x-linux"
           "x86_64-linux"
           "i686-freebsd"
           "x86_64-freebsd"
           "aarch64-freebsd"
         ]
         package.meta.badPlatforms = [ ]
       , refusing to evaluate.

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
