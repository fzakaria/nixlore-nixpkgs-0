From: "wolfgangwalther" <wolfgangwalther@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] workflows/{merge-group,pr}: improve "no PR failures" handling
Date: Sat, 23 Aug 2025 10:09:56 +0000
Message-ID: <435929.rc2295685915@nixpkgs.nixlore.dev>
In-Reply-To: <435929.rc2294836928@nixpkgs.nixlore.dev>
References: <435929@nixpkgs.nixlore.dev> <435929.rc2294836928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/435929#discussion_r2295685915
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
> +              sha: payload.pull_request.head.sha,

Yes, good catch, thanks!
