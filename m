From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:39:58 +0000
Message-ID: <435294.rc2288570149@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288549540@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288549540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288570149
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/build.yml b/.github/workflows/build.yml
> @@ -61,9 +61,11 @@ jobs:
> [...]
> -          # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
> -          name: nixpkgs-ci
> -          authToken: "${{ secrets.CACHIX_AUTH_TOKEN }}"
> +          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs CI.
> +          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
> +          extraPullNames: nixpkgs-ci
> +          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
> +          pushFilter: '(-source$|-nixpkgs-tarball-)'

Yeah, that's a bit annoying. I experimented with derivation attributes (`allowSubstitutes = false` or so, IIRC), but couldn't prevent these things to be pushed to cachix, yet. This was the only thing that worked.
