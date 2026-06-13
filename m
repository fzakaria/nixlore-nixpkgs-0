From: "MattSturgeon" <MattSturgeon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] workflows/{review,reviewed}: hand off review metadata via artifact
Date: Sat, 13 Jun 2026 06:20:42 +0000
Message-ID: <520522.rc3407536201@nixpkgs.nixlore.dev>
In-Reply-To: <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
References: <520522@nixpkgs.nixlore.dev> <520522.patch.0589ad0939bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/520522#discussion_r3407536201
X-GitHub-Login: MattSturgeon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/.github/workflows/review.yml b/.github/workflows/review.yml
> @@ -27,66 +29,69 @@ jobs:
> [...]
> -                        { node_id: review.node_id }
> -                      )
> +            const { pr_number, review_id } = JSON.parse(
> +              fs.readFileSync('review-info.json', 'utf-8'),
> +            )
> +
> +            // This removes the risk of untrusted artifacts allowing a privileged workflow to act on arbitrary reviews.
> +            // `pull_number` and `review_id` pair is binding, invalid results in 404. (eg. review_id from diffrent PR)

```suggestion
            // This reduces the risk of untrusted artifacts affecting arbitrary reviews.
            // Invalid `pull_number` and `review_id` combinations result in 404.
```

I'm not convinced this is enough to mitigate the concern.

A malicious PR could still edit its copy of `reviewed.yml`, so that it uploads any `pull_number` and `review_id` pair. If that pair is valid, which could be established beforehand via read-only API endpoints, the attack would be successful.

---

The only way to mitigate that is for `review.yml` to ask GitHub API "which PR triggered `event.workflow_run.id`'s run".

IIRC, there isn't an API endpoint that has that information? I believe we do have access to `event.workflow_run.head_sha`, though; if so we can find the PR by its HEAD commit.

Or we could do the inverse: lookup the PR the untrusted artifact _claims_ triggered it, and assert that the API-result has values matching whatever is available via `event.workflow_run` (e.g. `head_sha` matches).

Either way, we need to corroborate the artifact's `pull_number` claim against trusted sources (`event.workflow_run` and GitHub's API).

---

With that model, a malicious PR could still minimize arbitrary reviews, but only on its own PR. Or at least, only on PRs that have the same HEAD_SHA.
