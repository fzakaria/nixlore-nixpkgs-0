From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Thu, 17 Sep 2026 08:11:00 +0000
Message-ID: <562912.rc4034571114@nixpkgs.nixlore.dev>
In-Reply-To: <562912.rc4006646402@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.rc4006646402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4034571114
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -136,6 +140,52 @@ jobs:
> [...]
> +            ci/github-script
> +
> +      - uses: actions/create-github-app-token@bcd2ba49218906704ab6c1aa796996da409d3eb1 # v3.2.0
> +        if: github.event_name != 'pull_request' && vars.NIXPKGS_DOCS_CHECK_CLIENT_ID
> +        id: app-token
> +        with:
> +          client-id: ${{ vars.NIXPKGS_DOCS_CHECK_CLIENT_ID }}
> +          private-key: ${{ secrets.NIXPKGS_DOCS_CHECK_APP_PRIVATE_KEY }}

We typically use dedicated apps for each 'review topic', so that unrelated blocking reviews can be posted and/or dismissed independently.

However, **I agree** it should be fine for `NIXPKGS_CI_APP` to post comments-only reviews,[^1] since they shouldn't need to be dismissed.

[^1]: even if we introduce multiple comments-only reviews in the future.
