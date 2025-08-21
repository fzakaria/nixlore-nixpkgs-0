From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] workflows/test: init
Date: Thu, 21 Aug 2025 18:08:27 +0000
Message-ID: <435547.rc2291794666@nixpkgs.nixlore.dev>
In-Reply-To: <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
References: <435547@nixpkgs.nixlore.dev> <435547.patch.534d41ee9c97@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435547#discussion_r2291794666
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/test.yml b/.github/workflows/test.yml
> @@ -0,0 +1,70 @@
> [...]
> +    name: PR
> +    needs: [prepare]
> +    uses: ./.github/workflows/pr.yml
> +    # Those are not actually used on pull_request, but will throw an error if not set.
> +    permissions:
> +      issues: write
> +      pull-requests: write
> +      statuses: write

`pull_request` event-triggered runs do not have access to `write` permissions if the PR is from a fork.

> Workflows triggered via `pull_request_target` have write permission to the target repository. They also have access to target repository secrets. The same is true for workflows triggered on `pull_request` from a branch in the same repository, but not from external forks.
