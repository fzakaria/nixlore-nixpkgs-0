From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sun, 24 Aug 2025 10:20:44 +0000
Message-ID: <435929.rc2296602378@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2296351430@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2296351430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2296602378
X-GitHub-Login: wolfgangwalther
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

Oh my.. thanks for triple checking my work. I even briefly thought about copying it from further up in the same file, where it was correct already... but then was like "nah, it's just pull_request -> merge_group, that's simple enough"...
