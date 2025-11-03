From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:40:38 +0000
Message-ID: <458084.rc2486358469@nixpkgs.nixlore.dev>
In-Reply-To: <458084.rc2486322699@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev> <458084.rc2486322699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#discussion_r2486358469
X-GitHub-Login: wolfgangwalther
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

Ah. understood. May I suggest the pattern that I used in this commit then?

https://github.com/NixOS/nixpkgs/pull/453948/commits/f78015bfc09526c4882efe0ef1abc8ebcafb94c7

This keeps it in the package.nix file, but uses `stdenv`, not `stdenv'` via the `@args` pattern. This should resolve your problems?
