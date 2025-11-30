From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.scipy: Fix OMP_NUM_THREADS going 0
Date: Sun, 30 Nov 2025 08:54:09 +0000
Message-ID: <466269.rc2573520633@nixpkgs.nixlore.dev>
In-Reply-To: <466269.patch.419305b55a32@nixpkgs.nixlore.dev>
References: <466269@nixpkgs.nixlore.dev> <466269.patch.419305b55a32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/466269#discussion_r2573520633
X-GitHub-Login: doronbehar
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

Hmm I think @mweinelt should be aware of this per:

https://github.com/NixOS/nixpkgs/commit/9503adb6660010f132f5574a4d0233aff067367d
