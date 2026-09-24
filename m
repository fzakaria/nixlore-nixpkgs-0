From: "mdaniels5757" <mdaniels5757@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ci: enforce Automation/AI policy for commit attribution
Date: Thu, 24 Sep 2026 01:51:19 +0000
Message-ID: <566358.rc4089029495@nixpkgs.nixlore.dev>
In-Reply-To: <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
References: <566358@nixpkgs.nixlore.dev> <566358.patch.00f01700804e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/566358#discussion_r4089029495
X-GitHub-Login: mdaniels5757
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/lint.yml b/.github/workflows/lint.yml
> @@ -133,6 +133,9 @@ jobs:
>      if: ${{ github.event.pull_request.number }}
>      runs-on: ubuntu-24.04-arm
>      timeout-minutes: 8
> +    permissions:

This will use the default GITHUB_TOKEN and the comment would appear to be made by the `github-actions` pseudo-account.

Instead, adding the below step would use the `nixpkgs-ci` GitHub App:

```
      - uses: actions/create-github-app-token@bcd2ba49218906704ab6c1aa796996da409d3eb1 # v3.2.0
        if: github.event_name != 'pull_request' && vars.NIXPKGS_CI_CLIENT_ID
        id: app-token
        with:
          client-id: ${{ vars.NIXPKGS_CI_CLIENT_ID }}
          private-key: ${{ secrets.NIXPKGS_CI_APP_PRIVATE_KEY }}
          permission-issues: write
          permission-pull-requests: write
```

The `actions/github-script` step would need `github-token: ${{ steps.app-token.outputs.token || github.token }}` to be set.

The whole thing should be similar to https://github.com/bitbloxhub/nixpkgs/blob/ed83ca603f436960b47d033d98aabdd234fab6f8/.github/workflows/check.yml#L149.
