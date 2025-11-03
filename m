From: "WilliButz" <WilliButz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:14:32 +0000
Message-ID: <458084.rc2486276116@nixpkgs.nixlore.dev>
In-Reply-To: <458084.rc2486262442@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev> <458084.rc2486262442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#discussion_r2486276116
X-GitHub-Login: WilliButz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -6976,6 +6975,10 @@ with pkgs;
>  
>    boost = boost187;
>  
> +  botan3 = callPackage ../development/libraries/botan {
> +    # botan3 only sensibly works with libcxxStdenv when building static binaries
> +    stdenv = if stdenv.hostPlatform.isStatic then libcxxStdenv else stdenv;
> +  };

Yes this is the critical part. So you're saying to keep it in by-name *and* add it to top-level with callPackage on the package.nix?
