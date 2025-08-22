From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Fri, 22 Aug 2025 22:11:39 +0000
Message-ID: <435929.rc2294836928@nixpkgs.nixlore.dev>
In-Reply-To: <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.patch.5ff32763b233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2294836928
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
> +              sha: payload.pull_request.head.sha,

Looks like this may have been copied from the `pull_request_target` workflow by mistake?

As per [L15](https://github.com/wolfgangwalther/nixpkgs/blob/152b445c8e3d5b199070d37ac4ac84b879e46248/.github/workflows/merge-group.yml#L15) and [the docs](https://docs.github.com/en/webhooks/webhook-events-and-payloads#merge_group), I believe we want `merge_group.head_sha`.
