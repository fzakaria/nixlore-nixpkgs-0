From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:36:53 +0000
Message-ID: <458084.rc2486347582@nixpkgs.nixlore.dev>
In-Reply-To: <458084.rc2486322699@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev> <458084.rc2486322699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#discussion_r2486347582
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6976,6 +6975,10 @@ with pkgs;
>  
>    boost = boost187;
>  
> +  botan3 = callPackage ../by-name/bo/botan3/package.nix {
> +    # botan3 only sensibly works with libcxxStdenv when building static binaries
> +    stdenv = if stdenv.hostPlatform.isStatic then libcxxStdenv else stdenv;
> +  };

The problem with the move to by-name was that the stdenv selection was moved inside the package definition, by aliasing the desired variant to `stdenv'` and calling `stdenv'.mkDerivation`. The rest of the package continued to use `stdenv` however, which somehow lead to this weird build result of a library archive that wasn't usable for static linking downstream.
It is possible to fix the build of the static library by consistently using `stdenv'` in the package, but as I commented in the commit message, this seems more prone to failure to me than simply overriding `stdenv` itself from outside the package, eliminating the need for shadowing/aliasing inside.

https://github.com/NixOS/nixpkgs/pull/458084/commits/d7543d0d085fa6eb91182b0df3f0ca64a3bd2166
