From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ci/pinned.json: update
Date: Sat, 26 Sep 2026 13:40:55 +0000
Message-ID: <566326.rc4111531779@nixpkgs.nixlore.dev>
In-Reply-To: <566326.patch.fb37e8e8bd6c@nixpkgs.nixlore.dev>
References: <566326@nixpkgs.nixlore.dev> <566326.patch.fb37e8e8bd6c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566326#discussion_r4111531779
X-GitHub-Login: MattSturgeon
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

Do we actually need a checkout, or would we be able to init an empty/bare repo and configure the relevant config & remotes? I assume the latter it more boilerplate, so probably not worth it if this checkout is fast.
