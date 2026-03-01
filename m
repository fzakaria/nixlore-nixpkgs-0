From: "spaghetti-stack" <spaghetti-stack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hpcc: init at 1.5.0
Date: Sun, 01 Mar 2026 12:17:56 +0000
Message-ID: <493684.rc2868930547@nixpkgs.nixlore.dev>
In-Reply-To: <493684.rc2867947390@nixpkgs.nixlore.dev>
References: <493684@nixpkgs.nixlore.dev> <493684.rc2867947390@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/493684#discussion_r2868930547
X-GitHub-Login: spaghetti-stack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/hp/hpcc/package.nix b/pkgs/by-name/hp/hpcc/package.nix
> @@ -0,0 +1,107 @@
> [...]
> +  buildInputs = [
> +    mpi
> +    blas
> +    lapack
> +  ];
> +
> +  postUnpack = ''
> +    cat > $sourceRoot/hpl/Make.nix << 'MAKEFILE'

HPCC is old, and therefore includes HPL 2.0 which requires a Makefile called `Make.<arch>`, see [here](https://github.com/icl-utk-edu/hpcc/tree/main?tab=readme-ov-file#compiling). I noticed the [nixpkgs package for HPL](https://github.com/NixOS/nixpkgs/blob/nixos-25.11/pkgs/by-name/hp/hpl/package.nix) does not require this, because it uses HPL 2.3 and Autotools support was added in HPL 2.2, with [this commit](https://github.com/icl-utk-edu/hpl/commit/6df86161306554ab0d31335df9420328f1641857).

I simplified the Makefile and renamed it to Make.nixpkgs so it isn't confused with a .nix file.
