From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 12:22:38 +0000
Message-ID: <435547.rc2290890333@nixpkgs.nixlore.dev>
In-Reply-To: <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2290890333
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,84 @@
> [...]
> +
> +  merge-group:
> +    if: needs.prepare.outputs.merge-group
> +    name: Merge Group
> +    needs: [prepare]
> +    uses: ./.github/workflows/merge-group.yml
> +    secrets:
> +      CACHIX_AUTH_TOKEN: ${{ secrets.CACHIX_AUTH_TOKEN }}

This still needs changes to the merge-group.yml file - taking the commits from the `merge_group` event won't work for this trigger via `pull_request`. Still have to see what the best way to pick some relevant commits here would be.
