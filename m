From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] monophony: 3.4.2 -> 4.1.1
Date: Thu, 30 Oct 2025 15:08:50 +0000
Message-ID: <451380.rc2478486856@nixpkgs.nixlore.dev>
In-Reply-To: <451380.rc2462091670@nixpkgs.nixlore.dev>
References: <451380@nixpkgs.nixlore.dev> <451380.rc2462091670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/451380#discussion_r2478486856
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/mo/monophony/package.nix b/pkgs/by-name/mo/monophony/package.nix
> @@ -3,63 +3,41 @@
> [...]
>      ytmusicapi
>    ];
>  
>    build-system = with python3Packages; [
> -    pip
>      setuptools
> -    wheel
> +    pip

`pip3` is not used for the py build itself, rather for the make-based install step. See https://gitlab.com/zehkira/monophony/-/blob/c53ab175799a9cd8058d0226721f157ca0de2466/source/Makefile#L23.
So yes, pip is actually required.
