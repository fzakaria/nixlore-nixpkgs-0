From: "AntonyBand" <AntonyBand@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.1.2 -> 1.2.2
Date: Wed, 05 Aug 2026 15:00:22 +0000
Message-ID: <529124.c5193451999@nixpkgs.nixlore.dev>
In-Reply-To: <529124@nixpkgs.nixlore.dev>
References: <529124@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/529124#issuecomment-5193451999
X-GitHub-Login: AntonyBand
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> if you're using the nixos config, you can specify `programs.throne.package` to be taken from the revision in this PR.
> 
> ```nix
>   programs.throne =
>     let
>       pkgs-from-pr = import (fetchTarball { # before copying, ensure the below revision hash is the latest in the PR
>         url = "https://github.com/NixOS/nixpkgs/archive/0cbdc25b4df6051689052125cb550485f09dfb59.tar.gz";
>         sha256 = "sha256:1791gf9cnsfkcfv2dg15yb4y5yb8nj8lzavm3j7a0c7x7h22cq35";
>       }) { inherit (pkgs.stdenv.hostPlatform) system; };
>     in
>     {
>       enable = true;
>       package = pkgs-from-pr.throne;
>       # tunMode.enable = true; # if you need it
>     };
> ```
> 
> If not, you can just add `pkgs-from-pr.throne` to your list of packages to install. Or just check out my revision via git and built it manually via `nix-build -A throne`

Can't enable tun. error: Cannot build '/nix/store/v4vmam1g7vabq01fpnp69i5ql5w8xa69-nixos-system-nixos-26.05.20260804.04607e1.drv'.
       Reason: 1 dependency failed.

Checking that Nix store paths of all wrapped programs exist... FAIL
The path /nix/store/7ljm4cxzxknlyh0qw9f6q9l4nrndlddb-throne-1.2.2/share/throne/Core does not exist!
Please, check the value of `security.wrappers."throne-core".source`.

Without tun i get no errors
