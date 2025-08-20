From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:09:51 +0000
Message-ID: <435294.rc2288491970@nixpkgs.nixlore.dev>
In-Reply-To: <435294.patch.ac938656970a@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.patch.ac938656970a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288491970
X-GitHub-Login: MattSturgeon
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

```suggestion
          name: ${{ vars.CI_CACHIX_NAME || 'nixpkgs-ci' }}
```

?

EDIT: we already have `secrets.CACHIX_AUTH_TOKEN`, so I guess it's better to be consistent and use `vars.CACHIX_NAME`.

---

Also: is it worth adding the variable to the main nixpkgs repo, so that we don't need `||` here?
