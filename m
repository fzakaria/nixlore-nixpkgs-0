From: "gu1u42" <gu1u42@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: cudart-12.8.90.drv
Date: Thu, 30 Oct 2025 07:47:03 +0000
Message-ID: <456928.c3466498905@nixpkgs.nixlore.dev>
In-Reply-To: <456928@nixpkgs.nixlore.dev>
References: <456928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/456928#issuecomment-3466498905
X-GitHub-Login: gu1u42
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The ollama service is affected as well when running with cuda support:

```
       … while evaluating the option `system.build.toplevel':

       … while evaluating definitions from `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source/nixos/modules/system/activation/top-level.nix':

       … while evaluating the option `warnings':

       … while evaluating definitions from `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source/nixos/modules/system/boot/systemd.nix':

       … while evaluating the option `systemd.services.ollama.serviceConfig':

       … while evaluating definitions from `/nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source/nixos/modules/services/misc/ollama.nix':

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Package ‘cuda12.8-cuda_cudart-12.8.90’ in /nix/store/p6gvrb36n5dh0cdg6d77rkpapy5kc0gq-source/pkgs/development/cuda-modules/packages/cuda_cudart.nix:89 is marked as broken, refusing to evaluate.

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
```

@ConnorBaker is this related to the recent updates to cuda?
