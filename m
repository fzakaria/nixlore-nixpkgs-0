From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 20:44:56 +0000
Message-ID: <435547.rc2292097831@nixpkgs.nixlore.dev>
In-Reply-To: <435547.rc2291794998@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.rc2291794998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2292097831
X-GitHub-Login: MattSturgeon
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

Yes, sorry. For some reason I didn't clock that this is already what we're doing. It's just now more obvious because it's centralised.

I guess that means the downstream workflows already handle empty secrets somewhat gracefully? Or if not, it isn't this PR's job to fix it.
