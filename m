From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 13 Jun 2026 19:40:41 +0000
Message-ID: <520522.rc3408506590@nixpkgs.nixlore.dev>
In-Reply-To: <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3408506590
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -19,74 +21,84 @@ jobs:
> [...]
> +              review.state === 'DISMISSED' &&
> +              review.user?.login === 'github-actions[bot]'
> +            ) {
> +              const { data: pr } = await github.rest.pulls.get({
> +                ...context.repo,
> +                pull_number: pr_number,
> +              })
> +              if (pr.head.sha === context.payload.workflow_run.head_sha) {

I'd probably re-frame this, so rather than being a condition for the "happy path" it is a validation step that fails the job if validation fails.

I.e.
```js
// Validate the PR referenced by the untrusted review-info.json artifact
if (pr.head.sha !== context.payload.workflow_run.head_sha) {
  core.setFailed(
    `review-info.json claims to be from #${pr_number}, ` +
    "but that PR's HEAD commit does not match the expected HEAD commit.\n" +
    `Actual '${pr.head.sha}', expected '${context.payload.workflow_run.head_sha}'.`
  )
}
```

There could be valid cases where we see a mismatch, e.g. the race condition where the PR is pushed to while the workflows are running. But I still suspect it's better for this check to fail loudly?

Thoughts @mdaniels5757 ?
