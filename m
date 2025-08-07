From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] {scotch, mumps}: fix musl and static, remove perl by default
Date: Thu, 07 Aug 2025 20:32:25 +0000
Message-ID: <431612.rc2261338743@nixpkgs.nixlore.dev>
In-Reply-To: <431612.rc2261280960@nixpkgs.nixlore.dev>
References: <431612@nixpkgs.nixlore.dev> <431612.rc2261280960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431612#discussion_r2261338743
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sc/scotch/package.nix b/pkgs/by-name/sc/scotch/package.nix
> @@ -24,28 +25,39 @@ stdenv.mkDerivation (finalAttrs: {
> [...]
>    nativeBuildInputs = [
>      cmake
>      gfortran
> +    bison
> +    flex
> +  ]
> +  ++ lib.optionals withPtScotch [
> +    mpi

honestly i have to disagree. If things are broken with strictDeps, then they should be fixed. Removing strictDeps shouldn't be the solution, especially because there are efforts to make strict deps a global default.
