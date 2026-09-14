From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: point documentation PRs at the styleguide
Date: Mon, 14 Sep 2026 15:15:09 +0000
Message-ID: <562912.rc4006646402@nixpkgs.nixlore.dev>
In-Reply-To: <562912.patch.40bb73107df9@nixpkgs.nixlore.dev>
References: <562912@nixpkgs.nixlore.dev> <562912.patch.40bb73107df9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/562912#discussion_r4006646402
X-GitHub-Login: infinisil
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

I believe the existing CI app can take care of this, no need for a new one
