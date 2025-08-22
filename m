From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Fri, 22 Aug 2025 12:53:44 +0000
Message-ID: <435547.rc2293656702@nixpkgs.nixlore.dev>
In-Reply-To: <435547.rc2290890333@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.rc2290890333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2293656702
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

Solved in the latest push by running `ci/github-script/prepare` in the Test workflow as well and using the `mergedSha` and `targetSha` commits respectively. This makes the most sense.
