From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:31:51 +0000
Message-ID: <435294.rc2288549540@nixpkgs.nixlore.dev>
In-Reply-To: <435294.patch.ac938656970a@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.patch.ac938656970a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288549540
X-GitHub-Login: philiptaron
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

If we ever change the name of the derivation that makes these…
