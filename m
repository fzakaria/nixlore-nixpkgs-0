From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:39:38 +0000
Message-ID: <458084.rc2486354566@nixpkgs.nixlore.dev>
In-Reply-To: <458084.rc2486322699@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev> <458084.rc2486322699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#discussion_r2486354566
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

I guess to reproduce the failure with the library one would need something statically linking botan, I'm not aware of anything in nixpkgs.

The secondary problem with the static cli output being dynamically linked is easy to check for with a call to `file` for example.
