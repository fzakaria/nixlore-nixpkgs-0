From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Sat, 27 Sep 2025 17:12:35 +0000
Message-ID: <446322.rc2384250546@nixpkgs.nixlore.dev>
In-Reply-To: <446322.rc2384214755@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.rc2384214755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2384250546
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pe/petsc/package.nix b/pkgs/by-name/pe/petsc/package.nix
> @@ -160,7 +160,7 @@ stdenv.mkDerivation (finalAttrs: {
>      patchShebangs ./lib/petsc/bin
>  
>      substituteInPlace config/example_template.py \
> -      --replace-fail "/usr/bin/env bash" "${bash}/bin/bash"
> +      --replace-fail "/usr/bin/env bash" "$SHELL"

ye, just keep it as it was before, that doesn't break cross. You could do `${lib.getExe bash}` if you want though.
