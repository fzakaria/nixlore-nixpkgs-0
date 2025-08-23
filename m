From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sat, 23 Aug 2025 22:24:07 +0000
Message-ID: <435929.rc2296351430@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2296351430
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/merge-group.yml b/.github/workflows/merge-group.yml
> @@ -15,19 +15,30 @@ jobs:
> [...]
> +        with:
> +          script: |
> +            const { serverUrl, repo, runId, payload } = context
> +            const target_url =
> +              `${serverUrl}/${repo.owner}/${repo.repo}/actions/runs/${runId}`
> +            await github.rest.repos.createCommitStatus({
> +              ...repo,
> +              sha: payload.merge_group.head.sha,

```suggestion
              sha: payload.merge_group.head_sha,
```

While the `pull_request` payload has a `head.sha`, the `merge_group` payload has `head_sha` (and also `head_commit.id` IIRC).

You would expect it to be consistent, but this is GitHub 😁
