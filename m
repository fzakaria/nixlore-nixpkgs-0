From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] botan3: fix static build
Date: Mon, 03 Nov 2025 12:29:26 +0000
Message-ID: <458084.rc2486322699@nixpkgs.nixlore.dev>
In-Reply-To: <458084@nixpkgs.nixlore.dev>
References: <458084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/458084#discussion_r2486322699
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

Is the reproducer to confirm that a move to by-name of this works, just to build `pkgsStatic.botan3` or something else?

This override is currently still OK, but I have a PR (#453948) open to get rid of them and move them into the by-name file as well - so I need to be sure to know what to look out for. It would be great to have the exact reproducer in a code comment here.
