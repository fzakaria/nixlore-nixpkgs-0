From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/merge-group: init
Date: Tue, 05 Aug 2025 12:08:55 +0000
Message-ID: <431146.rc2254153195@nixpkgs.nixlore.dev>
In-Reply-To: <431146.patch.04c039f99317@nixpkgs.nixlore.dev>
References: <431146@nixpkgs.nixlore.dev> <431146.patch.04c039f99317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/431146#discussion_r2254153195
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -0,0 +1,32 @@
> [...]
> +  no-pr-failures:
> +    # Modify this list to add or remove jobs from required status checks.
> +    needs:
> +      - lint
> +    # WARNING:
> +    # Do NOT change the name of this job, otherwise the rule will not catch it anymore.
> +    # This would prevent all PRs from passing the merge queue.
> +    # Needs to be the same as in pr.yml.

If we're calling out other places that need to be kept in sync, should we also mention the ruleset config itself?

```suggestion
    # Must be the same as in pr.yml and the repo ruleset.
```

If so, same for the new comment in `pr.yml`.
