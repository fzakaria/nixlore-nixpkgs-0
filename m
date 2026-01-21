From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: Fix OMP_NUM_THREADS going 0
Date: Wed, 21 Jan 2026 16:33:00 +0000
Message-ID: <466269.rc2713379716@nixpkgs.nixlore.dev>
In-Reply-To: <466269.rc2573520633@nixpkgs.nixlore.dev>
References: <466269@nixpkgs.nixlore.dev> <466269.rc2573520633@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466269#discussion_r2713379716
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scipy/default.nix b/pkgs/development/python-modules/scipy/default.nix
> @@ -213,6 +212,10 @@ buildPythonPackage {
>  
>    preCheck = ''
>      export OMP_NUM_THREADS=$(( $NIX_BUILD_CORES / 4 ))
> +    if [ $OMP_NUM_THREADS -eq 0 ]; then
> +      export OMP_NUM_THREADS=1
> +    fi

Fixed on python-updates.
