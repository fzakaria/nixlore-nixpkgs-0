From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:25:33 +0000
Message-ID: <435294.rc2288533475@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288491970@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288491970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288533475
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -61,9 +61,10 @@ jobs:
>  
>        - uses: cachix/cachix-action@0fc020193b5a1fa3ac4575aa3a7d3aa6a35435ad # v16
>          with:
> -          # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
> -          name: nixpkgs-ci
> -          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
> +          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs CI.
> +          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}

> Also: is it worth adding the variable to the main nixpkgs repo, so that we don't need `||` here?

I think we need a fallback anyway for forks which don't set this. Since `name` is required, we can't leave it empty. Thus, we don't need to do that.
