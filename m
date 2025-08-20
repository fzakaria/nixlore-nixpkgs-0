From: "philiptaron" <philiptaron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] workflows: use cachix consistently
Date: Wed, 20 Aug 2025 15:46:19 +0000
Message-ID: <435294.rc2288585645@nixpkgs.nixlore.dev>
In-Reply-To: <435294.rc2288550640@nixpkgs.nixlore.dev>
References: <435294@nixpkgs.nixlore.dev> <435294.rc2288550640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435294#discussion_r2288585645
X-GitHub-Login: philiptaron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/codeowners-v2.yml b/.github/workflows/codeowners-v2.yml
> @@ -64,9 +64,11 @@ jobs:
> [...]
> -          # This cache is for the nixpkgs repo checks and should not be trusted or used elsewhere.
> -          name: nixpkgs-ci
> -          authToken: '${{ secrets.CACHIX_AUTH_TOKEN }}'
> +          # The nixpkgs-ci cache should not be trusted or used outside of Nixpkgs CI.
> +          name: ${{ vars.CACHIX_NAME || 'nixpkgs-ci' }}
> +          extraPullNames: nixpkgs-ci
> +          authToken: ${{ secrets.CACHIX_AUTH_TOKEN }}
> +          pushFilter: -source$

I'm definitely not looking for a solution or change here in this PR, but it would be amazing to fork this action for our purposes, so that we could invent a declarative syntax here instead of concatenating and copy-and-pasting regular expressions.

I also have a mild preference for the scheme used in the so-called "Magic Nix Cache" where the GitHub actions cache is used.
