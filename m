From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] scotch: sort build inputs; make ptscotch optional
Date: Sat, 27 Sep 2025 15:29:17 +0000
Message-ID: <446322.rc2384214755@nixpkgs.nixlore.dev>
In-Reply-To: <446322.patch.761acfcd0114@nixpkgs.nixlore.dev>
References: <446322@nixpkgs.nixlore.dev> <446322.patch.761acfcd0114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446322#discussion_r2384214755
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

this is a bad idea: This will put the shell of the build sandbox, which might not be the same shell required as in runtime. This means this breaks on cross.
