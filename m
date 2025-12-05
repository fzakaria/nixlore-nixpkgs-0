From: "hatch01" <hatch01@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/cockpit: add plugin system; cockpit-zfs: init at 1.2.12-2
Date: Fri, 05 Dec 2025 09:14:24 +0000
Message-ID: <465963.rc2591952610@nixpkgs.nixlore.dev>
In-Reply-To: <465963.rc2591935659@nixpkgs.nixlore.dev>
References: <465963@nixpkgs.nixlore.dev> <465963.rc2591935659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/465963#discussion_r2591952610
X-GitHub-Login: hatch01
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/co/cockpit-zfs/package.nix b/pkgs/by-name/co/cockpit-zfs/package.nix
> @@ -0,0 +1,168 @@
> [...]
> +  util-linux,
> +  yarn-berry,
> +  zfs,
> +}:
> +
> +let
> +  python = (
> +    python312.withPackages (ps: [

I use 312 because py-libzfs is not compatible with 313
```
nix build .#python313Packages.py-libzfs
warning: Git tree '/home/eymeric/code_bidouille/projet/nixpkgs' is dirty
error:
       … while evaluating the attribute 'drvPath'
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while evaluating the attribute 'drvPath'
         at /home/eymeric/code_bidouille/projet/nixpkgs/lib/customisation.nix:429:7:
          428|     // {
          429|       drvPath =
             |       ^
          430|         assert condition;

       … while calling the 'derivationStrict' builtin
         at «nix-internal»/derivation-internal.nix:37:12:
           36|
           37|   strict = derivationStrict drvAttrs;
             |            ^
           38|

       (stack trace truncated; use '--show-trace' to show the full, detailed trace)

       error: cython-0.29.37.1 not supported for interpreter python3.13
 ```
