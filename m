From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] ci/github-script: prep for typescript, convert check-target-branch
Date: Mon, 10 Aug 2026 22:58:52 +0000
Message-ID: <550500.rc3754048068@nixpkgs.nixlore.dev>
In-Reply-To: <550500.r4901398720@nixpkgs.nixlore.dev>
References: <550500@nixpkgs.nixlore.dev> <550500.r4901398720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550500#discussion_r3754048068
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/check.yml b/.github/workflows/check.yml
> @@ -134,6 +134,30 @@ jobs:
>            GH_TOKEN: ${{ steps.app-token.outputs.token || github.token }}
>          run: gh api /rate_limit | jq
>  
> +  github-script:
> +    runs-on: ubuntu-24.04-arm

​I assume you're choosing `ubuntu-24.04-arm` for its better power efficiency? For lightweight jobs like this, it might also be worth considering `ubuntu-slim`. Since it only spins up a container rather than provisioning a full VM, it avoids the runner queue and starts much faster.

​That said, since Nixpkgs CI time-to-completion is always dominated by slower jobs (like eval), the faster spin-up might not matter in practice, so there's still a solid case for ARM's efficiency. On the flip side, having fewer jobs use full-fat runners may allow other jobs that really need full-fat runners to spend less time enqueued. 🤔
