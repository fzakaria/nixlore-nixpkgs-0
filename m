From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ci/github-script/prepare: identify real base branch
Date: Fri, 22 Aug 2025 16:22:40 +0000
Message-ID: <435596.rc2294160792@nixpkgs.nixlore.dev>
In-Reply-To: <435596.rc2294124138@nixpkgs.nixlore.dev>
References: <435596@nixpkgs.nixlore.dev> <435596.rc2294124138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435596#discussion_r2294160792
X-GitHub-Login: wolfgangwalther
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -65,16 +48,20 @@ jobs:
> [...]
>          run: gh api /rate_limit | jq
>  
> -      - name: Check cherry-picks
> +      - name: Check commits
>          id: check
>          uses: actions/github-script@60a0d83039c74a4aee543508d2ffcb1c3799cdea # v7.0.1
> +        env:
> +          TARGETS_STABLE: ${{ fromJSON(inputs.baseBranch).stable && !contains(fromJSON(inputs.headBranch).type, 'development') }}

It's the recommendation of `actions/github-script`: https://github.com/actions/github-script?tab=readme-ov-file#passing-inputs-to-the-script

No need to care about proper escaping, no chance for injections. It's also good practice to do the same for GHA bash code, when the input is user provided. I just made it a habit to always do it like this for the JavaScript parts, to never risk missing a potential injection.
