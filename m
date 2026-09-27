From: "anund" <anund@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.torch-bin: derive cuda-bindings from cudaPackages
Date: Sun, 27 Sep 2026 06:30:59 +0000
Message-ID: <564686.c5853403946@nixpkgs.nixlore.dev>
In-Reply-To: <564686@nixpkgs.nixlore.dev>
References: <564686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/564686#issuecomment-5853403946
X-GitHub-Login: anund
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Successfully builds with the expected error and builds successfully with `cudaPackages = cudaPackages_13`. `NIXPKGS_ALLOW_UNFREE=1 nix-build . --no-out-link -A pkgs.pkgsCuda.python3Packages.torch-bin`

Error message build
```
> NIXPKGS_ALLOW_UNFREE=1 nix-build . --no-out-link -A pkgs.pkgsCuda.python3Packages.torch-bin
error:
       … while evaluating the attribute 'drvPath'
         at /home/ai/src/nixpkgs-experiment12-wat/lib/customisation.nix:416:11:
          415|         // {
          416|           drvPath =
             |           ^
          417|             assert condition;

       … while evaluating the attribute 'drvPath'
         at /home/ai/src/nixpkgs-experiment12-wat/lib/customisation.nix:416:11:
          415|         // {
          416|           drvPath =
             |           ^
          417|             assert condition;

       … in the condition of the assert statement
         at /home/ai/src/nixpkgs-experiment12-wat/lib/customisation.nix:417:13:
          416|           drvPath =
          417|             assert condition;
             |             ^
          418|             drv.drvPath;

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: Refusing to evaluate package 'python3.14-torch-2.13.0' in /home/ai/src/nixpkgs-experiment12-wat/pkgs/development/python-modules/torch/bin/default.nix:159 because it has problems:
       - unsupported-cuda-version (kind "broken"): cudaPackages is too old (12.9).
       PyTorch expects cuda-bindings>=13.0.3, current is 12.9.7.
       Please override cudaPackages with a more recent version.


       See also https://nixos.org/manual/nixpkgs/unstable#sec-problems
       To allow evaluation regardless, use:
       - Nixpkgs import: import nixpkgs { config = <below code>; }
       - NixOS: nixpkgs.config = <below code>;
       - nix-* commands: Put below code in ~/.config/nixpkgs/config.nix

         {
           problems.handlers = {
             torch.unsupported-cuda-version = "warn"; # or "ignore"
           };
         }
```
</details
