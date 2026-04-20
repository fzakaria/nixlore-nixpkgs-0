From: "Ai-Ya-Ya" <Ai-Ya-Ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] haskellPackages.duckdb-ffi: include duckdb C++ library
Date: Mon, 20 Apr 2026 14:48:10 +0000
Message-ID: <506489.rc3111525788@nixpkgs.nixlore.dev>
In-Reply-To: <506489.rc3110806985@nixpkgs.nixlore.dev>
References: <506489@nixpkgs.nixlore.dev> <506489.rc3110806985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/506489#discussion_r3111525788
X-GitHub-Login: Ai-Ya-Ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -2106,6 +2115,11 @@ with haskellLib;
>      ];
>    }) super.duckdb-ffi;
> 
> +  # 2026-03-30: too strict bounds on quickcheck <=2.15
> +  # https://github.com/Tritlo/duckdb-haskell/pull/10
> +  # TODO: remove after PR is merged
> +  duckdb-simple = doJailbreak super.duckdb-simple;

Perhaps I don't understand the concern.

As the versioning systems suggest, I believe duckdb-ffi 0.1.5.* and duckdb 1.5.0 is backwards-compatible with duckdb-simple 0.1.2.4 (which was last tested to be compatible with duckdb 1.4, unlike what the PVP versioning number suggests). I understand that duckdb 1.5 will have new features that will not be present in duckdb-simple 0.1.2.4, but it will still work with 1.4 features. 

I guess your point is that this kind of discrepancy, where duckdb-ffi is compatible with duckdb 1.5 but duckdb-simple is not, is not desirable or acceptable because they're a "family" of duckdb libraries?
