From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages: unconditionally apply GHC patches waiting on upstream developments
Date: Sat, 25 Oct 2025 09:12:31 +0000
Message-ID: <455401.rc2462683028@nixpkgs.nixlore.dev>
In-Reply-To: <455401.patch.43cc9f578ad2@nixpkgs.nixlore.dev>
References: <455401@nixpkgs.nixlore.dev> <455401.patch.43cc9f578ad2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/455401#discussion_r2462683028
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/ghc/common-hadrian.nix b/pkgs/development/compilers/ghc/common-hadrian.nix
> @@ -271,8 +259,20 @@
> [...]
> +        # https://gitlab.haskell.org/ghc/ghc/-/merge_requests/13919
> +        (fetchpatch {
> +          name = "include-modern-utimbuf.patch";
> +          url = "https://gitlab.haskell.org/ghc/ghc/-/commit/7e75928ed0f1c4654de6ddd13d0b00bf4b5c6411.patch";
> +          hash = "sha256-sb+AHdkGkCu8MW0xoQIpD5kEc0zYX8udAMDoC+TWc0Q=";
> +        })
> +
> +        # https://gitlab.haskell.org/ghc/ghc/-/issues/26290

I believe this might need:


```suggestion
        # https://gitlab.haskell.org/ghc/ghc/-/issues/26290 krank:ignore-line
```

I have not run krank myself, though.
