From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned.json: update
Date: Sat, 26 Sep 2026 15:34:02 +0000
Message-ID: <566326.rc4111834293@nixpkgs.nixlore.dev>
In-Reply-To: <566326.rc4111531779@nixpkgs.nixlore.dev>
References: <566326@nixpkgs.nixlore.dev> <566326.rc4111531779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566326#discussion_r4111834293
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/actions/checkout/action.yml b/.github/actions/checkout/action.yml
> @@ -13,6 +13,13 @@ inputs:
> [...]
>    using: composite
>    steps:
> +    # We don't actually need anything in this directory, but we need a small
> +    # sparse checkout, and this directory is small.
> +    - uses: actions/checkout@df4cb1c069e1874edd31b4311f1884172cec0e10 # v6.0.3
> +      with:
> +        persist-credentials: false
> +        sparse-checkout: .github/actions

The checkout is very fast (<2s), and it would be more boilerplate, so I think it's not worth it.
