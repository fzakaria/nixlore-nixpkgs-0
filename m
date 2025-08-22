From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Fri, 22 Aug 2025 07:50:34 +0000
Message-ID: <435547.rc2292997703@nixpkgs.nixlore.dev>
In-Reply-To: <435547.rc2291794998@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.rc2291794998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2292997703
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,70 @@
> [...]
> +    permissions:
> +      issues: write
> +      pull-requests: write
> +      statuses: write
> +    secrets:
> +      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}
> +      NIXPKGS_CI_APP_PRIVATE_KEY: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
> +      OWNER_RO_APP_PRIVATE_KEY: ${{ secrets.OWNER_RO_APP_PRIVATE_KEY }}

> I guess that means the downstream workflows already handle empty secrets somewhat gracefully? Or if not, it isn't this PR's job to fix it.

Correct on both. It seemed to work well now, but we will know more on the next dependabot PR. Those run in upstream nixpkgs and last time there were some errors for that part. These didn't appear for me entirely in my fork now, not sure whether there are still subtle differences.
